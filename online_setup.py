"""Start a private demo tunnel, verify real Gemini replies and build Android APK."""
import getpass, json, os, secrets, shutil, subprocess, sys, time, urllib.request, urllib.error
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
def request(url, key=None, payload=None, token=None):
    headers={'Content-Type':'application/json','ngrok-skip-browser-warning':'true'}
    if key: headers['x-goog-api-key']=key
    if token: headers['X-Velora-Token']=token
    req=urllib.request.Request(url, data=None if payload is None else json.dumps(payload,ensure_ascii=False).encode(),headers=headers)
    with urllib.request.urlopen(req,timeout=65) as r: return json.load(r)
def main():
    flutter=shutil.which('flutter'); ngrok=shutil.which('ngrok')
    if not flutter or not ngrok: raise RuntimeError('Install Flutter and ngrok and add them to PATH first.')
    key=os.environ.get('GEMINI_API_KEY') or getpass.getpass('Gemini API key (hidden): ').strip()
    base='https://generativelanguage.googleapis.com/v1beta/models'
    models=request(base,key=key).get('models',[])
    names=[m['name'].removeprefix('models/') for m in models if 'generateContent' in m.get('supportedGenerationMethods',[]) and 'flash' in m['name'].lower() and not any(x in m['name'].lower() for x in ('image','tts','audio','live'))]
    if not names: raise RuntimeError('No Flash text models available to this API key.')
    print('\nAvailable Flash models:'); print('\n'.join(names))
    model=input('Choose a model from this list (exact name): ').strip().removeprefix('models/')
    if model not in names: raise RuntimeError('Model not in available list.')
    result=request(f'{base}/{model}:generateContent',key=key,payload={'contents':[{'parts':[{'text':'Say hello in Arabic.'}]}]})
    print('Gemini direct test passed:',result['candidates'][0]['content']['parts'][0]['text'])
    token=secrets.token_hex(24)
    env=dict(os.environ,GEMINI_API_KEY=key,GEMINI_MODEL=model,VELORA_BIND='127.0.0.1',VELORA_DEMO_TOKEN=token)
    children=[]
    try:
        children.append(subprocess.Popen([sys.executable,'server/server.py'],env=env))
        children.append(subprocess.Popen([ngrok,'http','8080','--log=stdout']))
        url=None
        for _ in range(30):
            try:
                tunnels=request('http://127.0.0.1:4040/api/tunnels')['tunnels']
                url=next((t['public_url'] for t in tunnels if t['public_url'].startswith('https://') and str(t.get('config',{}).get('addr','')).endswith(':8080')),None)
                if url: break
            except Exception: pass
            time.sleep(1)
        if not url: raise RuntimeError('ngrok tunnel unavailable. Check ngrok login and close old tunnels.')
        endpoint=url+'/api/tutor'
        reply=request(endpoint,payload={'action':'chat','language':'Arabic','scenario':'At a cafe','level':'Beginner','known':[],'history':[{'role':'user','text':'مرحبا أريد قهوة'}],'strict':False},token=token)
        if not reply.get('message'): raise RuntimeError('No tutor reply received.')
        print('Public Gemini tutor test passed:',json.dumps(reply,ensure_ascii=False))
        if not Path('android').exists():
            subprocess.run([flutter,'create','--no-pub','--platforms=android','--org','com.velora','--project-name','velora','.'],check=True)
            Path('test/widget_test.dart').unlink(missing_ok=True)
        subprocess.run([sys.executable,'configure_android.py'],check=True)
        subprocess.run([flutter,'pub','get'],check=True)
        subprocess.run([flutter,'build','apk','--release',f'--dart-define=VELORA_API_URL={endpoint}',f'--dart-define=VELORA_DEMO_TOKEN={token}'],check=True)
        print('\nAPK: build/app/outputs/flutter-apk/app-release.apk')
        print('Upload APK to online emulator. Keep this window open. Ctrl+C stops the demo.')
        while all(p.poll() is None for p in children): time.sleep(2)
        raise RuntimeError('Backend or tunnel stopped.')
    finally:
        for p in reversed(children):
            if p.poll() is None: p.terminate()
if __name__=='__main__':
    try: main()
    except KeyboardInterrupt: print('\nDemo stopped.')
    except Exception as e: print('Setup failed:',e); sys.exit(1)

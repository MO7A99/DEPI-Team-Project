import 'package:flutter_test/flutter_test.dart';
import 'package:velora/models/lesson.dart';
import 'package:velora/models/languages.dart';
import 'package:velora/services/ai_service.dart';
import 'package:velora/cubits/learning_cubit.dart';
void main(){
  test('Five languages have local quizzes and ten scenarios',(){
    expect(scenarios.length,10);
    for(final language in languages.keys){
      expect(quizzes[language]!.length,3);
      for(final base in scenarios){final lesson=localizedScenario(base,language);expect(lesson.language,language);expect(lesson.lines.length,4);expect(AiService().offline(lesson,0,'').words.length,3);}
    }
  });
  test('Offline lesson has opening and known translations',(){final reply=AiService().offline(scenarios.first,0,'');expect(reply.message,contains('drink'));expect(reply.words['coffee'],'قهوة');});
  test('Offline rule corrects common error',(){expect(AiService().offline(scenarios.first,1,'I wants coffee').correction,contains('I want'));});
  test('Profile serialization',(){const profile=LearningState(name:'Test',completed:2,words:{'coffee':'قهوة'});final restored=LearningState.fromMap(profile.toMap());expect(restored.completed,2);expect(restored.words['coffee'],'قهوة');});
}

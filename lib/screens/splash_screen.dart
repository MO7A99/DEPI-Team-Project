import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/velora_logo.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onFinished;
  const SplashScreen({super.key, required this.onFinished});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _animation;
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _animation = AnimationController(vsync:this,duration:const Duration(milliseconds:2200))..forward();
    _timer = Timer(const Duration(milliseconds: 2800), () {
      if (mounted) widget.onFinished();
    });
  }
  @override
  void dispose() { _timer?.cancel(); _animation.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [Color(0xFFF8FCFF), Color(0xFFE1F1FF), Color(0xFFB7DCFA)],
      )),
      child: Stack(fit: StackFit.expand, children: [
        const Positioned(top: 60, right: -45, child: Icon(Icons.public_rounded, size: 230, color: Color(0x1470B5EB))),
        const Positioned(bottom: 0, left: 0, right: 0, child: SizedBox(height: 150, child: CustomPaint(painter: _Waves()))),
        SafeArea(child: Center(child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1), duration: const Duration(milliseconds: 850),
          curve: Curves.easeOut, builder: (context, value, child) => Opacity(
            opacity: value, child: Transform.translate(offset: Offset(0, 18 * (1-value)), child: child)),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            ScaleTransition(scale: Tween<double>(begin:.72,end:1).animate(CurvedAnimation(parent:_animation,curve:const Interval(0,.48,curve:Curves.easeOutBack))),child:const VeloraLogo(size: 116)), const SizedBox(height: 12),
            Text('Velora', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Color(0xFF181A38), letterSpacing: -2)),
            SizedBox(height: 12), Text('Learn languages.\nLive the conversation.', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, color: Color(0xFF23496A), height: 1.5)),
            SizedBox(height: 36), SizedBox(width:120, child:AnimatedBuilder(animation:_animation,builder:(context,child)=>LinearProgressIndicator(value:_animation.value,minHeight:4,color:const Color(0xFFFF795D),backgroundColor:const Color(0x3370B5EB)))),
          ]),
        ))),
      ]),
    ),
  );
}
class _Waves extends CustomPainter {
  const _Waves();
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width; final h = size.height;
    canvas.drawPath(Path()..moveTo(0,h*.25)..quadraticBezierTo(w*.25,-h*.1,w*.55,h*.45)..quadraticBezierTo(w*.8,h*.8,w,h*.3)..lineTo(w,h)..lineTo(0,h)..close(), Paint()..color=const Color(0x5570B5EB));
    canvas.drawPath(Path()..moveTo(0,h*.65)..quadraticBezierTo(w*.3,h*.15,w*.65,h*.7)..quadraticBezierTo(w*.85,h*.95,w,h*.55)..lineTo(w,h)..lineTo(0,h)..close(), Paint()..color=const Color(0x662178C1));
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

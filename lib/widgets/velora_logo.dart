import 'package:flutter/material.dart';
class VeloraLogo extends StatelessWidget {
  final double size;
  const VeloraLogo({super.key, this.size=100});
  @override Widget build(BuildContext context)=>ClipRRect(borderRadius: BorderRadius.circular(size*.18), child: Image.asset('assets/images/logo.png',width:size,height:size,fit:BoxFit.contain));
}

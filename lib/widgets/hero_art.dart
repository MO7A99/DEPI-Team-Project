import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class HeroArt extends StatelessWidget {
  final IconData icon; const HeroArt(this.icon,{super.key});
  @override Widget build(BuildContext context)=>icon==Icons.public_rounded||icon==Icons.flight_takeoff_rounded||icon==Icons.smart_toy_rounded||icon==Icons.trending_up_rounded?ClipRRect(borderRadius:BorderRadius.circular(28),child:Image.asset('assets/images/onboarding_${icon==Icons.smart_toy_rounded?1:icon==Icons.trending_up_rounded?3:2}.jpg',height:220,width:double.infinity,fit:BoxFit.cover)):Container(height:220,decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFFEAF6FF),Color(0xFFB7DFFF)],begin:Alignment.topLeft,end:Alignment.bottomRight),borderRadius:BorderRadius.circular(36)),child:Stack(alignment:Alignment.center,children:[Positioned(left:20,top:20,child:Icon(Icons.auto_awesome,color:veloraBlue.withOpacity(.35),size:32)),Positioned(right:20,bottom:20,child:Icon(Icons.auto_awesome,color:veloraBlue.withOpacity(.35),size:42)),Container(width:150,height:150,decoration:BoxDecoration(color:Colors.white.withOpacity(.65),shape:BoxShape.circle,boxShadow:[BoxShadow(color:veloraBlue.withOpacity(.15),blurRadius:24)]),child:Icon(icon,size:94,color:veloraBlue))]));
}


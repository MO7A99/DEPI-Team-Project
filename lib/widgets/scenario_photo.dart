import 'package:flutter/material.dart';
import '../models/lesson.dart';
class ScenarioPhoto extends StatelessWidget {
  final Scenario scenario; final double height;
  const ScenarioPhoto({super.key,required this.scenario,this.height=150});
  @override Widget build(BuildContext context){
    final index=scenarios.indexWhere((s)=>s.title==scenario.title);
    final asset=['cafe','airport','business','shopping','restaurant','hotel','hospital','education','directions','friends'][index<0?0:index];
    return ClipRRect(borderRadius:BorderRadius.circular(18),child:Image.asset('assets/images/$asset.jpg',height:height,width:double.infinity,fit:BoxFit.cover));
  }
}

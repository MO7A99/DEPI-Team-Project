import 'package:flutter/material.dart';
import '../models/lesson.dart';

IconData scenarioIcon(Scenario s) => switch (s.emoji) {
      '☕' => Icons.local_cafe_rounded,
      '✈️' => Icons.flight_rounded,
      '💼' => Icons.business_center_rounded,
      '🍽️' => Icons.restaurant,
      '🏨' => Icons.hotel,
      '🏥' => Icons.local_hospital,
      '🎓' => Icons.school,
      '🧭' => Icons.explore,
      '💬' => Icons.chat,
      _ => Icons.shopping_bag_rounded
    };

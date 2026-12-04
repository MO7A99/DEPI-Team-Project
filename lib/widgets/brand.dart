import 'package:flutter/material.dart';
import 'velora_logo.dart';

class Brand extends StatelessWidget {
  const Brand({super.key});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const VeloraLogo(size: 34),
          const SizedBox(width: 7),
          Text(
            'Velora',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.1,
                ),
          ),
        ],
      );
}

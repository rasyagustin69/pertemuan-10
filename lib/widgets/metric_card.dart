import 'package:flutter/material.dart';

class MetricCard extends StatelessWidget {

  final String title;
  final String value;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              Text(
                title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.green,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
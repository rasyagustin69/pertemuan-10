import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {

  final VoidCallback onRefresh;

  const DashboardHeader({
    super.key,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading:
        const Icon(Icons.store, size: 45),

        title: const Text(
          "UMKM Insight Dashboard",
          style: TextStyle(
              fontWeight: FontWeight.bold),
        ),

        subtitle:
        const Text("Monitoring Penjualan UMKM"),

        trailing: IconButton(
          onPressed: onRefresh,
          icon: const Icon(Icons.refresh),
        ),
      ),
    );
  }
}
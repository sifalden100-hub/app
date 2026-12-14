import 'package:flutter/material.dart';
import '../data/tips_data.dart';

class CategoryScreen extends StatelessWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final tips = allTips.where((t) => t.category == category).toList();
    return Scaffold(
      appBar: AppBar(title: Text(category), centerTitle: true),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final tip = tips[i];
          return Card(
            elevation: 0,
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ExpansionTile(
              title: Text(tip.title,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(tip.body, style: const TextStyle(height: 1.5)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

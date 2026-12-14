import 'package:flutter/material.dart';
import '../data/tips_data.dart';
import '../models/tip.dart';
import 'category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  List<String> get _categories =>
      allTips.map((t) => t.category).toSet().toList();

  List<Tip> get _filtered {
    if (_query.trim().isEmpty) return allTips;
    final q = _query.trim();
    return allTips.where((t) =>
        t.title.contains(q) ||
        t.body.contains(q) ||
        t.category.contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filtered;
    final isSearching = _query.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('أسرار السلاطين'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              textInputAction: TextInputAction.search,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'ابحث عن نصيحة أو كلمة...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
        ),
      ),
      body: isSearching
          ? _buildSearchResults(filtered)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildHeader(theme),
                const SizedBox(height: 16),
                ..._categories.map((c) => _buildCategoryCard(theme, c)),
              ],
            ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withOpacity(.75),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.military_tech, color: Colors.white, size: 36),
          const SizedBox(height: 8),
          Text(
            'استراتيجيات متقدمة',
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'نصائح وحيل مبنية على آليات اللعبة لتحقيق أفضل النتائج في ساحات المعركة.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withOpacity(.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(ThemeData theme, String category) {
    final count = allTips.where((t) => t.category == category).length;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            _iconFor(category),
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('$count نصيحة'),
        trailing: const Icon(Icons.chevron_left),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CategoryScreen(category: category),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchResults(List<Tip> filtered) {
    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 64),
            const SizedBox(height: 12),
            Text('لا توجد نتائج مطابقة',
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) => _TipTile(tip: filtered[i]),
    );
  }

  IconData _iconFor(String category) {
    switch (category) {
      case 'ساحة المعركة':
        return Icons.shield;
      case 'النقل والتكتيك':
        return Icons.map;
      case 'التحالفات':
        return Icons.handshake;
      case 'إدارة الموارد':
        return Icons.inventory_2;
      case 'الجنرالات':
        return Icons.person;
      case 'أحداث العرش':
        return Icons.emoji_events;
      default:
        return Icons.lightbulb;
    }
  }
}

class _TipTile extends StatelessWidget {
  final Tip tip;
  const _TipTile({required this.tip});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ExpansionTile(
        title: Text(tip.title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(tip.category),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Text(tip.body, style: const TextStyle(height: 1.5)),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.onFindRecipes,
    required this.onOpenSaved,
    super.key,
  });

  final void Function(BuildContext) onFindRecipes;
  final void Function(BuildContext) onOpenSaved;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'rasoi',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1),
        ),
        actions: [
          IconButton(
            tooltip: 'Saved recipes',
            onPressed: () => onOpenSaved(context),
            icon: const Icon(Icons.bookmark_border),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 28, 22, 32),
          children: [
            Text(
              'Good food starts\nwith what you have.',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.12,
                color: const Color(0xFF23352A),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Pick a few ingredients from your kitchen and find something lovely to cook.',
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: const Color(0xFF657067), height: 1.5),
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFE9EFE7),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🥬  🍅  🥚', style: TextStyle(fontSize: 30)),
                  const SizedBox(height: 18),
                  Text(
                    'Your kitchen,\nyour next favorite meal.',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w700, height: 1.2),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => onFindRecipes(context),
                      icon: const Icon(Icons.restaurant_menu),
                      label: const Text('Find a recipe'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'Made for everyday cooking',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            const _FeatureRow(
              icon: Icons.kitchen_outlined,
              title: 'Use what you have',
              subtitle: 'Find recipes that fit your ingredients.',
            ),
            const _FeatureRow(
              icon: Icons.menu_book_outlined,
              title: 'Cook at your own pace',
              subtitle: 'Follow clear steps, one at a time.',
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFE9EFE7),
        foregroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(icon),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
    );
  }
}

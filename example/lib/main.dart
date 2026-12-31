import 'package:ahmnouira_theme/ahmnouira_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ThemeExampleApp());

class ThemeExampleApp extends StatelessWidget {
  const ThemeExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ahmnouira_theme example',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const ThemeExamplePage(),
    );
  }
}

class ThemeExamplePage extends StatelessWidget {
  const ThemeExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Theme showcase')),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.lg),
        children: [
          Text('Built-in theme', style: theme.textTheme.displaySmall),
          const SizedBox(height: AppSizes.md),
          Text(
            'Switch your device appearance to preview both light and dark themes.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSizes.xl),
          Container(
            padding: const EdgeInsets.all(AppSizes.lg),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(AppSizes.sm),
              boxShadow: [AppShadows.shadow4],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Design tokens', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSizes.md),
                Wrap(
                  spacing: AppSizes.sm,
                  runSpacing: AppSizes.sm,
                  children: [
                    _ColorChip(label: 'Primary', color: AppColors.primary),
                    _ColorChip(label: 'Grey', color: AppColors.grey),
                    _ColorChip(
                      label: 'Blue shadow',
                      color: AppColors.blueShadow,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.lg),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.check),
            label: const Text('Theme button'),
          ),
          const SizedBox(height: AppSizes.md),
          Text('Logical screen width: ${Screen.width.toStringAsFixed(0)} px'),
        ],
      ),
    );
  }
}

class _ColorChip extends StatelessWidget {
  const _ColorChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: CircleAvatar(backgroundColor: color),
      label: Text(label),
    );
  }
}

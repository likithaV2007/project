import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/cards/child_status_card.dart';
import '../../../widgets/animations/staggered_animation.dart';
import '../providers/children_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final children = ref.watch(childrenProvider);


    return Scaffold(
      appBar: AppBar(
        title: const Text('My Children'),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () => context.push('/history')),
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
          ref.read(childrenProvider.notifier).loadChildren();
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.wb_sunny, color: Colors.white, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Good Morning!', style: AppTextStyles.h3.copyWith(color: Colors.white)),
                        const SizedBox(height: 4),
                        const Text('All children are safe', style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Active Trips', style: AppTextStyles.h2),
            const SizedBox(height: 16),
            ...children.asMap().entries.map((entry) {
              final index = entry.key;
              final child = entry.value;
              return StaggeredAnimation(
                index: index,
                child: ChildStatusCard(
                  child: child,
                  onTap: () => context.push('/tracking/${child.id}'),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

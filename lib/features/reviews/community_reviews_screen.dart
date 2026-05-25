import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/state/reviews_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/comfort_score_pill.dart';
import '../../data/models/review.dart';

class CommunityReviewsScreen extends StatelessWidget {
  const CommunityReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('Community'),
      ),
      body: Builder(
        builder: (context) {
          final reviews = context.watch<ReviewsStore>().all;
          if (reviews.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenH,
              AppSpacing.sm,
              AppSpacing.screenH,
              100,
            ),
            itemCount: reviews.length,
            separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (_, i) => _ReviewCard(review: reviews[i]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.emerald600,
        foregroundColor: Colors.white,
        onPressed: () {},
        icon: const Icon(LucideIcons.pencil),
        label: const Text('Write review'),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final Review review;
  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final timeAgo = _timeAgo(review.createdAt);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: lk.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.emerald100,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(review.userAvatarEmoji,
                      style: const TextStyle(fontSize: 20)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.userName,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14)),
                    Text(
                      '$timeAgo · ${review.placeName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 12, color: lk.textSecondary),
                    ),
                  ],
                ),
              ),
              ComfortScorePill(score: review.comfortScore),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(review.body,
              style: const TextStyle(fontSize: 14.5, height: 1.45)),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              const Icon(LucideIcons.heart,
                  size: 16, color: AppColors.danger),
              const SizedBox(width: 4),
              Text('${review.likes}',
                  style: TextStyle(fontSize: 12, color: lk.textSecondary)),
              const SizedBox(width: 16),
              Icon(LucideIcons.messageCircle,
                  size: 16, color: lk.textSecondary),
              const SizedBox(width: 4),
              Text('${review.comments}',
                  style: TextStyle(fontSize: 12, color: lk.textSecondary)),
              const Spacer(),
              Row(
                children: List.generate(5, (i) {
                  return Icon(
                    i < review.rating.round()
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: AppColors.warning,
                    size: 16,
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _timeAgo(DateTime d) {
    final diff = DateTime.now().difference(d);
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM d').format(d);
  }
}

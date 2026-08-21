import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/mock/mock_plants_data.dart';
import '../../data/models/plant_model.dart';
import '../../viewmodels/remedies_viewmodel.dart';
import '../theme/app_colors.dart';
import '../widgets/disease_chip.dart';
import '../widgets/remedy_card.dart';
import '../widgets/state_views.dart';
import 'plant_detail_screen.dart';

/// Home Remedies Library Screen
class RemediesScreen extends StatelessWidget {
  const RemediesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final remediesVM = context.watch<RemediesViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title & Subtitle
            const Text(
              'Home Remedies Library',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Time-tested traditional herbal preparations for minor ailments',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textMutedLight,
              ),
            ),
            const SizedBox(height: 14),

            // Educational & Medical Disclaimer Banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceSubtleDark : AppColors.surfaceSubtleLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.shield_outlined, color: AppColors.primary, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'All remedies are educational traditional formulations for minor symptoms. If symptoms persist beyond 48 hours or worsen, consult a doctor.',
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.35,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Search Bar
            TextField(
              onChanged: (value) => remediesVM.setSearchQuery(value),
              decoration: InputDecoration(
                hintText: 'Search remedy (e.g. Honey, Kadha, Steam, Tea)...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: remediesVM.searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () => remediesVM.setSearchQuery(''),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 12),

            // Category Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: remediesVM.categories.map((cat) {
                  return DiseaseChip(
                    label: cat,
                    isSelected: remediesVM.selectedCategory == cat,
                    onTap: () => remediesVM.setCategory(cat),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Remedy List
            if (remediesVM.remedies.isEmpty) ...[
              const EmptyStateView(
                icon: Icons.healing_outlined,
                title: 'No Remedies Found',
                message: 'Try searching for another condition or ingredient like "Ginger", "Tulsi", or "Turmeric".',
              ),
            ] else ...[
              Text(
                'Available Preparations (${remediesVM.remedies.length})',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              ...remediesVM.remedies.map((remedy) {
                return RemedyCard(
                  remedy: remedy,
                  isBookmarked: remediesVM.isBookmarked(remedy.id),
                  onToggleBookmark: () => remediesVM.toggleBookmark(remedy.id),
                  onPlantTap: () {
                    if (remedy.plantId != null) {
                      Plant? matched;
                      try {
                        matched = mockPlants.firstWhere((p) => p.id == remedy.plantId);
                      } catch (_) {
                        matched = null;
                      }
                      if (matched != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PlantDetailScreen(plant: matched!),
                          ),
                        );
                      }
                    }
                  },
                );
              }),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

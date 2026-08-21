import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/mock/mock_plants_data.dart';
import '../../data/mock/mock_remedies_data.dart';
import '../../viewmodels/history_viewmodel.dart';
import '../../viewmodels/recognition_viewmodel.dart';
import '../../viewmodels/search_viewmodel.dart';
import '../theme/app_colors.dart';
import '../widgets/confidence_indicator.dart';
import '../widgets/plant_card.dart';
import 'plant_detail_screen.dart';

/// Home Dashboard Screen
class HomeScreen extends StatelessWidget {
  final VoidCallback onNavigateToIdentify;
  final VoidCallback onNavigateToSearch;
  final VoidCallback onNavigateToRemedies;
  final VoidCallback onNavigateToHistory;

  const HomeScreen({
    super.key,
    required this.onNavigateToIdentify,
    required this.onNavigateToSearch,
    required this.onNavigateToRemedies,
    required this.onNavigateToHistory,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final recognitionVM = context.read<RecognitionViewModel>();
    final searchVM = context.read<SearchViewModel>();
    final historyVM = context.watch<HistoryViewModel>();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome greeting
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to MediPlant',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.mint : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Explore Herbal Medicine',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceSubtleDark : AppColors.lightMint,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.eco_rounded, color: AppColors.primary, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Hero "Identify Plant" Banner Card
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryDark.withOpacity(0.3),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Subtle botanical background pattern
                Positioned(
                  right: -20,
                  bottom: -20,
                  child: Icon(
                    Icons.spa_rounded,
                    size: 140,
                    color: Colors.white.withOpacity(0.08),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.auto_awesome, color: AppColors.mint, size: 12),
                            SizedBox(width: 4),
                            Text(
                              'AI Recognition Ready',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Identify Any Medicinal Plant',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Snap or upload a photo to identify medicinal species, botanical properties, and verified home remedies.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.85),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                recognitionVM.capturePhoto();
                                onNavigateToIdentify();
                              },
                              icon: const Icon(Icons.camera_alt_rounded, size: 18),
                              label: const Text('Camera'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: AppColors.primaryDark,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                recognitionVM.pickFromGallery();
                                onNavigateToIdentify();
                              },
                              icon: const Icon(Icons.photo_library_rounded, size: 18, color: Colors.white),
                              label: const Text('Gallery', style: TextStyle(color: Colors.white)),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.white70, width: 1.5),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Search by Disease / Health Condition Shortcut Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Search by Disease',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              TextButton(
                onPressed: onNavigateToSearch,
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _QuickConditionChip(
                  icon: Icons.air,
                  label: 'Cough',
                  onTap: () {
                    searchVM.setSearchQuery('Cough');
                    onNavigateToSearch();
                  },
                ),
                _QuickConditionChip(
                  icon: Icons.ac_unit,
                  label: 'Cold & Flu',
                  onTap: () {
                    searchVM.setSearchQuery('Cold');
                    onNavigateToSearch();
                  },
                ),
                _QuickConditionChip(
                  icon: Icons.psychology,
                  label: 'Headache',
                  onTap: () {
                    searchVM.setSearchQuery('Headache');
                    onNavigateToSearch();
                  },
                ),
                _QuickConditionChip(
                  icon: Icons.restaurant,
                  label: 'Indigestion',
                  onTap: () {
                    searchVM.setSearchQuery('Indigestion');
                    onNavigateToSearch();
                  },
                ),
                _QuickConditionChip(
                  icon: Icons.face,
                  label: 'Skin & Acne',
                  onTap: () {
                    searchVM.setSearchQuery('Skin');
                    onNavigateToSearch();
                  },
                ),
                _QuickConditionChip(
                  icon: Icons.shield,
                  label: 'Immunity',
                  onTap: () {
                    searchVM.setSearchQuery('Immunity');
                    onNavigateToSearch();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Featured Medicinal Plants Carousel
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Featured Medicinal Plants',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              TextButton(
                onPressed: onNavigateToSearch,
                child: const Text('Encyclopedia'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mockPlants.take(6).length,
              itemBuilder: (context, index) {
                final plant = mockPlants[index];
                return PlantCard(
                  plant: plant,
                  isHorizontal: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PlantDetailScreen(plant: plant),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Home Remedies Quick Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Traditional Home Remedies',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              TextButton(
                onPressed: onNavigateToRemedies,
                child: const Text('See All'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...mockRemedies.take(2).map((r) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.healing_rounded, color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.title,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'For ${r.condition} • ${r.primaryPlantName}',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                    onPressed: onNavigateToRemedies,
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),

          // Recently Identified Plants Section
          if (historyVM.items.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recently Identified',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                TextButton(
                  onPressed: onNavigateToHistory,
                  child: const Text('History'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: historyVM.items.take(3).length,
              itemBuilder: (context, index) {
                final item = historyVM.items[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? AppColors.borderDark : AppColors.borderLight,
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          item.imagePath ?? mockPlants.first.imageUrl,
                          width: 54,
                          height: 54,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            width: 54,
                            height: 54,
                            color: AppColors.lightMint,
                            child: const Icon(Icons.spa, color: AppColors.primary),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.plantName,
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                            ),
                            Text(
                              item.scientificName,
                              style: TextStyle(
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ConfidenceIndicator(
                        confidence: item.confidence,
                        sourceLabel: '',
                        isCompact: true,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}

class _QuickConditionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickConditionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceSubtleDark : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

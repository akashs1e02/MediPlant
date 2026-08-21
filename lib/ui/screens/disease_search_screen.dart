import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/search_viewmodel.dart';
import '../theme/app_colors.dart';
import '../widgets/disease_chip.dart';
import '../widgets/plant_card.dart';
import '../widgets/state_views.dart';
import 'plant_detail_screen.dart';

/// Disease and Health Condition Search Screen
class DiseaseSearchScreen extends StatelessWidget {
  const DiseaseSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchVM = context.watch<SearchViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Screen Title & Subtitle
            const Text(
              'Search by Disease',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Find matching medicinal plants and traditional treatments',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textMutedLight,
              ),
            ),
            const SizedBox(height: 16),

            // Search Bar
            TextField(
              onChanged: (value) => searchVM.setSearchQuery(value),
              decoration: InputDecoration(
                hintText: 'Search condition (e.g. Cough, Cold, Headache)...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: searchVM.searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () => searchVM.clearSearch(),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 14),

            // Category Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: searchVM.categories.map((cat) {
                  return DiseaseChip(
                    label: cat,
                    isSelected: searchVM.selectedCategory == cat,
                    onTap: () => searchVM.setCategory(cat),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 18),

            // When no result found: show Doctor Recommendation State
            if (searchVM.hasNoResults) ...[
              DoctorConsultationBanner(
                query: searchVM.searchQuery,
                onSearchOther: () => searchVM.clearSearch(),
              ),
            ] else ...[
              // Matching Disease Conditions
              if (searchVM.filteredDiseases.isNotEmpty) ...[
                Text(
                  'Health Conditions (${searchVM.filteredDiseases.length})',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                ...searchVM.filteredDiseases.map((d) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark ? AppColors.borderDark : AppColors.borderLight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.medical_information_outlined, color: AppColors.primary, size: 18),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    d.name,
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                                  ),
                                  Text(
                                    d.category,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isDark ? AppColors.mint : AppColors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          d.description,
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: d.symptoms.map((sym) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.surfaceSubtleDark : AppColors.surfaceSubtleLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                sym,
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 14),
              ],

              // Matching Medicinal Plants
              if (searchVM.matchingPlants.isNotEmpty) ...[
                Text(
                  'Recommended Medicinal Plants (${searchVM.matchingPlants.length})',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                ...searchVM.matchingPlants.map((plant) {
                  return PlantCard(
                    plant: plant,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlantDetailScreen(plant: plant),
                        ),
                      );
                    },
                  );
                }),
              ],
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

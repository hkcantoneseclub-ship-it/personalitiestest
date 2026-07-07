import 'package:flutter/material.dart';
import '../data/personality_data.dart';
import '../models/personality_type.dart';
import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';
import 'type_detail_screen.dart';

class TypesLibraryScreen extends StatelessWidget {
  const TypesLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final analysts = PersonalityData.getTypesByCategory('Analyst');
    final diplomats = PersonalityData.getTypesByCategory('Diplomat');
    final sentinels = PersonalityData.getTypesByCategory('Sentinel');
    final explorers = PersonalityData.getTypesByCategory('Explorer');

    return Scaffold(
      backgroundColor: AppTheme.bgLight,
      appBar: AppBar(
        title: Text(
          AppLocalizations.t('types_library_title', lang),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCategorySection(
              context,
              AppLocalizations.t('category_analyst_title', lang),
              AppLocalizations.t('category_analyst_desc', lang),
              analysts,
              lang,
            ),
            const SizedBox(height: 28),
            _buildCategorySection(
              context,
              AppLocalizations.t('category_diplomat_title', lang),
              AppLocalizations.t('category_diplomat_desc', lang),
              diplomats,
              lang,
            ),
            const SizedBox(height: 28),
            _buildCategorySection(
              context,
              AppLocalizations.t('category_sentinel_title', lang),
              AppLocalizations.t('category_sentinel_desc', lang),
              sentinels,
              lang,
            ),
            const SizedBox(height: 28),
            _buildCategorySection(
              context,
              AppLocalizations.t('category_explorer_title', lang),
              AppLocalizations.t('category_explorer_desc', lang),
              explorers,
              lang,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection(
    BuildContext context,
    String title,
    String description,
    List<PersonalityType> types,
    String lang,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(
            fontSize: 14,
            color: AppTheme.textDark.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.85,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: types.length,
          itemBuilder: (context, index) {
            return BounceIn(
              delay: Duration(milliseconds: 40 * index),
              child: _buildTypeCard(context, types[index], lang),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTypeCard(
    BuildContext context,
    PersonalityType type,
    String lang,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TypeDetailScreen(personalityType: type),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: type.gradientColors,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: AppTheme.softShadow(type.gradientColors[0], alpha: 0.35),
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Illustration / Emoji Icon
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(18),
              ),
              child: type.imageAsset.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        type.imageAsset,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => Center(
                          child: Text(
                            type.emoji,
                            style: const TextStyle(fontSize: 32),
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: Text(
                        type.emoji,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
            ),

            const Spacer(),

            // Type Code
            Text(
              type.code,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 6),

            // Type Name
            Text(
              type.nameFor(lang),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 10),

            // Percentage Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${type.globalPercentage}% 📊',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

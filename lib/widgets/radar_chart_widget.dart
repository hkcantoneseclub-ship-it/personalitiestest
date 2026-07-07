import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';

class RadarChartWidget extends StatelessWidget {
  final Map<String, double> dimensions;
  final String lang;

  const RadarChartWidget({
    super.key,
    required this.dimensions,
    this.lang = 'en',
  });

  @override
  Widget build(BuildContext context) {
    // Convert dimensions to radar chart data
    final ei = dimensions['E/I'] ?? 50;
    final sn = dimensions['S/N'] ?? 50;
    final tf = dimensions['T/F'] ?? 50;
    final jp = dimensions['J/P'] ?? 50;

    String label(String key) => AppLocalizations.t(key, lang);

    return RadarChart(
      RadarChartData(
        radarShape: RadarShape.polygon,
        tickBorderData: const BorderSide(color: Colors.transparent),
        gridBorderData: BorderSide(
          color: AppTheme.electricPurple.withValues(alpha: 0.15),
          width: 1,
        ),
        tickCount: 5,
        ticksTextStyle: const TextStyle(color: Colors.transparent),
        radarBackgroundColor: Colors.transparent,
        borderData: FlBorderData(show: false),
        dataSets: [
          RadarDataSet(
            fillColor: AppTheme.hotPink.withValues(alpha: 0.3),
            borderColor: AppTheme.hotPink,
            borderWidth: 3,
            dataEntries: [
              RadarEntry(value: ei),
              RadarEntry(value: sn),
              RadarEntry(value: tf),
              RadarEntry(value: jp),
            ],
          ),
        ],
        titleTextStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppTheme.textDark,
        ),
        getTitle: (index, angle) {
          switch (index) {
            case 0:
              return RadarChartTitle(
                text: ei >= 50
                    ? 'E\n${label('dim_e')}'
                    : 'I\n${label('dim_i')}',
              );
            case 1:
              return RadarChartTitle(
                text: sn >= 50
                    ? 'S\n${label('dim_s')}'
                    : 'N\n${label('dim_n')}',
              );
            case 2:
              return RadarChartTitle(
                text: tf >= 50
                    ? 'T\n${label('dim_t')}'
                    : 'F\n${label('dim_f')}',
              );
            case 3:
              return RadarChartTitle(
                text: jp >= 50
                    ? 'J\n${label('dim_j')}'
                    : 'P\n${label('dim_p')}',
              );
            default:
              return const RadarChartTitle(text: '');
          }
        },
      ),
    );
  }
}

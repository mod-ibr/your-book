import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';

class TimeSpendView extends StatefulWidget {
  const TimeSpendView({Key? key}) : super(key: key);

  @override
  State<TimeSpendView> createState() => _TimeSpendViewState();
}

class _TimeSpendViewState extends State<TimeSpendView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: locale.time_spend,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            // tab bar ( day , month )
            Container(
              margin: EdgeInsets.symmetric(horizontal: size.width * .25),
              child: TabBar(
                controller: _tabController,
                labelPadding: const EdgeInsets.only(bottom: 10),
                indicatorWeight: 4,
                tabs: [
                  Text(
                    locale.day,
                    style: theme.textTheme.titleSmall!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    locale.month,
                    style: theme.textTheme.titleSmall!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(bottom: 20, right: 20, left: 20),
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    LineChart(
                      LineChartData(
                        gridData: const FlGridData(
                          show: false,
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            axisNameWidget: Container(),
                            sideTitles: const SideTitles(showTitles: false),
                          ),
                          bottomTitles: const AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              interval: 1,
                              // getTitlesWidget: bottomTitleWidgets,
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              getTitlesWidget: (value, titleMeta) =>
                                  Text("$value h"),
                              reservedSize: 40,
                            ),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border: Border.all(color: const Color(0xff37434d)),
                        ),
                        minX: 0,
                        maxX: 11,
                        minY: 0,
                        maxY: 12,
                        lineBarsData: [
                          LineChartBarData(
                            isStrokeCapRound: true,
                            spots: const [
                              FlSpot(0, 3),
                              FlSpot(2.6, 6),
                              FlSpot(4.9, 8),
                              FlSpot(6.8, 10),
                              FlSpot(8, 4),
                              FlSpot(9.5, 3),
                              FlSpot(11, 4),
                            ],
                            isCurved: true,
                            barWidth: 5,
                            dotData: FlDotData(
                                show: true,
                                checkToShowDot: (spot, barData) => spot.y == 10,
                                getDotPainter: (flSpot, value, barData, val) =>
                                    FlDotCirclePainter(
                                      radius: 10,
                                      color: theme.colorScheme.secondary,
                                    )),
                            belowBarData: BarAreaData(
                              show: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                    LineChart(
                      LineChartData(
                        gridData: const FlGridData(
                          show: false,
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            axisNameWidget: Container(),
                            sideTitles: const SideTitles(showTitles: false),
                          ),
                          bottomTitles: const AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              interval: 1,
                              // getTitlesWidget: bottomTitleWidgets,
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              getTitlesWidget: (value, titleMeta) =>
                                  Text("$value h"),
                              reservedSize: 40,
                            ),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border: Border.all(color: const Color(0xff37434d)),
                        ),
                        minX: 0,
                        maxX: 11,
                        minY: 0,
                        maxY: 12,
                        lineBarsData: [
                          LineChartBarData(
                            isStrokeCapRound: true,
                            spots: const [
                              FlSpot(0, 3),
                              FlSpot(2.6, 6),
                              FlSpot(4.9, 8),
                              FlSpot(6.8, 10),
                              FlSpot(8, 4),
                              FlSpot(9.5, 3),
                              FlSpot(11, 4),
                            ],
                            isCurved: true,
                            barWidth: 5,
                            dotData: FlDotData(
                                show: true,
                                checkToShowDot: (spot, barData) => spot.y == 10,
                                getDotPainter: (flSpot, value, barData, val) =>
                                    FlDotCirclePainter(
                                      radius: 10,
                                      color: theme.colorScheme.secondary,
                                    )),
                            belowBarData: BarAreaData(
                              show: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

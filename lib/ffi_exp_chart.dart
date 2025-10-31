import 'package:flutter/material.dart';
import 'package:highcharts_flutter/highcharts.dart';

class FiiExpChart extends StatelessWidget {
  FiiExpChart({super.key});

  // Chart data for easy replacement with API data in the future
  final List<String> categories = List<String>.generate(50, (index) => 'Day $index');
  final List<List<num>> fiiData = List<List<num>>.generate(50, (index) => [index, 50000 + (index % 3 == 0 ? 30000 : index % 2 == 0 ? 10000 : -20000) + (index * 1500) % 250000]);
  final List<List<num>> diiData = List<List<num>>.generate(50, (index) => [index, -30000 + (index % 3 == 0 ? -15000 : index % 2 == 0 ? 20000 : -10000) + (index * 800) % 180000]);
  final List<List<num>> splineData = List<List<num>>.generate(50, (index) => [index, (index % 2 == 0 ? 20000 : -20000) + (index * 300) % 400000]);

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            HighchartsChart(
              HighchartsOptions(
                chart: HighchartsChartOptions(
                  type: 'column',
                  scrollablePlotArea: HighchartsChartScrollablePlotAreaOptions(
                    // On intial load its right scroll and on widget reload its left scroll  need to check the issue !
                    scrollPositionX: 1,
                    minWidth: fiiData.length * 75
                  )
                ),
                xAxis: [
                  HighchartsXAxisOptions(
                    range: 50,
                    events: HighchartsXAxisEventsOptions(
                      afterSetExtremes: HighchartsCallback((event) => print('afterSetExtremes: $event')),
                    ),
                    min: 0,
                    max: fiiData.length-1,
                    categories: categories,
                  ),
                  
                ],
                legend: HighchartsLegendOptions(
                  enabled: false
                ),
                yAxis: [
                  HighchartsYAxisOptions(
                    title: HighchartsYAxisTitleOptions(
                        text: ''),
                  ),
                ],
                tooltip: HighchartsTooltipOptions(
                  shared: true,
                ),
                plotOptions: HighchartsPlotOptions(
                  spline: HighchartsSplineSeriesOptions(
                    marker: HighchartsSeriesMarkerOptions(
                      enabled: false,
                    )
                  ),
                  column: HighchartsColumnSeriesOptions(
                    pointWidth: 20
                  ),
                ),
                series: [
                  HighchartsColumnSeries(
                    options: HighchartsColumnSeriesOptions(
                      color: "#0277B6"
                    ),
                    name: 'FII',
                    data: fiiData,
                  ),
                  HighchartsColumnSeries(
                    options: HighchartsColumnSeriesOptions(
                      color: "#9D6807"
                    ),
                    name: 'DII',
                    data: diiData,
                  ),
                  HighchartsSplineSeries(
                    name: 'Nifty 50',
                    options: HighchartsSplineSeriesOptions(
                      color: '#2434E7',
                      lineWidth: 2,
                    ),
                    data: splineData,
                  )
                ],
              ),
            ),
          ],
        ),
      );
  }
}

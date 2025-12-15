import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class LineChartWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 22,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(fontSize: 10, color: Colors.black);
                Widget text;
                switch (value.toInt()) {
                  case 1:
                    text = const Text('Jan', style: style);
                    break;
                  case 2:
                    text = const Text('Feb', style: style);
                    break;
                  case 3:
                    text = const Text('Mar', style: style);
                    break;
                  case 4:
                    text = const Text('Apr', style: style);
                    break;
                  case 5:
                    text = const Text('May', style: style);
                    break;
                  default:
                    text = const Text('', style: style);
                    break;
                }
                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  child: text,
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 22,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(fontSize: 10, color: Colors.white);
                Widget text;
                switch (value.toInt()) {
                  case 1:
                    text = const Text('1', style: style);
                    break;
                  case 3:
                    text = const Text('3', style: style);
                    break;
                  case 5:
                    text = const Text('5', style: style);
                    break;
                  case 7:
                    text = const Text('7', style: style);
                    break;
                  default:
                    text = const Text('', style: style);
                    break;
                }
                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  child: text,
                );
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: [
              FlSpot(1, 1),
              FlSpot(2, 1.3),
              FlSpot(3, 1.4),
              FlSpot(4, 3.4),
              FlSpot(5, 7),
            ],
            isCurved: true,
            barWidth: 2,
            color: Colors.blue,
            belowBarData: BarAreaData(show: true, color: Colors.green.withOpacity(0.3)),
          ),
        ],
      ),
    );
  }
}

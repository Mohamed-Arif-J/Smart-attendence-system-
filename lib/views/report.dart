// created by sneha and fathima
//date:21-11-2025
//attendence report page;
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '/const/constants.dart';

class AttendanceReportPage extends StatefulWidget {
  @override
  _AttendanceReportPageState createState() => _AttendanceReportPageState();
}

class _AttendanceReportPageState extends State<AttendanceReportPage> {
  int selectedPeriod = 0;
  int selectedView = 0;

  // DAILY DATA (7 days)
  final List<Map<String, dynamic>> dailyAttendance = [
    {
      "day": "Mon",
      "present": ["Fathima", "Shifa", "Sneha"],
      "absent": ["Aparna"]
    },
    {
      "day": "Tue",
      "present": ["Sneha", "Shifa"],
      "absent": ["Fathima", "Aparna"]
    },
    {
      "day": "Wed",
      "present": ["Aparna", "Fathima", "Shifa",],
      "absent": ["Shilpa", "Sneha"]
    },
    {
      "day": "Thu",
      "present": ["Shifa", "aparna", "Mary"],
      "absent": ["fathima"]
    },
    {
      "day": "Fri",
      "present": ["Anika", "Aparna", "Anupama"],
      "absent": ["Aparna", "Anupama"]
    },
  ];

  // WEEKLY DATA (4 weeks)
  final List<Map<String, dynamic>> weeklyAttendance = [
    {"week": "Week 1", "present": ["sneha",], "absent": ["shifa"]},
    {"week": "Week 2", "present": ["fathima",], "absent": ["anupama", "anika"]},
    {"week": "Week 3", "present": ["shifa"], "absent": ["aparna", "fathima"]},
    {"week": "Week 4", "present": ["anupama "], "absent": ["fathima"]},
  ];

  // YEARLY DATA (12 months)
  final List<Map<String, dynamic>> yearlyAttendance = [
    {"month": "Jan", "present": ["shifa", "fathima"], "absent": ["anika"]},
    {"month": "Feb", "present": ["anupama"], "absent": []},
    {"month": "Mar", "present": ["anika"], "absent": ["fathima"]},
    {"month": "Apr", "present": ["sneha", "fathima"], "absent": ["shifa"]},
    {"month": "May", "present": ["shilpa"], "absent": ["anupama",]},
    {"month": "Jun", "present": ["aparna", "vismaya"], "absent": ["anupama"]},
    {"month": "Jul", "present": ["daya"], "absent": ["shifa", "sneha"]},
    {"month": "Aug", "present": ["daya"], "absent": ["anupama", "shifa"]},
    {"month": "Sep", "present": ["fathima"], "absent": ["anupama"]},
    {"month": "Oct", "present": ["aparna"], "absent": ["sneha", "fathima"]},
    {"month": "Nov", "present": ["daya", "anupama"], "absent": ["fathima"]},
    {"month": "Dec", "present": ["fathima"], "absent": ["anika", "sneha"]},
  ];

  // GET CURRENT PERIOD'S ATTENDANCE DATA
  List<Map<String, dynamic>> get activeData {
    if (selectedPeriod == 0) return dailyAttendance;
    if (selectedPeriod == 1) return weeklyAttendance;
    return yearlyAttendance;
  }

  get static => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Attendance Report"),
      ),

      body: Column(
        children: [
          SizedBox(height: 10),

          //  PERIOD BUTTONS: DAILY, WEEKLY ,YEARLY
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildPeriodButton("Daily", 0),
              buildPeriodButton("Weekly", 1),
              buildPeriodButton("Yearly", 2),
            ],
          ),

          SizedBox(height: 5),

          //  VIEW BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildViewButton("List", 0),
              buildViewButton("Pie", 1),
              buildViewButton("Bar", 2),
            ],
          ),

          SizedBox(height: 10),

          // - SWITCH CONTENT VIEW
          Expanded(
            child: IndexedStack(
              index: selectedView,
              children: [
                buildListView(),
                buildPieChart(),
                buildBarChart(),
              ],
            ),
          )
        ],
      ),
    );
  }

  //PERIOD BUTTON
  Widget buildPeriodButton(String title, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: selectedPeriod == index
              ? Colors.black
              : Colors.black, // Text color
          backgroundColor: selectedPeriod == index
              ? Colors.green
              : Colors.grey, // Button background
        ),
        onPressed: () => setState(() => selectedPeriod = index),
        child: Text(title),
      ),
    );
  }

  // VIEW SELECTOR BUTTON
  Widget buildViewButton(String title, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: selectedView == index ? Colors.green : Colors.grey,
        ),
        onPressed: () => setState(() => selectedView = index),
        child: Text(title),
      ),
    );
  }

  //  LIST VIEW FOR DAILY / WEEKLY / YEARLY
  Widget buildListView() {
    return ListView.builder(
      itemCount: activeData.length,
      itemBuilder: (context, index) {
        final entry = activeData[index];

        // for daily → entry["day"]
        // for weekly → entry["week"]
        // for yearly → entry["month"]
        final title = entry["day"] ?? entry["week"] ?? entry["month"];

        final present = List<String>.from(entry["present"]);
        final absent = List<String>.from(entry["absent"]);

        return Card(
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),

                // Present
                if (present.isNotEmpty)
                  Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text("Present: ${present.join(', ')}",
                            style:
                            TextStyle(color: Colors.green[700], fontSize: 16)),
                      )
                    ],
                  ),

                // Absent
                if (absent.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Row(
                      children: [
                        Icon(Icons.cancel, color: Colors.red),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text("Absent: ${absent.join(', ')}",
                              style: TextStyle(
                                  color: Colors.red[700], fontSize: 16)),
                        )
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // PIE CHART (TOTAL PRESENT/ABSENT)
  Widget buildPieChart() {
    int totalPresent = 0;
    int totalAbsent = 0;

    for (var item in activeData) {
      totalPresent += (item["present"] as List).length;
      totalAbsent += (item["absent"] as List).length;
    }

    return Padding(
      padding: EdgeInsets.all(20),
      child: PieChart(
        PieChartData(
          sectionsSpace: 4,
          centerSpaceRadius: 40,
          sections: [
            PieChartSectionData(
              value: totalPresent.toDouble(),
              color: Colors.green,
              title: "Present\n$totalPresent",
              radius: 70,
              titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            PieChartSectionData(
              value: totalAbsent.toDouble(),
              color: Colors.red,
              title: "Absent\n$totalAbsent",
              radius: 70,
              titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
  // BAR CHART (PRESENT COUNT PER DAY/WEEK/MONTH)

  Widget buildBarChart() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: BarChart(
        BarChartData(
          borderData: FlBorderData(show: false),

          // ---------------- TITLES (X-axis labels) ----------------
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  if (selectedPeriod == 0) {
                    const labels = [
                      'Mon',
                      'Tue',
                      'Wed',
                      'Thu',
                      'Fri',
                      'Sat',
                      'Sun'
                    ];
                    return Text(labels[value.toInt() % 7]);
                  } else if (selectedPeriod == 1) {
                    const labels = ['W1', 'W2', 'W3', 'W4'];
                    return Text(labels[value.toInt() % 4]);
                  } else {
                    const labels = [
                      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
                    ];
                    return Text(labels[value.toInt() % 12]);
                  }
                },
              ),
            ),
          ),

          barGroups: List.generate(activeData.length, (index) {
            int presentCount = (activeData[index]["present"] as List).length;
            int absentCount = (activeData[index]["absent"] as List).length;

            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  width: 22,
                  toY: (presentCount + absentCount).toDouble(),
                  rodStackItems: [
                    // PRESENT PART
                    BarChartRodStackItem(
                      0,
                      presentCount.toDouble(),
                      Colors.green,
                    ),

                    // ABSENT PART
                    BarChartRodStackItem(
                      presentCount.toDouble(),
                      (presentCount + absentCount).toDouble(),
                      Colors.red,
                    ),
                  ],
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
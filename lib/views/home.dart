// created by arif, visakh, shilpa
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../providers/authentication.dart';
import '../const/constants.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String userName = "";
  String fullName = "";
  String? profileUrl;

  @override
  void initState() {
    super.initState();
    loadUserName();
  }

  void loadUserName() async {
    Auth auth = Auth();
    var user = await auth.getUser();

    setState(() {
      userName = user?.username ?? "";
      fullName = user?.fullName ?? "";
      profileUrl = user?.profileUrl;
    });
  }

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
      "present": ["Aparna", "Fathima", "Shifa"],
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

  int getTotalPresent() {
    int total = 0;
    for (var day in dailyAttendance) {
      total += (day["present"] as List).length;
    }
    return total;
  }

  int getTotalAbsent() {
    int total = 0;
    for (var day in dailyAttendance) {
      total += (day["absent"] as List).length;
    }
    return total;
  }

  int getTotalStudents() {
    Set<String> uniqueStudents = {};
    for (var day in dailyAttendance) {
      uniqueStudents.addAll((day["present"] as List).cast<String>());
      uniqueStudents.addAll((day["absent"] as List).cast<String>());
    }
    return uniqueStudents.length;
  }

  Widget buildCircularProgressChart() {
    int totalPresent = getTotalPresent();
    int totalAbsent = getTotalAbsent();

    int totalStudents = totalPresent + totalAbsent;
    double percent = totalStudents == 0 ? 0 : totalPresent / totalStudents;

    // fixed chart colors (same in light + dark)
    const chartGreen = Color(0xFF3FAE49);
    const chartRed = Color(0xFFD9534F);

    return Center(
      child: CircularPercentIndicator(
        radius: 120,
        lineWidth: 18,
        percent: percent,
        progressColor: chartGreen,
        backgroundColor: chartRed,
        circularStrokeCap: CircularStrokeCap.round,
        animation: true,
        animationDuration: 2000,
        center: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${(percent * 100).toStringAsFixed(1)}%",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            SizedBox(height: 5),
            Text("Present: $totalPresent",
                style: TextStyle(color: Theme.of(context).colorScheme.onBackground)),
            Text("Absent: $totalAbsent",
                style: TextStyle(color: Theme.of(context).colorScheme.onBackground)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: colors.background,        // THEME background
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              // ----------- HEADER ----------
              Container(
                width: MediaQuery.of(context).size.width * 0.95,
                decoration: BoxDecoration(
                  color: colors.surface,          // THEME container color
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: colors.primary, width: 2),
                ),
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: colors.secondaryContainer,
                      backgroundImage: (profileUrl != null && profileUrl!.isNotEmpty)
                          ? NetworkImage(profileUrl!)
                          : null,
                      child: (profileUrl == null || profileUrl!.isEmpty)
                          ? Icon(Icons.person, size: 40, color: colors.onSurface)
                          : null,
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "Welcome $fullName",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.onSurface,
                          fontWeight: FontWeight.w600,
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              // ----------- STATS BOX ----------
              Container(
                width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: colors.primary, width: 2),
                ),
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    statsBox("Total", getTotalStudents(), colors),
                    statsBox("Present", getTotalPresent(), colors),
                    statsBox("Absent", getTotalAbsent(), colors),
                  ],
                ),
              ),

              SizedBox(height: 25),

              // ----------- MENU ----------
              menuItem("Add Class", Icons.add_circle_outline, '/addClass', colors),
              menuItem("Courses", Icons.menu_book, '/courses', colors),
              menuItem("Assignments", Icons.edit, '/assignments', colors),
              menuItem("View Students", Icons.remove_red_eye, '/total_list', colors),
              menuItem("Add Hours", Icons.add_circle_outline, '/addHours', colors),
              menuItem("Timetable", Icons.calendar_month_outlined, '/timetable', colors),

              SizedBox(height: 20),

              SizedBox(height: 250, child: buildCircularProgressChart()),
            ],
          ),
        ),
      ),
    );
  }

  // ----------- WIDGET HELPERS ----------

  Widget statsBox(String title, int value, ColorScheme colors) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.primary, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(color: colors.onSurface)),
          Text(
            "$value",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget menuItem(String title, IconData icon, String route, ColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colors.primary, width: 2),
          ),
          padding: EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon, color: colors.onSurface),
              SizedBox(width: 20),
              Text(
                title,
                style: TextStyle(fontSize: 16, color: colors.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

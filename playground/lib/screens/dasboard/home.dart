import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final stats = [
    {'title': 'Loans', 'count': 120, 'icon': Icons.attach_money},
    {'title': 'Welfare Cases', 'count': 34, 'icon': Icons.favorite},
    {'title': 'AGM Events', 'count': 3, 'icon': Icons.event},
    {'title': 'Members', 'count': 524, 'icon': Icons.group},
  ];

  final navItems = [
    {'title': 'Welfare', 'icon': Icons.favorite, 'route': '/welfare'},
    {'title': 'Members', 'icon': Icons.group, 'route': '/members'},
    {'title': 'Loans', 'icon': Icons.attach_money, 'route': '/loans'},
    {'title': 'AGM', 'icon': Icons.event, 'route': '/agm'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: stats.map((stat) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      stat['icon'] as IconData,
                      size: 40,
                      color: Colors.blueAccent,
                    ),
                    SizedBox(height: 12),
                    Text(
                      '${stat['count']}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(stat['title'] as String),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: navItems.map((item) {
          return BottomNavigationBarItem(
            icon: Icon(item['icon'] as IconData),
            label: item['title'] as String,
          );
        }).toList(),
        onTap: (index) {
          Navigator.pushNamed(context, navItems[index]['route'] as String);
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(
          //     content: Text('Navigating to ${navItems[index]['title']}'),
          //   ),
          // );
        },
      ),
    );
  }
}

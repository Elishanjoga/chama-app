import 'package:flutter/material.dart';

class WelfareScreen extends StatefulWidget {
  @override
  _WelfareScreenState createState() => _WelfareScreenState();
}

class _WelfareScreenState extends State<WelfareScreen> {
  final List<Map<String, String>> welfareMembers = [
    {'name': 'John Doe', 'status': 'Registered'},
    {'name': 'Jane Smith', 'status': 'Pending'},
    {'name': 'Michael Kim', 'status': 'Registered'},
    {'name': 'Alice Wanjiku', 'status': 'Pending'},
    {'name': 'Daniel Otieno', 'status': 'Registered'},
  ];

  String searchQuery = '';

  final List<Map<String, dynamic>> stats = [
    {'title': 'Cases Solved', 'value': '45', 'icon': Icons.check_circle},
    {
      'title': 'Amount Released',
      'value': 'KES 320,000',
      'icon': Icons.money_off,
    },
    {
      'title': 'Collected (Registration)',
      'value': 'KES 150,000',
      'icon': Icons.app_registration,
    },
    {
      'title': 'Collected (Replenishment)',
      'value': 'KES 100,000',
      'icon': Icons.refresh,
    },
  ];

  List<Map<String, String>> get filteredMembers {
    return welfareMembers
        .where(
          (member) =>
              member['name']!.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();
  }

  void _approveRequest() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Approve Welfare Request'),
        content: Text('Are you sure you want to approve this request?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Request Approved')));
            },
            child: Text('Approve'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welfare'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Stat Cards
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 3 / 2,
              physics: NeverScrollableScrollPhysics(),
              children: stats.map((stat) {
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(stat['icon'], size: 36, color: Colors.teal),
                        SizedBox(height: 10),
                        Text(
                          stat['value'],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(stat['title']),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 20),

            // Approve Request Button
            ElevatedButton.icon(
              onPressed: _approveRequest,
              icon: Icon(Icons.check),
              label: Text('Approve Request'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: TextStyle(fontSize: 16),
              ),
            ),

            SizedBox(height: 30),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search member by name...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),

            SizedBox(height: 20),

            // Welfare Members Table
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Welfare Members',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8),

            filteredMembers.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text('No members found.'),
                  )
                : DataTable(
                    columnSpacing: 20,
                    columns: const [
                      DataColumn(label: Text('Name')),
                      DataColumn(label: Text('Registration Status')),
                    ],
                    rows: filteredMembers.map((member) {
                      return DataRow(
                        cells: [
                          DataCell(Text(member['name']!)),
                          DataCell(Text(member['status']!)),
                        ],
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }
}

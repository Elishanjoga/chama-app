import 'package:flutter/material.dart';

class LoansScreen extends StatefulWidget {
  @override
  _LoansScreenState createState() => _LoansScreenState();
}

class _LoansScreenState extends State<LoansScreen> {
  final List<Map<String, dynamic>> loanStats = [
    {
      'title': 'Amount Disbursed',
      'value': 'KES 5,000,000',
      'icon': Icons.money,
    },
    {'title': 'Loan Applications', 'value': '320', 'icon': Icons.note_add},
    {
      'title': 'Pending Applications',
      'value': '27',
      'icon': Icons.pending_actions,
    },
    {'title': 'Total Repayments', 'value': 'KES 3,100,000', 'icon': Icons.paid},
    {
      'title': 'Pending Repayments',
      'value': 'KES 1,200,000',
      'icon': Icons.schedule,
    },
  ];

  final List<Map<String, String>> loanMembers = [
    {'name': 'John Doe', 'status': 'Pending'},
    {'name': 'Grace Wambui', 'status': 'Approved'},
    {'name': 'Michael Kim', 'status': 'Rejected'},
    {'name': 'Alice Njeri', 'status': 'Processing'},
    {'name': 'Daniel Otieno', 'status': 'Pending'},
  ];

  void _approveLoan() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Approve Loan Application'),
        content: Text(
          'Are you sure you want to approve the selected loan application?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Loan Application Approved')),
              );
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
      appBar: AppBar(title: Text('Loans'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Cards
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 3 / 2,
              children: loanStats.map((stat) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(stat['icon'], size: 36, color: Colors.indigo),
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

            // Approve Loan Button
            ElevatedButton.icon(
              onPressed: _approveLoan,
              icon: Icon(Icons.check_circle_outline),
              label: Text('Approve Loan Application'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: TextStyle(fontSize: 16),
              ),
            ),

            SizedBox(height: 30),

            // Member Loan Table
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Loan Applications',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8),
            DataTable(
              columnSpacing: 20,
              columns: const [
                DataColumn(label: Text('Member Name')),
                DataColumn(label: Text('Loan Status')),
              ],
              rows: loanMembers.map((member) {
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

import 'package:flutter/material.dart';

class AgmScreen extends StatefulWidget {
  @override
  _AgmScreenState createState() => _AgmScreenState();
}

class _AgmScreenState extends State<AgmScreen> {
  List<Map<String, dynamic>> agmEvents = [
    {
      'title': '2024 AGM - Nairobi',
      'date': '2024-11-15',
      'status': 'Upcoming',
      'rsvp': 152,
    },
    {
      'title': '2023 AGM - Mombasa',
      'date': '2023-10-10',
      'status': 'Completed',
      'rsvp': 134,
    },
    {
      'title': '2022 AGM - Kisumu',
      'date': '2022-09-05',
      'status': 'Completed',
      'rsvp': 140,
    },
    {
      'title': '2021 AGM - Cancelled',
      'date': '2021-08-20',
      'status': 'Cancelled',
      'rsvp': 0,
    },
  ];

  final List<String> statusFilterOptions = [
    'All',
    'Upcoming',
    'Completed',
    'Cancelled',
  ];
  String searchQuery = '';
  String selectedStatus = 'All';

  List<Map<String, dynamic>> get filteredAGMs {
    return agmEvents.where((event) {
      final matchesSearch = event['title'].toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
      final matchesStatus =
          selectedStatus == 'All' || event['status'] == selectedStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  void _showCreateAgmDialog() {
    String title = '';
    DateTime? selectedDate;
    String status = 'Upcoming';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Create AGM Event'),
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(labelText: 'AGM Title'),
                  onChanged: (val) => title = val,
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      selectedDate == null
                          ? 'Pick Date'
                          : 'Date: ${selectedDate!.toLocal()}'.split(' ')[0],
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) {
                          setDialogState(() {
                            selectedDate = picked;
                          });
                        }
                      },
                      child: Text('Select'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: status,
                  items: ['Upcoming', 'Completed', 'Cancelled']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (val) => status = val!,
                  decoration: InputDecoration(labelText: 'Status'),
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (title.isNotEmpty && selectedDate != null) {
                setState(() {
                  agmEvents.add({
                    'title': title,
                    'date': selectedDate!.toString().split(' ')[0],
                    'status': status,
                    'rsvp': 0,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: Text('Create'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AGM Events'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search and filter
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search AGM by title',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (val) => setState(() => searchQuery = val),
                  ),
                ),
                SizedBox(width: 10),
                DropdownButton<String>(
                  value: selectedStatus,
                  items: statusFilterOptions
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        ),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => selectedStatus = val!),
                ),
              ],
            ),

            SizedBox(height: 16),

            // Create AGM button
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: _showCreateAgmDialog,
                icon: Icon(Icons.add),
                label: Text('Create AGM'),
              ),
            ),

            SizedBox(height: 16),

            // AGM List
            Expanded(
              child: ListView.builder(
                itemCount: filteredAGMs.length,
                itemBuilder: (context, index) {
                  final agm = filteredAGMs[index];
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: Icon(
                        Icons.event,
                        size: 32,
                        color: Colors.deepPurple,
                      ),
                      title: Text(agm['title']),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Date: ${agm['date']}'),
                          Text('Status: ${agm['status']}'),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.people),
                          Text('${agm['rsvp']} RSVP'),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

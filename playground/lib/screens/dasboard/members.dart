import 'package:flutter/material.dart';

class MembersScreen extends StatefulWidget {
  @override
  _MembersScreenState createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  final List<Map<String, dynamic>> allMembers = [
    {'name': 'John Doe', 'role': 'Member', 'status': 'Active'},
    {'name': 'Alice Wanjiku', 'role': 'Admin', 'status': 'Pending'},
    {'name': 'Brian Kim', 'role': 'Member', 'status': 'Disabled'},
    {'name': 'Grace Njeri', 'role': 'Treasurer', 'status': 'Active'},
  ];

  String searchQuery = '';
  String selectedStatusFilter = 'All';

  final List<String> statuses = ['All', 'Active', 'Pending', 'Disabled'];

  List<Map<String, dynamic>> get filteredMembers {
    return allMembers.where((member) {
      final nameMatch = member['name'].toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
      final statusMatch =
          selectedStatusFilter == 'All' ||
          member['status'] == selectedStatusFilter;
      return nameMatch && statusMatch;
    }).toList();
  }

  void _showAddMemberDialog() {
    String name = '';
    String role = 'Member';
    String status = 'Pending';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add New Member'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Full Name'),
              onChanged: (val) => name = val,
            ),
            DropdownButtonFormField<String>(
              value: role,
              decoration: InputDecoration(labelText: 'Role'),
              items: [
                'Member',
                'Admin',
                'Treasurer',
              ].map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
              onChanged: (val) => role = val!,
            ),
            DropdownButtonFormField<String>(
              value: status,
              decoration: InputDecoration(labelText: 'Status'),
              items: [
                'Active',
                'Pending',
                'Disabled',
              ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) => status = val!,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (name.trim().isNotEmpty) {
                setState(() {
                  allMembers.add({
                    'name': name,
                    'role': role,
                    'status': status,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  void _disableMember(int index) {
    setState(() {
      allMembers[index]['status'] = 'Disabled';
    });
  }

  void _changeRole(int index, String? newRole) {
    if (newRole != null) {
      setState(() {
        allMembers[index]['role'] = newRole;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Members'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search & Filter
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search members by name',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (val) {
                      setState(() {
                        searchQuery = val;
                      });
                    },
                  ),
                ),
                SizedBox(width: 10),
                DropdownButton<String>(
                  value: selectedStatusFilter,
                  items: statuses.map((status) {
                    return DropdownMenuItem(value: status, child: Text(status));
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedStatusFilter = val!;
                    });
                  },
                ),
              ],
            ),

            SizedBox(height: 16),

            // Add Member Button
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: _showAddMemberDialog,
                icon: Icon(Icons.person_add),
                label: Text('Add Member'),
              ),
            ),

            SizedBox(height: 10),

            // Members Table
            Expanded(
              child: ListView.builder(
                itemCount: filteredMembers.length,
                itemBuilder: (context, index) {
                  final member = filteredMembers[index];
                  final originalIndex = allMembers.indexOf(member);
                  return Card(
                    elevation: 2,
                    margin: EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: CircleAvatar(child: Text(member['name'][0])),
                      title: Text(member['name']),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Status: ${member['status']}'),
                          Row(
                            children: [
                              Text('Role: '),
                              DropdownButton<String>(
                                value: member['role'],
                                items:
                                    [
                                          'Member',
                                          'Super Admin',
                                          'Treasurer',
                                          'Loans',
                                          'Welfare',
                                          'AGM',
                                        ]
                                        .map(
                                          (role) => DropdownMenuItem(
                                            value: role,
                                            child: Text(role),
                                          ),
                                        )
                                        .toList(),
                                onChanged: (val) =>
                                    _changeRole(originalIndex, val),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.block, color: Colors.red),
                        tooltip: 'Disable Member',
                        onPressed: () => _disableMember(originalIndex),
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

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/branch.dart';
import '../widgets/dialogs/add_branch_dialog.dart';

class BranchLocatorScreen extends StatefulWidget {
  @override
  _BranchLocatorScreenState createState() => _BranchLocatorScreenState();
}

class _BranchLocatorScreenState extends State<BranchLocatorScreen> {
  List<Branch> branches = [
    Branch(
      id: 1,
      name: 'Main Branch - Johannesburg',
      address: '123 Church Street, Johannesburg',
      pastor: 'Rev. John Smith',
      phone: '+27 11 123 4567',
    ),
    Branch(
      id: 2,
      name: 'Pretoria Branch',
      address: '456 Faith Avenue, Pretoria',
      pastor: 'Rev. Mary Johnson',
      phone: '+27 12 987 6543',
    ),
    Branch(
      id: 3,
      name: 'Durban Branch',
      address: '789 Grace Road, Durban',
      pastor: 'Rev. David Williams',
      phone: '+27 31 456 7890',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AddBranchDialog(
                  onAdd: (name, address, pastor, phone) {
                    setState(() {
                      branches.add(Branch(
                        id: branches.length + 1,
                        name: name,
                        address: address,
                        pastor: pastor,
                        phone: phone,
                      ));
                    });
                  },
                ),
              );
            },
            icon: Icon(Icons.add_location),
            label: Text('Add Branch'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: branches.length,
            padding: EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final branch = branches[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16),
                color: Color(0xFF16213e),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        branch.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                      Divider(height: 24, color: Colors.grey.shade700),
                      _buildInfoRow(Icons.location_on, branch.address),
                      SizedBox(height: 8),
                      _buildInfoRow(Icons.person, branch.pastor),
                      SizedBox(height: 8),
                      _buildInfoRow(Icons.phone, branch.phone),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                final url = Uri.parse('tel:${branch.phone}');
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                }
                              },
                              icon: Icon(Icons.call, size: 18),
                              label: Text('Call'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                // Open in Google Maps
                                final url = Uri.parse(
                                  'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(branch.address)}',
                                );
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url, mode: LaunchMode.externalApplication);
                                }
                              },
                              icon: Icon(Icons.directions, size: 18),
                              label: Text('Navigate'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.grey.shade300),
          ),
        ),
      ],
    );
  }
}

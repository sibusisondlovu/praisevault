import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/revival.dart';
import '../widgets/dialogs/add_revival_dialog.dart';

class RevivalScreen extends StatefulWidget {
  final bool isPro;

  RevivalScreen({required this.isPro});

  @override
  _RevivalScreenState createState() => _RevivalScreenState();
}

class _RevivalScreenState extends State<RevivalScreen> {
  List<Revival> revivals = [
    Revival(
      id: 1,
      title: 'Easter Revival 2025',
      date: 'April 18-20, 2025',
      location: 'Main Church',
      liveLink: 'https://youtube.com/live/example1',
    ),
    Revival(
      id: 2,
      title: 'Youth Camp Revival',
      date: 'July 15-17, 2025',
      location: 'Camp Grounds',
      liveLink: 'https://youtube.com/live/example2',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (!widget.isPro)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12),
            color: Colors.amber.shade700,
            child: Text(
              '📺 Ad-free experience with Pro',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        Padding(
          padding: EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AddRevivalDialog(
                  onAdd: (title, date, location, link) {
                    setState(() {
                      revivals.add(Revival(
                        id: revivals.length + 1,
                        title: title,
                        date: date,
                        location: location,
                        liveLink: link,
                      ));
                    });
                  },
                ),
              );
            },
            icon: Icon(Icons.add),
            label: Text('Add Revival'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: revivals.length,
            padding: EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final revival = revivals[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16),
                color: Color(0xFF16213e),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.event, color: Colors.purple),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              revival.title,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                          SizedBox(width: 8),
                          Text(revival.date, style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16, color: Colors.grey),
                          SizedBox(width: 8),
                          Text(revival.location, style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () async {
                          final url = Uri.parse(revival.liveLink);
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url, mode: LaunchMode.externalApplication);
                          }
                        },
                        icon: Icon(Icons.live_tv),
                        label: Text('Watch Live Stream'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          minimumSize: Size(double.infinity, 45),
                        ),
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
}

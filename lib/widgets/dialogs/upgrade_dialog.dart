import 'package:flutter/material.dart';

class UpgradeDialog extends StatelessWidget {
  final VoidCallback onUpgrade;

  const UpgradeDialog({Key? key, required this.onUpgrade}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Upgrade to Pro'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Get PraiseVault Pro and enjoy:'),
          SizedBox(height: 16),
          _buildBenefit('Ad-free listening'),
          _buildBenefit('Offline downloads'),
          _buildBenefit('Upload unlimited songs'),
          _buildBenefit('Priority support'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Maybe Later'),
        ),
        ElevatedButton(
          onPressed: () {
            onUpgrade();
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Welcome to Pro! 🎉')),
            );
          },
          child: Text('Upgrade Now'),
        ),
      ],
    );
  }

  Widget _buildBenefit(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.purple, size: 20),
          SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }
}

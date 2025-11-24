import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../services/qr_service.dart';
import '../../widgets/qr_scanner_widget.dart';

class QRScannerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Guest Access'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: QRScannerWidget(
              onQRScanned: (String data) {
                _handleScannedData(context, data);
              },
              instructions:
                  'Enter the manual access code provided by an authorized user',
            ),
          ),
          _buildInfoSection(context),
        ],
      ),
    );
  }

  void _handleScannedData(BuildContext context, String data) {
    if (QRService.validateQRData(data)) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.setGuestUser();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Guest access granted! Welcome!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Invalid access code. Please enter a valid code.'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  Widget _buildInfoSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: Colors.blue, size: 20),
              SizedBox(width: 8),
              Text(
                'How to get an access code?',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            'Ask an authorized user to generate an access code from their app. '
            'This will give you limited guest access to the application features.',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Divider(),
          SizedBox(height: 8),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Back to Login'),
          ),
        ],
      ),
    );
  }
}

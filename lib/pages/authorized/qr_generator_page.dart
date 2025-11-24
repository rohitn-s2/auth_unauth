import 'package:flutter/material.dart';
import '../../services/qr_service.dart';

class QRGeneratorPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final qrData = QRService.generateAuthQRData();
    final manualCode = QRService.generateManualCode();

    return Scaffold(
      appBar: AppBar(
        title: Text('Generate Access Code'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text(
                        'Guest Access Code',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),
                      // Code display
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue, width: 2),
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.blue[50],
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.code, size: 40, color: Colors.blue),
                            SizedBox(height: 10),
                            Text(
                              manualCode,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'monospace',
                                color: Colors.blue[700],
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Access Code',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      _buildCodeInfo(),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          _showCodeDetails(context, manualCode, qrData);
                        },
                        child: Text('Show Code Details'),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              _buildInstructions(),
            ],
          ),
        ),
      ),
    );
  }

  void _showCodeDetails(
      BuildContext context, String manualCode, String qrData) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Access Code Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Manual Code: $manualCode'),
            SizedBox(height: 10),
            Text('Full Data: ${qrData.substring(0, 30)}...'),
            SizedBox(height: 10),
            Text('Valid until: ${DateTime.now().add(Duration(hours: 24))}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeInfo() {
    return Column(
      children: [
        InfoRow(
          icon: Icons.timer,
          text: 'Valid for 24 hours',
          color: Colors.orange,
        ),
        SizedBox(height: 8),
        InfoRow(
          icon: Icons.security,
          text: 'One-time use only',
          color: Colors.green,
        ),
        SizedBox(height: 8),
        InfoRow(
          icon: Icons.person_outline,
          text: 'Provides guest access',
          color: Colors.blue,
        ),
      ],
    );
  }

  Widget _buildInstructions() {
    return Card(
      color: Colors.grey[50],
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Instructions:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '1. Share this access code with users who need guest access\n'
              '2. They can enter it in the guest access section of the app\n'
              '3. Guest access provides limited functionality\n'
              '4. Each code can only be used once',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const InfoRow({
    Key? key,
    required this.icon,
    required this.text,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

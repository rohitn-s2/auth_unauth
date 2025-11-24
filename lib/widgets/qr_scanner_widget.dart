import 'package:flutter/material.dart';
import 'custom_button.dart';

class QRScannerWidget extends StatelessWidget {
  final Function(String) onQRScanned;
  final String? instructions;

  const QRScannerWidget({
    Key? key,
    required this.onQRScanned,
    this.instructions = 'Enter the manual access code below',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildManualCodeInput();
  }

  Widget _buildManualCodeInput() {
    final codeController = TextEditingController();

    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // Scanner placeholder
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.qr_code_scanner, size: 50, color: Colors.grey[600]),
                SizedBox(height: 10),
                Text(
                  'Manual Code Entry',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Camera scanning not available',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            instructions!,
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          TextField(
            controller: codeController,
            decoration: InputDecoration(
              labelText: 'Enter Access Code',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.code),
              hintText: 'e.g., GU123456',
            ),
          ),
          SizedBox(height: 16),
          CustomButton(
            text: 'Validate Code',
            onPressed: () {
              if (codeController.text.isNotEmpty) {
                onQRScanned('AUTH_QR_APP_GUEST_${codeController.text}');
              }
            },
            backgroundColor: Colors.blue,
          ),
          SizedBox(height: 10),
          CustomOutlinedButton(
            text: 'Use Demo Code',
            onPressed: () {
              onQRScanned(
                  'AUTH_QR_APP_GUEST_${DateTime.now().millisecondsSinceEpoch}');
            },
            borderColor: Colors.orange,
            textColor: Colors.orange,
          ),
        ],
      ),
    );
  }
}

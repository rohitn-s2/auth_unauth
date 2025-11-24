class QRService {
  static String generateAuthQRData() {
    return 'AUTH_QR_APP_GUEST_${DateTime.now().millisecondsSinceEpoch}';
  }

  static bool validateQRData(String data) {
    return data.startsWith('AUTH_QR_APP_GUEST_');
  }

  static String generateManualCode() {
    final now = DateTime.now();
    return 'GU${now.month}${now.day}${now.hour}${now.minute}';
  }
}

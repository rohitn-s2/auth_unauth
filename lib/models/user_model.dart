class User {
  final String id;
  final String mobileNumber;
  final String name;
  final bool isGuest;

  User({
    required this.id,
    required this.mobileNumber,
    required this.name,
    this.isGuest = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mobileNumber': mobileNumber,
      'name': name,
      'isGuest': isGuest,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      mobileNumber: json['mobileNumber'],
      name: json['name'],
      isGuest: json['isGuest'] ?? false,
    );
  }
}

class User {
  final String id;
  final String email;
  final String? displayName;
  final int age;
  final bool isActive;

  const User({
    required this.id,
    required this.email,
    this.displayName,
    required this.age,
    required this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: _readString(json, 'id'),
      email: _readString(json, 'email'),
      displayName: json['displayName']?.toString(),
      age: _readInt(json, 'age'),
      isActive: _readBool(json, 'isActive'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'age': age,
      'isActive': isActive,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? displayName,
    int? age,
    bool? isActive,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      age: age ?? this.age,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, displayName: $displayName, age: $age, isActive: $isActive)';
  }

  static String _readString(Map<String, dynamic> json, String key) {
    final value = json[key];
    return value?.toString() ?? '';
  }

  static int _readInt(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static bool _readBool(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value?.toString().toLowerCase();
    if (text == 'true' || text == '1' || text == 'yes') return true;
    if (text == 'false' || text == '0' || text == 'no') return false;
    return false;
  }
}

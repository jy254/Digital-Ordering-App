class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String status;
  final String joinDate;
  final String lastLogin;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.status,
    required this.joinDate,
    required this.lastLogin,
  });

  // Convert from Map to User object
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: map['role'] ?? 'Customer',
      status: map['status'] ?? 'Active',
      joinDate: map['joinDate'] ?? '',
      lastLogin: map['lastLogin'] ?? '',
    );
  }

  // Convert from User object to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'status': status,
      'joinDate': joinDate,
      'lastLogin': lastLogin,
    };
  }

  // Create a copy with updated fields
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? role,
    String? status,
    String? joinDate,
    String? lastLogin,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      status: status ?? this.status,
      joinDate: joinDate ?? this.joinDate,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }
}
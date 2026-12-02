class User {
  final int id;
  final String name;
  final String email;
  final String role;
  final String token;
  final String? avatarUrl;
  final String? address;
  final double? latitude;
  final double? longitude;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
    this.avatarUrl,
    this.address,
    this.latitude,
    this.longitude,
  });

  User copyWith({
    String? name,
    String? avatarUrl,
    String? address,
    double? latitude,
    double? longitude,
  }) =>
      User(
        id: id,
        name: name ?? this.name,
        email: email,
        role: role,
        token: token,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
      );

  factory User.fromJson(Map<String, dynamic> json, String token) {
    return User(
      id: int.parse(json['id'].toString()),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? 'client',
      token: token,
      avatarUrl: json['avatar_url']?.toString(),
      address: json['address']?.toString(),
      latitude: json['latitude'] != null
          ? double.tryParse(json['latitude'].toString())
          : null,
      longitude: json['longitude'] != null
          ? double.tryParse(json['longitude'].toString())
          : null,
    );
  }
}
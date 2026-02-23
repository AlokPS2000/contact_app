class Contact {
  final String id;
  final String name;
  final String phone;
  final String email;
  final bool isFavorite;
  final bool isSynced;

  Contact({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.isFavorite = false,
    this.isSynced = false,
  });

  Contact copyWith({
    bool? isFavorite,
    bool? isSynced,
  }) {
    return Contact(
      id: id,
      name: name,
      phone: phone,
      email: email,
      isFavorite: isFavorite ?? this.isFavorite,
      isSynced: isSynced ?? this.isSynced,
    );
  }
}
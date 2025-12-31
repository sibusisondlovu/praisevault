class Branch {
  final int id;
  final String name;
  final String address;
  final String pastor;
  final String phone;

  Branch({
    required this.id,
    required this.name,
    required this.address,
    required this.pastor,
    required this.phone,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      pastor: json['pastor'],
      phone: json['phone'],
    );
  }
}

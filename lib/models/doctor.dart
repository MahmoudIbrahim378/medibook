class Doctor {
  final int id;
  final String name, city, phone;
  const Doctor({
    required this.id,
    required this.name,
    required this.city,
    required this.phone,
  });
  factory Doctor.fromJson(Map<String, dynamic> json) => Doctor(
    id: json['id'],
    name: json['name'],
    city: json['address']['city'],
    phone: json['phone'],
  );
}

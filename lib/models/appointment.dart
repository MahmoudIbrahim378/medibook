class Appointment {
  final int? id;
  final int doctorId;
  final String doctorName, patientName, phone, date, time, userEmail;
  const Appointment({
    this.id,
    required this.doctorId,
    required this.doctorName,
    required this.patientName,
    required this.phone,
    required this.date,
    required this.time,
    required this.userEmail,
  });
  Map<String, Object?> toMap() => {
    'id': id,
    'doctorId': doctorId,
    'doctorName': doctorName,
    'patientName': patientName,
    'phone': phone,
    'date': date,
    'time': time,
    'userEmail': userEmail,
  };
  factory Appointment.fromMap(Map<String, Object?> m) => Appointment(
    id: m['id'] as int?,
    doctorId: m['doctorId'] as int,
    doctorName: m['doctorName'] as String,
    patientName: m['patientName'] as String,
    phone: m['phone'] as String,
    date: m['date'] as String,
    time: m['time'] as String,
    userEmail: m['userEmail'] as String,
  );
}

import '../variant.dart';

bool _empty(String? v) => v == null || v.trim().isEmpty;
String? validatePatientName(String? v) =>
    _empty(v) ? 'Enter the patient name' : null;
String? validateDate(String? v) => _empty(v) ? 'Choose a date' : null;
String? validateTime(String? v) => _empty(v) ? 'Choose a time' : null;
String? validatePhone(String? v) {
  if (v == null || v.trim().isEmpty) return 'Enter a phone number';
  if (!v.startsWith(phonePrefix) || !RegExp(r'^[0-9]{11}$').hasMatch(v))
    return 'Enter 11 digits starting with $phonePrefix';
  return null;
}

import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';

import 'package:intl/intl.dart';

import '../models/appointment.dart';
import '../utils/validators.dart';
import '../theme.dart';
import 'appointments_screen.dart';

class BookingScreen extends StatefulWidget {
  final int doctorId;
  final String doctorName, city;
  const BookingScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
    required this.city,
  });
  @override
  State<BookingScreen> createState() => _BookingState();
}

class _BookingState extends State<BookingScreen> {
  final form = GlobalKey<FormState>();
  final date = TextEditingController(), time = TextEditingController();
  String name = '', phone = '';
  bool saving = false;
  @override
  void dispose() {
    date.dispose();
    time.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(now.year + 10),
    );
    if (mounted && d != null)
      date.text = DateFormat('yyyy-MM-dd', 'en').format(d);
  }

  Future<void> pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (mounted && t != null)
      time.text =
          '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  }

  Future<void> save() async {
    if (saving || !form.currentState!.validate()) return;
    final services = ServiceScope.of(context);
    setState(() => saving = true);
    try {
      await services.store.insert(
        Appointment(
          doctorId: widget.doctorId,
          doctorName: widget.doctorName,
          patientName: name.trim(),
          phone: phone,
          date: date.text,
          time: time.text,
          userEmail: services.auth.currentEmail!,
        ),
      );
    } catch (_) {
      if (mounted) {
        setState(() => saving = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Could not save booking')));
      }
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Booking saved')));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Booking')),
    body: Form(
      key: form,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              key: K.bookingDoctorCard,
              color: const Color(0xffe0f2f1),
              child: ListTile(
                title: Text(widget.doctorName, style: titleStyle),
                subtitle: Text(widget.city, style: detailStyle),
              ),
            ),
            TextFormField(
              key: K.patientName,
              decoration: const InputDecoration(labelText: 'Patient name'),
              onChanged: (v) => name = v,
              validator: validatePatientName,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: K.phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone'),
              onChanged: (v) => phone = v,
              validator: validatePhone,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: K.date,
              readOnly: true,
              controller: date,
              onTap: pickDate,
              decoration: const InputDecoration(
                labelText: 'Date',
                suffixIcon: Icon(Icons.calendar_today),
              ),
              validator: validateDate,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: K.time,
              readOnly: true,
              controller: time,
              onTap: pickTime,
              decoration: const InputDecoration(
                labelText: 'Time',
                suffixIcon: Icon(Icons.schedule),
              ),
              validator: validateTime,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              key: K.confirm,
              onPressed: saving ? null : save,
              child: const Text('Confirm booking'),
            ),
          ],
        ),
      ),
    ),
  );
}

import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';
import '../theme.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});
  @override
  State<AppointmentsScreen> createState() => _AppointmentsState();
}

class _AppointmentsState extends State<AppointmentsScreen> {
  late Future<List<Appointment>> bookings;
  @override
  void initState() {
    super.initState();
    bookings = ServiceScope.of(context).store.getAll();
  }

  Future<void> remove(int id) async {
    final store = ServiceScope.of(context).store;
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete booking?'),
        actions: [
          TextButton(
            key: K.cancelDelete,
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            key: K.confirmDelete,
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (yes != true) return;
    await store.delete(id);
    if (mounted) setState(() => bookings = store.getAll());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('My appointments')),
    body: FutureBuilder<List<Appointment>>(
      future: bookings,
      builder: (context, s) {
        if (s.hasError)
          return const Center(child: Text('Could not read bookings'));
        if (!s.hasData) return const Center(child: CircularProgressIndicator());
        final rows = s.data!;
        if (rows.isEmpty)
          return const Center(
            child: Text('No bookings yet.', key: K.emptyAppointments),
          );
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: rows.length,
          itemBuilder: (context, i) {
            final a = rows[i];
            return Card(
              key: K.appointmentCard(a.id!),
              child: ListTile(
                title: Text(a.patientName, style: titleStyle),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.doctorName, style: detailStyle),
                    Text('${a.date}  ${a.time}', style: detailStyle),
                  ],
                ),
                trailing: IconButton(
                  key: K.appointmentDelete(a.id!),
                  onPressed: () => remove(a.id!),
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ),
            );
          },
        );
      },
    ),
  );
}

import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/doctor.dart';
import '../theme.dart';
import 'appointments_screen.dart';
import 'booking_screen.dart';
import 'login_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});
  @override
  State<DoctorsScreen> createState() => _DoctorsState();
}

class _DoctorsState extends State<DoctorsScreen> {
  late Future<List<Doctor>> doctors;
  @override
  void initState() {
    super.initState();
    doctors = ServiceScope.of(context).api.fetchDoctors();
  }

  @override
  Widget build(BuildContext context) {
    final services = ServiceScope.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctors'),
        actions: [
          IconButton(
            key: K.openAppointments,
            tooltip: 'My appointments',
            icon: const Icon(Icons.calendar_month),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
            ),
          ),
          IconButton(
            key: K.logout,
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await services.auth.signOut();
              if (context.mounted)
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
                );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${services.auth.currentEmail}',
              key: K.greeting,
              style: titleStyle,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<Doctor>>(
                future: doctors,
                builder: (context, s) {
                  if (s.connectionState != ConnectionState.done)
                    return const Center(
                      child: CircularProgressIndicator(key: K.doctorsLoading),
                    );
                  if (s.hasError)
                    return Column(
                      children: [
                        const Text(
                          'Could not load doctors',
                          key: K.doctorsError,
                          style: TextStyle(color: Colors.red),
                        ),
                        ElevatedButton(
                          onPressed: () => setState(
                            () => doctors = services.api.fetchDoctors(),
                          ),
                          child: const Text('Retry'),
                        ),
                      ],
                    );
                  return ListView.builder(
                    itemCount: s.data!.length,
                    itemBuilder: (context, i) {
                      final d = s.data![i];
                      return Card(
                        key: K.doctorCard(d.id),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: teal,
                            foregroundColor: Colors.white,
                            child: Text(d.name.isEmpty ? '?' : d.name[0]),
                          ),
                          title: Text(d.name, style: titleStyle),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(d.city, style: detailStyle),
                              Text(d.phone, style: detailStyle),
                            ],
                          ),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BookingScreen(
                                doctorId: d.id,
                                doctorName: d.name,
                                city: d.city,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

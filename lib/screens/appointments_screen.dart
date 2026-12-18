import 'package:flutter/material.dart';

import '../models/appointment.dart';
import '../contract/service_scope.dart';
import '../contract/keys.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});
  @override
  State<AppointmentsScreen> createState() {
    return _AppointmentsScreen();
  }
}

class _AppointmentsScreen extends State<AppointmentsScreen> {
  late Future<List<Appointment>> _appointments;

  @override
  void initState() {
    super.initState();
    _appointments = ServiceScope.of(context).store.getAll();
  }

  Future<void> _confirmDelete(int id) async {
    final store = ServiceScope.of(context).store;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete booking?'),
        actions: [
          TextButton(
            key: K.cancelDelete,
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            key: K.confirmDelete,
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await store.delete(id);
    if (!mounted) return;
    setState(() {
      _appointments = store.getAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My appointments')),
      body: FutureBuilder<List<Appointment>>(
        future: _appointments,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('${snapshot.error}'));
          }
          final appointments = snapshot.data!;
          if (appointments.isEmpty) {
            return const Center(
              child: Text('No bookings yet.', key: K.emptyAppointments),
            );
          }
          return Column(
            children: [
              const SizedBox(height: 10),
              Text('Total: ${appointments.length}'),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: appointments.length,
                  itemBuilder: (context, index) {
                    final a = appointments[index];
                    return Card(
                      key: K.appointmentCard(a.id!),
                      child: ListTile(
                        title: Text(a.patientName),
                        subtitle: Text(
                          '${a.doctorName}\n${a.date} . ${a.time}',
                        ),
                        trailing: IconButton(
                          key: K.appointmentDelete(a.id!),
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _confirmDelete(a.id!),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

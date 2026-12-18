import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/doctor.dart';
import 'login_screen.dart';
import 'booking_screen.dart';
import 'appointments_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() {
    return _DoctorsScreen();
  }
}

class _DoctorsScreen extends State<DoctorsScreen> {
  late  Future<List<Doctor>> _doctors;


  @override
  void initState() {
    super.initState();
    _doctors = ServiceScope.of(context).api.fetchDoctors();
  }
  void _retry() {
    setState(() {
      _doctors = ServiceScope.of(context).api.fetchDoctors();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        toolbarHeight: 60,
        title: const Text('Doctors'),
        actions: [
          IconButton(
            key: K.openAppointments,
            icon: const Icon(Icons.calendar_month),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const AppointmentsScreen()),
              );
            },
          ),
          IconButton(
            key: K.logout,
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ServiceScope.of(context).auth.signOut();
              if (!context.mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Align (
            alignment: Alignment.centerLeft,
            child: Text(
            'Hello, ${ServiceScope.of(context).auth.currentEmail} !',
            key: K.greeting,
            textAlign: TextAlign.left,
            style: const TextStyle(fontSize: 20, color: Colors.grey ,fontWeight: FontWeight.bold ),

          ),
          ),
          SizedBox(height: 20,),
          Expanded(
            child: FutureBuilder<List<Doctor>>(
              future: _doctors,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CircularProgressIndicator(key: K.doctorsLoading),
                  );
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                        padding: const EdgeInsets.all(16),
                        child : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children :[
                            Text('${snapshot.error}', key: K.doctorsError),
                            ElevatedButton(onPressed: _retry, child: Text('Retry'))
                          ]
                        ),
                    )
                  );
                }

                final doctors = snapshot.data!;
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: doctors.length,
                  itemBuilder: (context, index) {
                    final doctor = doctors[index];
                    return Card(
                      key: K.doctorCard(doctor.id),
                      color: Colors.white,
                      child: ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.person)),
                        title: Text(doctor.name , style: TextStyle(fontWeight: FontWeight.bold )),
                        subtitle: Text('${doctor.city}\n${doctor.phone}'),
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context)=> BookingScreen(
                                    doctorId: doctor.id,
                                    doctorName: doctor.name,
                                    city: doctor.city,
                                  ),
                              ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



import 'package:flutter/material.dart';
import '../contract/keys.dart';
import '../utils/validators.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';
import 'appointments_screen.dart';


class BookingScreen extends StatefulWidget{

  const BookingScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
    required this.city,

  });
  final int doctorId;
  final String doctorName;
  final String city;

  @override
  State<BookingScreen> createState() {
    return _BookingScreen();

  }
}

class  _BookingScreen extends State<BookingScreen>{
  final _formKey = GlobalKey<FormState>();
  final _PatientNameController = TextEditingController();
  final _PhoneController = TextEditingController();
  final _DateController = TextEditingController();
  final _TimeController = TextEditingController();
  String _message = '';
  String _error = '';

  @override
  void dispose() {
    _PatientNameController.dispose();
    _PhoneController.dispose();
    _DateController.dispose();
    _TimeController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    // yyyy-MM-dd
    _DateController.text = picked.toIso8601String().substring(0, 10);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked == null || !mounted) return;
    // HH:mm
    final hour = picked.hour.toString().padLeft(2, '0');
    final minute = picked.minute.toString().padLeft(2, '0');
    _TimeController.text = '$hour:$minute';
  }

  Widget _requiredLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text.rich(
          TextSpan(
            text: text,
            children: const [
              TextSpan(text: ' *', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ),
    );
  }
  Future<void> _saveBooking() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }
    final services = ServiceScope.of(context);


    final appointment = Appointment(
      doctorId: widget.doctorId,
      doctorName: widget.doctorName,
      patientName: _PatientNameController.text.trim(),
      phone: _PhoneController.text.trim(),
      date: _DateController.text,
      time: _TimeController.text,
      userEmail: services.auth.currentEmail ?? '',
    );


    await services.store.insert(appointment);


    final all = await services.store.getAll();
    debugPrint('Saved bookings: ${all.length}');

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking saved')),
    );

    // reached only when validation passed and the booking was saved
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AppointmentsScreen()),
    );
  }


@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        toolbarHeight: 60,
        title: const Text('Booking'),
      ),
      resizeToAvoidBottomInset: false,
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                key: K.bookingDoctorCard,
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
                child: ListTile(
                  title: Text(widget.doctorName , style: TextStyle(fontWeight: FontWeight.bold )),
                  subtitle: Text(widget.city),
                 ),
              ),
              SizedBox(height: 30,),
              Expanded(
                child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key:_formKey ,
                  child: Column(
                    children: [
                      _requiredLabel('Patient Name'),
                      TextFormField(
                        key: K.patientName,
                        controller: _PatientNameController,
                        validator: validatePatientName,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _requiredLabel('Phone Number'),
                      TextFormField(
                        key: K.phone,
                        controller: _PhoneController,
                        validator: validatePhone,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _requiredLabel('Date'),
                      TextFormField(
                        key: K.date,
                        controller: _DateController,
                        validator: validateDate,
                        readOnly: true,
                        onTap: _pickDate,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.calendar_today),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _requiredLabel('Time'),
                      TextFormField(
                        key: K.time,
                        controller: _TimeController,
                        validator: validateTime,
                        readOnly: true,
                        onTap: _pickTime,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.access_time),
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        key: K.confirm,
                        onPressed: _saveBooking,
                        child: const Text('Confirm booking'),
                      ),
                    ],
                  ),
              ),
              ),
              ),
            ],

        ),
      ),
    );
  }
}

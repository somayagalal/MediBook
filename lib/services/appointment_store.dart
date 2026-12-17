import '../contract/services.dart';
import '../models/appointment.dart';

class Store implements AppointmentStore {
  @override
  Future<int> insert(Appointment appointment) async => 1;

  @override
  Future<List<Appointment>> getAll() async => [];

  @override
  Future<void> delete(int id) async {}

  @override
  Future<void> close() async {}
}
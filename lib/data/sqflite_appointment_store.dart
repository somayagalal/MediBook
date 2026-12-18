import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../contract/services.dart';
import '../models/appointment.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
      : _factory = factory,
        _path = path;

  final DatabaseFactory? _factory;
  final String? _path;
  Future<Database>? _db;


  static const _newestFirst = false;


  Future<Database> get _database => _db ??= _open();

  Future<Database> _open() async {
    final factory = _factory ?? databaseFactory;
    final path =
        _path ?? p.join(await factory.getDatabasesPath(), 'medibook.db');

    return factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        // Runs only when the database file does not exist yet.
        onCreate: (db, version) => db.execute('''
          CREATE TABLE appointments (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            doctorId INTEGER,
            doctorName TEXT,
            patientName TEXT,
            phone TEXT,
            date TEXT,
            time TEXT,
            userEmail TEXT
          )
        '''),
      ),
    );
  }

  @override
  Future<int> insert(Appointment appointment) async {
    final db = await _database;
    return db.insert('appointments', appointment.toMap());
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _database;
    const order = _newestFirst ? 'DESC' : 'ASC';
    final rows = await db.query(
      'appointments',
      orderBy: 'date $order, time $order',
    );
    return rows.map(Appointment.fromMap).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete('appointments', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() async {
    final db = _db;
    if (db == null) return;
    _db = null;
    await (await db).close();
  }
}

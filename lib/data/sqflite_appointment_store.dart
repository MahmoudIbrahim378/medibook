import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

import '../contract/services.dart';
import '../models/appointment.dart';
import '../variant.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  final DatabaseFactory _factory;
  final String? _path;
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
    : _factory = factory ?? databaseFactory,
      _path = path;
  Future<Database>? _opening;
  Future<Database> get _db => _opening ??= _open();
  Future<Database> _open() async {
    final file =
        _path ?? p.join(await _factory.getDatabasesPath(), 'medibook.db');
    return _factory.openDatabase(
      file,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) => db.execute(
          '''CREATE TABLE appointments(
id INTEGER PRIMARY KEY AUTOINCREMENT,doctorId INTEGER,doctorName TEXT,patientName TEXT,phone TEXT,date TEXT,time TEXT,userEmail TEXT)''',
        ),
      ),
    );
  }

  @override
  Future<int> insert(Appointment appointment) async =>
      (await _db).insert('appointments', appointment.toMap()..remove('id'));
  @override
  Future<List<Appointment>> getAll() async {
    final order = sortNewestFirst ? 'DESC' : 'ASC';
    final rows = await (await _db).query(
      'appointments',
      orderBy: 'date $order, time $order',
    );
    return rows.map(Appointment.fromMap).toList();
  }

  @override
  Future<void> delete(int id) async {
    await (await _db).delete('appointments', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() async {
    final db = await _opening;
    _opening = null;
    await db?.close();
  }
}

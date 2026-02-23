import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/contact_model.dart';

abstract class ContactLocalDataSource {
  Stream<List<ContactModel>> watchContacts();

  Future<void> insertContact(ContactModel contact);

  Future<void> updateContact(ContactModel contact);

  Future<void> deleteContact(String id);

  Future<void> cacheContacts(List<ContactModel> contacts);

  Future<List<ContactModel>> getUnsyncedContacts();

  Future<void> markAsSynced(String id);
}

class ContactLocalDataSourceImpl implements ContactLocalDataSource {
  Database? _database;
  final _controller = StreamController<List<ContactModel>>.broadcast();

  Future<Database> get database async {
    _database ??= await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'contacts.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
        CREATE TABLE contacts(
          id TEXT PRIMARY KEY,
          name TEXT,
          phone TEXT,
          email TEXT,
          isFavorite INTEGER,
          isSynced INTEGER
        )
        ''');
      },
    );
  }

  @override
  Stream<List<ContactModel>> watchContacts() {
    _emit();
    return _controller.stream;
  }

  Future<void> _emit() async {
    final db = await database;
    final data = await db.query('contacts');

    _controller.add(
      data
          .map(
            (e) => ContactModel.fromJson({
              ...e,
              'isFavorite': e['isFavorite'] == 1,
              'isSynced': e['isSynced'] == 1,
            }),
          )
          .toList(),
    );
  }

  @override
  Future<void> insertContact(ContactModel contact) async {
    final db = await database;
    await db.insert('contacts', {
      ...contact.toJson(),
      'isFavorite': contact.isFavorite ? 1 : 0,
      'isSynced': contact.isSynced ? 1 : 0,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    await _emit();
  }

  @override
  Future<void> updateContact(ContactModel contact) async {
    final db = await database;
    await db.update(
      'contacts',
      {
        ...contact.toJson(),
        'isFavorite': contact.isFavorite ? 1 : 0,
        'isSynced': contact.isSynced ? 1 : 0,
      },
      where: 'id = ?',
      whereArgs: [contact.id],
    );
    await _emit();
  }

  @override
  Future<void> deleteContact(String id) async {
    final db = await database;
    await db.delete('contacts', where: 'id = ?', whereArgs: [id]);
    await _emit();
  }

  @override
  Future<void> cacheContacts(List<ContactModel> contacts) async {
    final db = await database;
    final batch = db.batch();

    for (final c in contacts) {
      batch.insert('contacts', {
        ...c.toJson(),
        'isFavorite': c.isFavorite ? 1 : 0,
        'isSynced': 1,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
    await _emit();
  }

  @override
  Future<List<ContactModel>> getUnsyncedContacts() async {
    final db = await database;
    final data = await db.query(
      'contacts',
      where: 'isSynced = ?',
      whereArgs: [0],
    );
    return data
        .map(
          (e) => ContactModel.fromJson({
            ...e,
            'isFavorite': e['isFavorite'] == 1,
            'isSynced': false,
          }),
        )
        .toList();
  }

  @override
  Future<void> markAsSynced(String id) async {
    final db = await database;
    await db.update(
      'contacts',
      {'isSynced': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

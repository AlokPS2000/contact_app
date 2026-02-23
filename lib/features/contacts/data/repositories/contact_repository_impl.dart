import '../../domain/entities/contact.dart';
import '../../domain/repositories/contact_repository.dart';
import '../datasources/contact_local_datasource.dart';
import '../datasources/contact_remote_datasource.dart';
import '../models/contact_model.dart';
import '../../../../core/network/network_info.dart';

class ContactRepositoryImpl implements ContactRepository {
  final ContactRemoteDataSource remote;
  final ContactLocalDataSource local;
  final NetworkInfo networkInfo;

  ContactRepositoryImpl({
    required this.remote,
    required this.local,
    required this.networkInfo,
  });

  @override
  Stream<List<Contact>> watchContacts() async* {
    yield* local.watchContacts();
    if (await networkInfo.isConnected) {
      remote.watchContacts().listen(local.cacheContacts);
    }
  }

  @override
  Future<void> addContact(Contact contact) async {
    final model = ContactModel(
      id: contact.id,
      name: contact.name,
      phone: contact.phone,
      email: contact.email,
      isFavorite: contact.isFavorite,
      isSynced: false,
    );

    await local.insertContact(model);

    if (await networkInfo.isConnected) {
      await remote.addContact(model);
      await local.markAsSynced(contact.id);
    }
  }

  @override
  Future<void> updateContact(Contact contact) async {
    final model = ContactModel(
      id: contact.id,
      name: contact.name,
      phone: contact.phone,
      email: contact.email,
      isFavorite: contact.isFavorite,
      isSynced: false,
    );

    await local.updateContact(model);

    if (await networkInfo.isConnected) {
      await remote.updateContact(model);
      await local.markAsSynced(contact.id);
    }
  }

  @override
  Future<void> deleteContact(String id) async {
    await local.deleteContact(id);
    if (await networkInfo.isConnected) {
      await remote.deleteContact(id);
    }
  }

  @override
  Future<void> syncOfflineContacts() async {
    if (!await networkInfo.isConnected) return;

    final unsynced = await local.getUnsyncedContacts();
    for (final c in unsynced) {
      await remote.addContact(c);
      await local.markAsSynced(c.id);
    }
  }
}
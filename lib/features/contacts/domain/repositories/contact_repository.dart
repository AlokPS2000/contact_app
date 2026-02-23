import '../entities/contact.dart';

abstract class ContactRepository {
  Stream<List<Contact>> watchContacts();
  Future<void> addContact(Contact contact);
  Future<void> updateContact(Contact contact);
  Future<void> deleteContact(String id);
  Future<void> syncOfflineContacts();
}
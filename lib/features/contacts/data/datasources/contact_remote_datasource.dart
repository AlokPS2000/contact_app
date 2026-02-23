import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/contact_model.dart';

abstract class ContactRemoteDataSource {
  Stream<List<ContactModel>> watchContacts();

  Future<void> addContact(ContactModel contact);

  Future<void> updateContact(ContactModel contact);

  Future<void> deleteContact(String id);
}

class ContactRemoteDataSourceImpl implements ContactRemoteDataSource {
  final FirebaseFirestore firestore;

  ContactRemoteDataSourceImpl(this.firestore);

  @override
  Stream<List<ContactModel>> watchContacts() {
    return firestore
        .collection('contacts')
        .snapshots()
        .map(
          (s) => s.docs.map((d) => ContactModel.fromJson(d.data())).toList(),
        );
  }

  @override
  Future<void> addContact(ContactModel contact) async {
    await firestore
        .collection('contacts')
        .doc(contact.id)
        .set(contact.toJson());
  }

  @override
  Future<void> updateContact(ContactModel contact) async {
    await firestore
        .collection('contacts')
        .doc(contact.id)
        .update(contact.toJson());
  }

  @override
  Future<void> deleteContact(String id) async {
    await firestore.collection('contacts').doc(id).delete();
  }
}

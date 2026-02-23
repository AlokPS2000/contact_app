import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/contact.dart';
import '../../domain/repositories/contact_repository.dart';

class ContactProvider extends ChangeNotifier {
  final ContactRepository repository;
  StreamSubscription? _sub;

  List<Contact> _contacts = [];

  List<Contact> get contacts => _contacts;

  List<Contact> get favorites => _contacts.where((c) => c.isFavorite).toList();

  ContactProvider(this.repository) {
    _sub = repository.watchContacts().listen((data) {
      _contacts = data;
      notifyListeners();
    });

    Connectivity().onConnectivityChanged.listen((_) {
      repository.syncOfflineContacts();
    });
  }

  Future<void> add(Contact c) => repository.addContact(c);

  Future<void> update(Contact c) => repository.updateContact(c);

  Future<void> delete(String id) => repository.deleteContact(id);

  Future<void> toggleFavorite(Contact c) =>
      update(c.copyWith(isFavorite: !c.isFavorite));

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

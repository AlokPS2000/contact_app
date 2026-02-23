import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';

import 'core/network/network_info.dart';
import 'features/contacts/data/datasources/contact_local_datasource.dart';
import 'features/contacts/data/datasources/contact_remote_datasource.dart';
import 'features/contacts/data/repositories/contact_repository_impl.dart';
import 'features/contacts/domain/repositories/contact_repository.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  sl.registerLazySingleton<ContactRemoteDataSource>(
    () => ContactRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<ContactLocalDataSource>(
    () => ContactLocalDataSourceImpl(),
  );

  sl.registerLazySingleton<ContactRepository>(
    () => ContactRepositoryImpl(remote: sl(), local: sl(), networkInfo: sl()),
  );
}

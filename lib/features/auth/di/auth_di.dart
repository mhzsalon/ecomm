import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomm/core/storage/hive_local_storage.dart';
import 'package:ecomm/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:ecomm/features/auth/data/source/local_source.dart/auth_local_data_source.dart';
import 'package:ecomm/features/auth/data/source/remote_source/auth_remote_data_source.dart';
import 'package:ecomm/features/auth/domain/repositories/auth_repository.dart';
import 'package:ecomm/features/auth/domain/usecases/get_cached_user_id_usecase.dart';
import 'package:ecomm/features/auth/domain/usecases/login_usecase.dart';
import 'package:ecomm/features/auth/domain/usecases/logout_usecase.dart';
import 'package:ecomm/features/auth/domain/usecases/register_usecase.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

// ─── Boxes ───────────────────────────────────────────────
final userBoxProvider = Provider<Box>((ref) {
  throw UnimplementedError('User box not initialized');
});

// ─── Storage ─────────────────────────────────────────────
final userStorageProvider = Provider<HiveLocalStorage>(
  (ref) => HiveLocalStorage(ref.watch(userBoxProvider)),
);

// ─── Data Sources ─────────────────────────────────────────
final providerOfAuthLocalDataSource = Provider<AuthLocalDataSource>(
  (ref) => AuthLocalDataSourceImpl(ref.read(userStorageProvider)),
);

final providerOfAuthRemoteDataSource = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSourceImpl(
    firebaseAuth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  ),
);

// ─── Repository ───────────────────────────────────────────
final providerOfAuthRepository = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    localDataSource: ref.read(providerOfAuthLocalDataSource),
    remoteDataSource: ref.read(providerOfAuthRemoteDataSource),
  ),
);

// ─── Usecases ─────────────────────────────────────────────
final providerOfLoginUsecase = Provider<LoginUsecase>(
  (ref) => LoginUsecase(ref.read(providerOfAuthRepository)),
);

final providerOfRegisterUsecase = Provider<RegisterUsecase>(
  (ref) => RegisterUsecase(ref.read(providerOfAuthRepository)),
);

final providerOfGetCachedUserIdUsecase = Provider<GetCachedUserIdUsecase>(
  (ref) => GetCachedUserIdUsecase(ref.watch(providerOfAuthRepository)),
);

final providerOfLogoutUsecase = Provider<LogoutUsecase>(
  (ref) => LogoutUsecase(ref.read(providerOfAuthRepository)),
);

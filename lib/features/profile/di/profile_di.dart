import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecomm/features/profile/data/remote_source/profile_remote_data_source.dart';
import 'package:ecomm/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:ecomm/features/profile/domain/repositories/profile_repository.dart';
import 'package:ecomm/features/profile/domain/usecase/fetch_user_profile_usecase.dart';
import 'package:ecomm/features/profile/domain/usecase/update_profile_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ─── Data Sources ─────────────────────────────────────────
final providerOfProfileRemoteDataSource = Provider<ProfileRemoteDataSource>(
  (ref) => ProfileRemoteDataSourceImpl(FirebaseFirestore.instance),
);

// ─── Repository ───────────────────────────────────────────
final providerOfProfileRepository = Provider<ProfileRepository>(
  (ref) => ProfileRepositoryImpl(ref.watch(providerOfProfileRemoteDataSource)),
);

// ─── Usecases ─────────────────────────────────────────────
final providerOfFetchProfileUsecase = Provider<FetchUserProfileUsecase>(
  (ref) => FetchUserProfileUsecase(ref.watch(providerOfProfileRepository)),
);

final providerOfUpdateProfileUsecase = Provider<UpdateProfileUsecase>(
  (ref) => UpdateProfileUsecase(ref.watch(providerOfProfileRepository)),
);

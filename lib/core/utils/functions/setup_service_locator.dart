import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../../features/home/data/repos/home_repos_impl.dart';
import '../../../features/home/data/sources_data/home_data_local_source.dart';
import '../../../features/home/data/sources_data/home_data_source_remote.dart';
import '../api.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));
  getIt.registerSingleton<HomeReposImpl>(
    HomeReposImpl(
      homeDataSourceLocal: HomeDataLocalSourceImpl(),
      homeDataSourceRemote: HomeDataSourceRemoteImpl(
        apiService: getIt.get<ApiService>(),
      ),
    ),
  );
}

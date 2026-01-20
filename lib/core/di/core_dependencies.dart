import 'package:body_comp_app/core/database/database_helper.dart';
import 'package:body_comp_app/core/database/database_service.dart';
import 'package:body_comp_app/core/database/sqflite_database_service.dart';
import 'package:body_comp_app/core/di/dependecy_module.dart';
import 'package:get_it/get_it.dart';

class CoreDependencies implements DependencyModule {
  @override
  Future<void> registerDependencies(GetIt sl) async {
    // Database Service - Singleton para manter uma única instância do banco
    sl.registerLazySingleton<DatabaseService>(() => SqfliteDatabaseService());

    // Database Helper - Factory para criar novas instâncias quando necessário
    sl.registerFactory<DatabaseHelper>(() => DatabaseHelper(sl<DatabaseService>()));
  }
}

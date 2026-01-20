import 'package:body_comp_app/core/database/database_config.dart';
import 'package:body_comp_app/core/database/database_service.dart';

/// Helper com métodos utilitários para operações comuns no banco
class DatabaseHelper {
  final DatabaseService _databaseService;

  DatabaseHelper(this._databaseService);

  /// Verifica se existe algum registro na tabela com a condição especificada
  Future<bool> exists(String table, {String? where, List<Object?>? whereArgs}) async {
    final result = await _databaseService.query(
      table,
      columns: ['COUNT(*) as count'],
      where: where,
      whereArgs: whereArgs,
    );
    final count = result.first['count'] as int;
    return count > 0;
  }

  /// Obtém o último ID inserido em uma tabela
  Future<int?> getLastInsertId(String table, String idColumn) async {
    final result = await _databaseService.query(table, columns: [idColumn], orderBy: '$idColumn DESC', limit: 1);
    if (result.isEmpty) return null;
    return result.first[idColumn] as int?;
  }

  /// Conta o número de registros em uma tabela
  Future<int> count(String table, {String? where, List<Object?>? whereArgs}) async {
    final result = await _databaseService.query(
      table,
      columns: ['COUNT(*) as count'],
      where: where,
      whereArgs: whereArgs,
    );
    return result.first['count'] as int;
  }

  /// Deleta todos os registros de uma tabela
  Future<int> truncate(String table) async {
    return await _databaseService.delete(table);
  }

  /// Obtém o primeiro registro que corresponde à condição
  Future<Map<String, dynamic>?> getFirst(
    String table, {
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
  }) async {
    final result = await _databaseService.query(
      table,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: 1,
    );
    return result.isEmpty ? null : result.first;
  }

  /// Obtém todos os pacientes
  Future<List<Map<String, dynamic>>> getAllPatients() async {
    return await _databaseService.query(
      DatabaseConfig.tablePatients,
      orderBy: '${DatabaseConfig.columnPatientName} ASC',
    );
  }

  /// Obtém um paciente por ID
  Future<Map<String, dynamic>?> getPatientById(int id) async {
    return await getFirst(
      DatabaseConfig.tablePatients,
      where: '${DatabaseConfig.columnPatientId} = ?',
      whereArgs: [id],
    );
  }

  /// Insere um novo paciente no banco de dados
  /// Retorna o ID do paciente inserido
  Future<int> insertPatient(Map<String, dynamic> patientData) async {
    final now = DateTime.now().toIso8601String();
    patientData[DatabaseConfig.columnPatientCreatedAt] = now;
    patientData[DatabaseConfig.columnPatientUpdatedAt] = now;

    return await _databaseService.insert(DatabaseConfig.tablePatients, patientData);
  }

  /// Obtém todas as medidas corporais de um paciente
  Future<List<Map<String, dynamic>>> getBodyMeasurementsByPatientId(
    int patientId, {
    String? orderBy,
    int? limit,
  }) async {
    return await _databaseService.query(
      DatabaseConfig.tableBodyMeasurements,
      where: '${DatabaseConfig.columnBodyMeasurementPatientId} = ?',
      whereArgs: [patientId],
      orderBy: orderBy ?? '${DatabaseConfig.columnBodyMeasurementDate} DESC',
      limit: limit,
    );
  }

  /// Obtém todas as pregas cutâneas de um paciente
  Future<List<Map<String, dynamic>>> getSkinFoldsByPatientId(int patientId, {String? orderBy, int? limit}) async {
    return await _databaseService.query(
      DatabaseConfig.tableSkinFolds,
      where: '${DatabaseConfig.columnSkinFoldPatientId} = ?',
      whereArgs: [patientId],
      orderBy: orderBy ?? '${DatabaseConfig.columnSkinFoldDate} DESC',
      limit: limit,
    );
  }

  /// Obtém a última medida corporal de um paciente
  Future<Map<String, dynamic>?> getLatestBodyMeasurement(int patientId) async {
    return await getFirst(
      DatabaseConfig.tableBodyMeasurements,
      where: '${DatabaseConfig.columnBodyMeasurementPatientId} = ?',
      whereArgs: [patientId],
      orderBy: '${DatabaseConfig.columnBodyMeasurementDate} DESC',
    );
  }

  /// Obtém a última prega cutânea de um paciente
  Future<Map<String, dynamic>?> getLatestSkinFold(int patientId) async {
    return await getFirst(
      DatabaseConfig.tableSkinFolds,
      where: '${DatabaseConfig.columnSkinFoldPatientId} = ?',
      whereArgs: [patientId],
      orderBy: '${DatabaseConfig.columnSkinFoldDate} DESC',
    );
  }

  /// Insere uma nova medida corporal
  /// Retorna o ID da medida inserida
  Future<int> insertBodyMeasurement(Map<String, dynamic> measurementData) async {
    // Adiciona timestamp automaticamente
    measurementData[DatabaseConfig.columnBodyMeasurementCreatedAt] = DateTime.now().toIso8601String();

    return await _databaseService.insert(DatabaseConfig.tableBodyMeasurements, measurementData);
  }

  /// Insere uma nova prega cutânea
  /// Retorna o ID da prega inserida
  Future<int> insertSkinFold(Map<String, dynamic> skinFoldData) async {
    // Adiciona timestamp automaticamente
    skinFoldData[DatabaseConfig.columnSkinFoldCreatedAt] = DateTime.now().toIso8601String();

    return await _databaseService.insert(DatabaseConfig.tableSkinFolds, skinFoldData);
  }

  /// Deleta um paciente e todos os seus dados relacionados
  Future<int> deletePatient(int patientId) async {
    return await _databaseService.delete(
      DatabaseConfig.tablePatients,
      where: '${DatabaseConfig.columnPatientId} = ?',
      whereArgs: [patientId],
    );
  }

  /// Atualiza os dados de um paciente
  Future<int> updatePatient(int patientId, Map<String, dynamic> data) async {
    data[DatabaseConfig.columnPatientUpdatedAt] = DateTime.now().toIso8601String();
    return await _databaseService.update(
      DatabaseConfig.tablePatients,
      data,
      where: '${DatabaseConfig.columnPatientId} = ?',
      whereArgs: [patientId],
    );
  }

  /// Executa uma transação
  Future<T> transaction<T>(Future<T> Function() action) async {
    final db = await _databaseService.database;
    return await db.transaction((txn) async {
      return await action();
    });
  }
}

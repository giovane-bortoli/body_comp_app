import 'package:sqflite/sqflite.dart';

/// Interface para o serviço de banco de dados
abstract class DatabaseService {
  /// Obtém a instância do banco de dados
  Future<Database> get database;

  /// Fecha a conexão com o banco de dados
  Future<void> close();

  /// Executa uma query SQL
  Future<List<Map<String, dynamic>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  });

  /// Insere um registro
  Future<int> insert(
    String table,
    Map<String, dynamic> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  });

  /// Atualiza registros
  Future<int> update(
    String table,
    Map<String, dynamic> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
  });

  /// Deleta registros
  Future<int> delete(String table, {String? where, List<Object?>? whereArgs});

  /// Executa SQL bruto
  Future<void> execute(String sql, [List<Object?>? arguments]);

  /// Executa SQL bruto e retorna resultados
  Future<List<Map<String, dynamic>>> rawQuery(String sql, [List<Object?>? arguments]);

  /// Insere em lote
  Future<void> batch(Function(Batch batch) operations);
}

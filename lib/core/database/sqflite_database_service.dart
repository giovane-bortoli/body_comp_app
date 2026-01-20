import 'package:body_comp_app/core/database/database_config.dart';
import 'package:body_comp_app/core/database/database_service.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// Implementação do DatabaseService usando sqflite
class SqfliteDatabaseService implements DatabaseService {
  Database? _database;

  @override
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Inicializa o banco de dados
  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, DatabaseConfig.databaseName);

    return await openDatabase(
      path,
      version: DatabaseConfig.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: _onConfigure,
    );
  }

  /// Configura o banco de dados antes de abrir
  Future<void> _onConfigure(Database db) async {
    // Habilita chaves estrangeiras
    await db.execute('PRAGMA foreign_keys = ON');
  }

  /// Cria as tabelas no primeiro uso
  Future<void> _onCreate(Database db, int version) async {
    await _createPatientsTable(db);
    await _createBodyMeasurementsTable(db);
    await _createSkinFoldsTable(db);
  }

  /// Atualiza o banco de dados quando a versão muda
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Implementar lógica de migração aqui quando necessário
    // Por exemplo:
    // if (oldVersion < 2) {
    //   await db.execute('ALTER TABLE users ADD COLUMN new_column TEXT');
    // }
  }

  /// Cria a tabela de pacientes
  Future<void> _createPatientsTable(Database db) async {
    await db.execute('''
      CREATE TABLE ${DatabaseConfig.tablePatients} (
        ${DatabaseConfig.columnPatientId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DatabaseConfig.columnPatientName} TEXT NOT NULL,
        ${DatabaseConfig.columnPatientEmail} TEXT,
        ${DatabaseConfig.columnPatientPhone} TEXT,
        ${DatabaseConfig.columnPatientGender} TEXT,
        ${DatabaseConfig.columnPatientBirthDate} TEXT,
        ${DatabaseConfig.columnPatientHeight} REAL,
        ${DatabaseConfig.columnPatientNotes} TEXT,
        ${DatabaseConfig.columnPatientCreatedAt} TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        ${DatabaseConfig.columnPatientUpdatedAt} TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
      )
    ''');
  }

  /// Cria a tabela de medidas corporais
  Future<void> _createBodyMeasurementsTable(Database db) async {
    await db.execute('''
      CREATE TABLE ${DatabaseConfig.tableBodyMeasurements} (
        ${DatabaseConfig.columnBodyMeasurementId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DatabaseConfig.columnBodyMeasurementPatientId} INTEGER NOT NULL,
        ${DatabaseConfig.columnBodyMeasurementDate} TEXT NOT NULL,
        ${DatabaseConfig.columnBodyMeasurementWeight} REAL,
        ${DatabaseConfig.columnBodyMeasurementChest} REAL,
        ${DatabaseConfig.columnBodyMeasurementWaist} REAL,
        ${DatabaseConfig.columnBodyMeasurementAbdomen} REAL,
        ${DatabaseConfig.columnBodyMeasurementHip} REAL,
        ${DatabaseConfig.columnBodyMeasurementThigh} REAL,
        ${DatabaseConfig.columnBodyMeasurementCalf} REAL,
        ${DatabaseConfig.columnBodyMeasurementArm} REAL,
        ${DatabaseConfig.columnBodyMeasurementForearm} REAL,
        ${DatabaseConfig.columnBodyMeasurementNeck} REAL,
        ${DatabaseConfig.columnBodyMeasurementShoulder} REAL,
        ${DatabaseConfig.columnBodyMeasurementNotes} TEXT,
        ${DatabaseConfig.columnBodyMeasurementCreatedAt} TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (${DatabaseConfig.columnBodyMeasurementPatientId}) 
          REFERENCES ${DatabaseConfig.tablePatients} (${DatabaseConfig.columnPatientId})
          ON DELETE CASCADE
      )
    ''');

    // Cria índice para melhorar performance de queries por paciente
    await db.execute('''
      CREATE INDEX idx_body_measurements_patient_id 
      ON ${DatabaseConfig.tableBodyMeasurements} (${DatabaseConfig.columnBodyMeasurementPatientId})
    ''');
  }

  /// Cria a tabela de pregas cutâneas
  Future<void> _createSkinFoldsTable(Database db) async {
    await db.execute('''
      CREATE TABLE ${DatabaseConfig.tableSkinFolds} (
        ${DatabaseConfig.columnSkinFoldId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DatabaseConfig.columnSkinFoldPatientId} INTEGER NOT NULL,
        ${DatabaseConfig.columnSkinFoldDate} TEXT NOT NULL,
        ${DatabaseConfig.columnSkinFoldTriceps} REAL,
        ${DatabaseConfig.columnSkinFoldBiceps} REAL,
        ${DatabaseConfig.columnSkinFoldSubscapular} REAL,
        ${DatabaseConfig.columnSkinFoldSuprailiac} REAL,
        ${DatabaseConfig.columnSkinFoldAbdominal} REAL,
        ${DatabaseConfig.columnSkinFoldThigh} REAL,
        ${DatabaseConfig.columnSkinFoldChest} REAL,
        ${DatabaseConfig.columnSkinFoldAxillary} REAL,
        ${DatabaseConfig.columnSkinFoldCalf} REAL,
        ${DatabaseConfig.columnSkinFoldBodyFatPercentage} REAL,
        ${DatabaseConfig.columnSkinFoldProtocol} TEXT,
        ${DatabaseConfig.columnSkinFoldNotes} TEXT,
        ${DatabaseConfig.columnSkinFoldCreatedAt} TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (${DatabaseConfig.columnSkinFoldPatientId}) 
          REFERENCES ${DatabaseConfig.tablePatients} (${DatabaseConfig.columnPatientId})
          ON DELETE CASCADE
      )
    ''');

    // Cria índice para melhorar performance de queries por paciente
    await db.execute('''
      CREATE INDEX idx_skin_folds_patient_id 
      ON ${DatabaseConfig.tableSkinFolds} (${DatabaseConfig.columnSkinFoldPatientId})
    ''');
  }

  @override
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }

  @override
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
  }) async {
    final db = await database;
    return await db.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  @override
  Future<int> insert(
    String table,
    Map<String, dynamic> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    final db = await database;
    return await db.insert(table, values, nullColumnHack: nullColumnHack, conflictAlgorithm: conflictAlgorithm);
  }

  @override
  Future<int> update(
    String table,
    Map<String, dynamic> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    final db = await database;
    return await db.update(table, values, where: where, whereArgs: whereArgs, conflictAlgorithm: conflictAlgorithm);
  }

  @override
  Future<int> delete(String table, {String? where, List<Object?>? whereArgs}) async {
    final db = await database;
    return await db.delete(table, where: where, whereArgs: whereArgs);
  }

  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) async {
    final db = await database;
    await db.execute(sql, arguments);
  }

  @override
  Future<List<Map<String, dynamic>>> rawQuery(String sql, [List<Object?>? arguments]) async {
    final db = await database;
    return await db.rawQuery(sql, arguments);
  }

  @override
  Future<void> batch(Function(Batch batch) operations) async {
    final db = await database;
    final batch = db.batch();
    operations(batch);
    await batch.commit(noResult: true);
  }
}

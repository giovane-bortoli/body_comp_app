/// Configurações do banco de dados
class DatabaseConfig {
  /// Nome do banco de dados
  static const String databaseName = 'body_comp.db';

  /// Versão do banco de dados
  static const int databaseVersion = 1;

  /// Tabelas do banco de dados
  static const String tablePatients = 'patients';
  static const String tableBodyMeasurements = 'body_measurements';
  static const String tableSkinFolds = 'skin_folds';

  // Colunas da tabela patients
  static const String columnPatientId = 'id';
  static const String columnPatientName = 'name';
  static const String columnPatientEmail = 'email';
  static const String columnPatientPhone = 'phone';
  static const String columnPatientGender = 'gender';
  static const String columnPatientBirthDate = 'birth_date';
  static const String columnPatientHeight = 'height';
  static const String columnPatientNotes = 'notes';
  static const String columnPatientCreatedAt = 'created_at';
  static const String columnPatientUpdatedAt = 'updated_at';

  // Colunas da tabela body_measurements (medidas corporais)
  static const String columnBodyMeasurementId = 'id';
  static const String columnBodyMeasurementPatientId = 'patient_id';
  static const String columnBodyMeasurementDate = 'measurement_date';
  static const String columnBodyMeasurementWeight = 'weight';
  static const String columnBodyMeasurementChest = 'chest';
  static const String columnBodyMeasurementWaist = 'waist';
  static const String columnBodyMeasurementAbdomen = 'abdomen';
  static const String columnBodyMeasurementHip = 'hip';
  static const String columnBodyMeasurementThigh = 'thigh';
  static const String columnBodyMeasurementCalf = 'calf';
  static const String columnBodyMeasurementArm = 'arm';
  static const String columnBodyMeasurementForearm = 'forearm';
  static const String columnBodyMeasurementNeck = 'neck';
  static const String columnBodyMeasurementShoulder = 'shoulder';
  static const String columnBodyMeasurementNotes = 'notes';
  static const String columnBodyMeasurementCreatedAt = 'created_at';

  // Colunas da tabela skin_folds (pregas cutâneas)
  static const String columnSkinFoldId = 'id';
  static const String columnSkinFoldPatientId = 'patient_id';
  static const String columnSkinFoldDate = 'measurement_date';
  static const String columnSkinFoldTriceps = 'triceps';
  static const String columnSkinFoldBiceps = 'biceps';
  static const String columnSkinFoldSubscapular = 'subscapular';
  static const String columnSkinFoldSuprailiac = 'suprailiac';
  static const String columnSkinFoldAbdominal = 'abdominal';
  static const String columnSkinFoldThigh = 'thigh';
  static const String columnSkinFoldChest = 'chest';
  static const String columnSkinFoldAxillary = 'axillary';
  static const String columnSkinFoldCalf = 'calf';
  static const String columnSkinFoldBodyFatPercentage = 'body_fat_percentage';
  static const String columnSkinFoldProtocol = 'protocol';
  static const String columnSkinFoldNotes = 'notes';
  static const String columnSkinFoldCreatedAt = 'created_at';
}

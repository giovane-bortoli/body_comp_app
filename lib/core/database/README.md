# Database Implementation

Implementação personalizada do sqflite para gerenciamento de banco de dados local do aplicativo de medidas corporais.

## Estrutura

### `database_service.dart`

Interface abstrata que define todos os métodos disponíveis para operações no banco de dados.

### `sqflite_database_service.dart`

Implementação concreta da interface usando sqflite. Inclui:

- Inicialização automática do banco
- Criação de tabelas (patients, body_measurements, skin_folds)
- Suporte a foreign keys
- Índices para otimização
- Sistema de versionamento para migrações

### `database_config.dart`

Constantes de configuração do banco:

- Nome e versão do banco
- Nomes das tabelas
- Nomes das colunas

### `database_helper.dart`

Classe utilitária com métodos auxiliares:

- `exists()`: Verifica existência de registros
- `count()`: Conta registros
- `getFirst()`: Obtém primeiro registro
- `getAllPatients()`: Lista todos os pacientes
- `getPatientById()`: Obtém paciente por ID
- `getBodyMeasurementsByPatientId()`: Obtém medidas corporais por paciente
- `getSkinFoldsByPatientId()`: Obtém pregas cutâneas por paciente
- `getLatestBodyMeasurement()`: Obtém última medida corporal
- `getLatestSkinFold()`: Obtém última prega cutânea
- `deletePatient()`: Deleta paciente e todos os dados relacionados
- `updatePatient()`: Atualiza dados do paciente
- `transaction()`: Executa transações

## Uso

### Configuração no DI

O banco está registrado no `core_dependencies.dart`:

- `DatabaseService` como Singleton (única instância)
- `DatabaseHelper` como Factory (nova instância quando necessário)

### Exemplo de uso

```dart
// Obter o serviço
final databaseService = GetIt.I<DatabaseService>();
final databaseHelper = GetIt.I<DatabaseHelper>();

// Inserir um paciente
final patientId = await databaseService.insert(
  DatabaseConfig.tablePatients,
  {
    DatabaseConfig.columnPatientName: 'João Silva',
    DatabaseConfig.columnPatientEmail: 'joao@example.com',
    DatabaseConfig.columnPatientPhone: '(11) 99999-9999',
    DatabaseConfig.columnPatientGender: 'M',
    DatabaseConfig.columnPatientBirthDate: '1990-01-15',
    DatabaseConfig.columnPatientHeight: 175.0,
  },
);

// Buscar paciente
final patient = await databaseHelper.getPatientById(patientId);

// Inserir medida corporal
await databaseService.insert(
  DatabaseConfig.tableBodyMeasurements,
  {
    DatabaseConfig.columnBodyMeasurementPatientId: patientId,
    DatabaseConfig.columnBodyMeasurementDate: DateTime.now().toIso8601String(),
    DatabaseConfig.columnBodyMeasurementWeight: 75.5,
    DatabaseConfig.columnBodyMeasurementChest: 95.0,
    DatabaseConfig.columnBodyMeasurementWaist: 80.0,
    DatabaseConfig.columnBodyMeasurementHip: 98.0,
    DatabaseConfig.columnBodyMeasurementArm: 35.0,
  },
);

// Inserir pregas cutâneas
await databaseService.insert(
  DatabaseConfig.tableSkinFolds,
  {
    DatabaseConfig.columnSkinFoldPatientId: patientId,
    DatabaseConfig.columnSkinFoldDate: DateTime.now().toIso8601String(),
    DatabaseConfig.columnSkinFoldTriceps: 12.5,
    DatabaseConfig.columnSkinFoldBiceps: 8.0,
    DatabaseConfig.columnSkinFoldSubscapular: 15.0,
    DatabaseConfig.columnSkinFoldSuprailiac: 18.0,
    DatabaseConfig.columnSkinFoldAbdominal: 20.0,
    DatabaseConfig.columnSkinFoldThigh: 22.0,
    DatabaseConfig.columnSkinFoldBodyFatPercentage: 18.5,
    DatabaseConfig.columnSkinFoldProtocol: 'Jackson & Pollock 7 dobras',
  },
);

// Obter todas as medidas corporais do paciente
final bodyMeasurements = await databaseHelper.getBodyMeasurementsByPatientId(patientId);

// Obter todas as pregas cutâneas do paciente
final skinFolds = await databaseHelper.getSkinFoldsByPatientId(patientId);

// Atualizar dados do paciente
await databaseHelper.updatePatient(patientId, {
  DatabaseConfig.columnPatientPhone: '(11) 98888-8888',
  DatabaseConfig.columnPatientNotes: 'Paciente ativo',
});

// Deletar paciente (deleta automaticamente todas as medidas relacionadas)
await databaseHelper.deletePatient(patientId);
```

## Estrutura das Tabelas

### Patients (Pacientes)

- **id**: ID único do paciente
- **name**: Nome completo
- **email**: Email (opcional)
- **phone**: Telefone (opcional)
- **gender**: Gênero (M/F)
- **birth_date**: Data de nascimento
- **height**: Altura em cm
- **notes**: Observações gerais
- **created_at**: Data de criação
- **updated_at**: Data da última atualização

### Body Measurements (Medidas Corporais)

- **id**: ID único da medida
- **patient_id**: ID do paciente (FK)
- **measurement_date**: Data da medição
- **weight**: Peso em kg
- **chest**: Circunferência do peito em cm
- **waist**: Circunferência da cintura em cm
- **abdomen**: Circunferência do abdômen em cm
- **hip**: Circunferência do quadril em cm
- **thigh**: Circunferência da coxa em cm
- **calf**: Circunferência da panturrilha em cm
- **arm**: Circunferência do braço em cm
- **forearm**: Circunferência do antebraço em cm
- **neck**: Circunferência do pescoço em cm
- **shoulder**: Largura dos ombros em cm
- **notes**: Observações sobre a medição
- **created_at**: Data de criação do registro

### Skin Folds (Pregas Cutâneas)

- **id**: ID único da medida
- **patient_id**: ID do paciente (FK)
- **measurement_date**: Data da medição
- **triceps**: Prega tricipital em mm
- **biceps**: Prega bicipital em mm
- **subscapular**: Prega subescapular em mm
- **suprailiac**: Prega supra-ilíaca em mm
- **abdominal**: Prega abdominal em mm
- **thigh**: Prega da coxa em mm
- **chest**: Prega peitoral em mm
- **axillary**: Prega axilar média em mm
- **calf**: Prega da panturrilha em mm
- **body_fat_percentage**: Percentual de gordura calculado
- **protocol**: Protocolo utilizado (ex: Jackson & Pollock, Guedes)
- **notes**: Observações sobre a medição
- **created_at**: Data de criação do registro

## Protocolos Comuns de Pregas Cutâneas

- **Jackson & Pollock 3 dobras (homens)**: Peitoral, Abdominal, Coxa
- **Jackson & Pollock 3 dobras (mulheres)**: Tríceps, Supra-ilíaca, Coxa
- **Jackson & Pollock 7 dobras**: Tríceps, Subescapular, Peitoral, Axilar Média, Supra-ilíaca, Abdominal, Coxa
- **Guedes 3 dobras**: Tríceps, Supra-ilíaca, Abdominal

## Migrações

Para adicionar novas funcionalidades:

1. Aumente `DatabaseConfig.databaseVersion`
2. Implemente a lógica em `_onUpgrade()` no `sqflite_database_service.dart`

## Recursos Implementados

✅ Cadastro completo de pacientes  
✅ Registro de múltiplas medidas corporais por paciente  
✅ Registro de pregas cutâneas com diversos pontos de medição  
✅ Suporte a diferentes protocolos de avaliação  
✅ Histórico completo de medições  
✅ Exclusão em cascata (ao deletar paciente, remove todas as medidas)  
✅ Índices para otimização de consultas  
✅ Transações para operações complexas

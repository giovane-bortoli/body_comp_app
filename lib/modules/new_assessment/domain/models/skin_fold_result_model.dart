import 'dart:convert';

import 'package:body_comp_app/shared/widgets/custom_radio_button.dart';

class SkinFoldResultModel {
  final double somaDobras;
  final double bodyDensity;
  final double bodyFatPercentage;
  final double fatMass;
  final double leanMass;
  final String classification;
  final Gender gender;
  final int age;
  final double weight;
  SkinFoldResultModel({
    required this.somaDobras,
    required this.bodyDensity,
    required this.bodyFatPercentage,
    required this.fatMass,
    required this.leanMass,
    required this.classification,
    required this.gender,
    required this.age,
    required this.weight,
  });

  List<ResultItem> get formattedResults => [
    ResultItem(label: 'Idade (anos)', value: age.toString()),
    ResultItem(label: 'Peso (kg)', value: '${weight.toStringAsFixed(2)} kg'),
    ResultItem(label: 'Soma das Dobras (mm)', value: '${somaDobras.toStringAsFixed(2)} mm'),
    ResultItem(label: 'Densidade Corporal (g/cm³)', value: bodyDensity.toStringAsFixed(4)),
    ResultItem(label: 'Massa Gorda (kg)', value: '${fatMass.toStringAsFixed(2)} kg'),
    ResultItem(label: 'Massa Magra (kg)', value: '${leanMass.toStringAsFixed(2)} kg'),
    ResultItem(label: 'Classificação', value: classification),
    ResultItem(label: 'Gênero', value: gender == Gender.male ? 'Masculino' : 'Feminino'),
  ];

  ResultItem get fatPercentage =>
      ResultItem(label: 'Percentual de Gordura (%)', value: '${bodyFatPercentage.toStringAsFixed(2)} %');

  SkinFoldResultModel copyWith({
    double? somaDobras,
    double? bodyDensity,
    double? bodyFatPercentage,
    double? fatMass,
    double? leanMass,
    String? classification,
    Gender? gender,
    int? age,
    double? weight,
  }) {
    return SkinFoldResultModel(
      somaDobras: somaDobras ?? this.somaDobras,
      bodyDensity: bodyDensity ?? this.bodyDensity,
      bodyFatPercentage: bodyFatPercentage ?? this.bodyFatPercentage,
      fatMass: fatMass ?? this.fatMass,
      leanMass: leanMass ?? this.leanMass,
      classification: classification ?? this.classification,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      weight: weight ?? this.weight,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'somaDobras': somaDobras,
      'bodyDensity': bodyDensity,
      'bodyFatPercentage': bodyFatPercentage,
      'fatMass': fatMass,
      'leanMass': leanMass,
      'classification': classification,
      'gender': gender.name,
      'age': age,
      'weight': weight,
    };
  }

  factory SkinFoldResultModel.fromMap(Map<String, dynamic> map) {
    return SkinFoldResultModel(
      somaDobras: map['somaDobras'] as double,
      bodyDensity: map['bodyDensity'] as double,
      bodyFatPercentage: map['bodyFatPercentage'] as double,
      fatMass: map['fatMass'] as double,
      leanMass: map['leanMass'] as double,
      classification: map['classification'] as String,
      gender: Gender.values.firstWhere((e) => e.name == map['gender']),
      age: map['age'] as int,
      weight: map['weight'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory SkinFoldResultModel.fromJson(String source) =>
      SkinFoldResultModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SkinFoldResultModel(somaDobras: $somaDobras, bodyDensity: $bodyDensity, bodyFatPercentage: $bodyFatPercentage, fatMass: $fatMass, leanMass: $leanMass, classification: $classification, gender: $gender, age: $age, weight: $weight)';
  }

  @override
  bool operator ==(covariant SkinFoldResultModel other) {
    if (identical(this, other)) return true;

    return other.somaDobras == somaDobras &&
        other.bodyDensity == bodyDensity &&
        other.bodyFatPercentage == bodyFatPercentage &&
        other.fatMass == fatMass &&
        other.leanMass == leanMass &&
        other.classification == classification &&
        other.gender == gender &&
        other.age == age &&
        other.weight == weight;
  }

  @override
  int get hashCode {
    return somaDobras.hashCode ^
        bodyDensity.hashCode ^
        bodyFatPercentage.hashCode ^
        fatMass.hashCode ^
        leanMass.hashCode ^
        classification.hashCode ^
        gender.hashCode ^
        age.hashCode ^
        weight.hashCode;
  }
}

class ResultItem {
  final String label;
  final String value;
  ResultItem({required this.label, required this.value});
}

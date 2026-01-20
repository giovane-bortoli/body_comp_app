import 'package:body_comp_app/shared/widgets/custom_radio_button.dart';

class PollockCalculator {
  final int age;
  final Gender gender;
  final double triceps;
  final double subescapular;
  final double suprailiaca;
  final double abdominal;
  final double axilarMedia;
  final double peitoral;
  final double coxa;

  PollockCalculator({
    required this.age,
    required this.gender,
    required this.triceps,
    required this.subescapular,
    required this.suprailiaca,
    required this.abdominal,
    required this.axilarMedia,
    required this.peitoral,
    required this.coxa,
  });

  double get somaDobras {
    return triceps + subescapular + suprailiaca + abdominal + axilarMedia + peitoral + coxa;
  }

  double get bodyDensity {
    final soma = somaDobras;
    final somaQuadrado = soma * soma;
    if (gender == Gender.male) {
      return 1.112 - (0.00043499 * soma) + (0.00000055 * somaQuadrado) - (0.00028826 * age);
    } else {
      return 1.097 - (0.00046971 * soma) + (0.00000056 * somaQuadrado) - (0.00012828 * age);
    }
  }

  double get bodyFatPercentage {
    final density = bodyDensity;
    return ((4.95 / density) - 4.50) * 100;
  }

  double fatMassCalculation(double weight) {
    return weight * (bodyFatPercentage / 100);
  }

  double leanMassCalculation(double weight) {
    return weight - fatMassCalculation(weight);
  }

  String get qualification {
    final fatPercentage = bodyFatPercentage;
    if (gender == Gender.male) {
      if (fatPercentage < 6) {
        return 'Gordura Essencial';
      } else if (fatPercentage >= 6 && fatPercentage <= 13) {
        return 'Atleta';
      } else if (fatPercentage >= 14 && fatPercentage <= 17) {
        return 'Fitness';
      } else if (fatPercentage >= 18 && fatPercentage <= 24) {
        return 'Aceitável';
      } else {
        return 'Obeso';
      }
    } else {
      if (fatPercentage < 14) {
        return 'Gordura Essencial';
      } else if (fatPercentage >= 14 && fatPercentage <= 20) {
        return 'Atleta';
      } else if (fatPercentage >= 21 && fatPercentage <= 24) {
        return 'Fitness';
      } else if (fatPercentage >= 25 && fatPercentage <= 31) {
        return 'Aceitável';
      } else {
        return 'Obesa';
      }
    }
  }

  Map<String, dynamic> getResults(double weight) {
    return {
      'somaDobras': somaDobras,
      'bodyDensity': bodyDensity,
      'bodyFatPercentage': bodyFatPercentage,
      'fatMass': fatMassCalculation(weight),
      'leanMass': leanMassCalculation(weight),
      'qualification': qualification,
      'gender': gender == Gender.male ? 'Masculino' : 'Feminino',
      'age': age,
    };
  }
}

import 'package:body_comp_app/core/utils/command.dart';
import 'package:body_comp_app/modules/new_assessment/domain/models/skin_fold_result_model.dart';
import 'package:body_comp_app/shared/widgets/custom_radio_button.dart';
import 'package:flutter/material.dart';

class NewAssessmentController {
  // Skin fold measurement controllers
  final TextEditingController tricepsTextController = TextEditingController();
  final TextEditingController subescapularTextController = TextEditingController();
  final TextEditingController abdominalTextController = TextEditingController();
  final TextEditingController suprailiacaTextController = TextEditingController();
  final TextEditingController coxaTextController = TextEditingController();
  final TextEditingController axilarMediaTextController = TextEditingController();
  final TextEditingController peitoralTextController = TextEditingController();
  final TextEditingController ageTextController = TextEditingController();
  final TextEditingController weightTextController = TextEditingController();

  // Additional measurements controllers
  final TextEditingController bicepsDireitoTextController = TextEditingController();
  final TextEditingController bicepsEsquerdoTextController = TextEditingController();
  final TextEditingController peitoTextController = TextEditingController();
  final TextEditingController cinturaTextController = TextEditingController();
  final TextEditingController abdomenTextController = TextEditingController();
  final TextEditingController quadrilTextController = TextEditingController();
  final TextEditingController coxaDireitaTextController = TextEditingController();
  final TextEditingController coxaEsquerdaTextController = TextEditingController();
  final TextEditingController panturrilhaDireitaTextController = TextEditingController();
  final TextEditingController panturrilhaEsquerdaTextController = TextEditingController();

  final genderCommand = Command<Gender>(data: Gender.male);
  final validateInputsCommand = Command<bool>(data: false);
  final isLoadingCommand = Command<bool>(data: false);

  Gender? selectedGender;

  Gender getSelectedGender() {
    selectedGender = genderCommand.data;
    return selectedGender ?? Gender.male;
  }

  double _getDoubleFromTextController(TextEditingController controller) {
    return double.tryParse(controller.text.replaceAll(',', '.')) ?? 0.0;
  }

  double get somaDobras {
    return _getDoubleFromTextController(tricepsTextController) +
        _getDoubleFromTextController(subescapularTextController) +
        _getDoubleFromTextController(abdominalTextController) +
        _getDoubleFromTextController(suprailiacaTextController) +
        _getDoubleFromTextController(coxaTextController) +
        _getDoubleFromTextController(axilarMediaTextController) +
        _getDoubleFromTextController(peitoralTextController);
  }

  double get bodyDensity {
    final soma = somaDobras;
    final somaQuadrado = soma * soma;
    final age = _getDoubleFromTextController(ageTextController);
    final gender = getSelectedGender();

    if (gender == Gender.male) {
      return 1.112 - (0.00043499 * soma) + (0.00000055 * somaQuadrado) - (0.00028826 * age);
    } else {
      return 1.097 - (0.00046971 * soma) + (0.00000056 * somaQuadrado) - (0.00012828 * age);
    }
  }

  double get bodyFatPercentage {
    final bp = bodyDensity;
    return (495 / bp) - 450;
  }

  double fatMassCalculation(double weight) {
    return weight * (bodyFatPercentage / 100);
  }

  double leanMassCalculation(double weight) {
    return weight - fatMassCalculation(weight);
  }

  String get classification {
    final fp = bodyFatPercentage;
    final gender = getSelectedGender();

    if (gender == Gender.male) {
      if (fp < 6) return 'Gordura Essencial';
      if (fp < 14) return 'Atleta';
      if (fp < 18) return 'Fitness';
      if (fp < 25) return 'Aceitável';
      return 'Obesidade';
    } else {
      if (fp < 14) return 'Gordura Essencial';
      if (fp < 21) return 'Atleta';
      if (fp < 25) return 'Fitness';
      if (fp < 32) return 'Aceitável';
      return 'Obesidade';
    }
  }

  bool validateInputs() {
    validateInputsCommand.setData(
      tricepsTextController.text.isNotEmpty &&
          subescapularTextController.text.isNotEmpty &&
          abdominalTextController.text.isNotEmpty &&
          suprailiacaTextController.text.isNotEmpty &&
          coxaTextController.text.isNotEmpty &&
          axilarMediaTextController.text.isNotEmpty &&
          peitoralTextController.text.isNotEmpty &&
          ageTextController.text.isNotEmpty &&
          weightTextController.text.isNotEmpty,
    );
    return validateInputsCommand.data;
  }

  SkinFoldResultModel _getResults(double weight) {
    return SkinFoldResultModel(
      somaDobras: somaDobras,
      bodyDensity: bodyDensity,
      bodyFatPercentage: bodyFatPercentage,
      fatMass: fatMassCalculation(weight),
      leanMass: leanMassCalculation(weight),
      classification: classification,
      gender: getSelectedGender(),
      age: int.parse(ageTextController.text),
      weight: _getDoubleFromTextController(weightTextController),
    );
  }

  Future<SkinFoldResultModel> handleCalculate() async {
    isLoadingCommand.toggleLoading();
    await Future.delayed(const Duration(seconds: 2));
    final result = _getResults(_getDoubleFromTextController(weightTextController));
    isLoadingCommand.toggleLoading();
    return result;
  }

  void dispose() {
    tricepsTextController.dispose();
    subescapularTextController.dispose();
    abdominalTextController.dispose();
    suprailiacaTextController.dispose();
    coxaTextController.dispose();
    axilarMediaTextController.dispose();
    peitoralTextController.dispose();
    ageTextController.dispose();
    weightTextController.dispose();
  }
}

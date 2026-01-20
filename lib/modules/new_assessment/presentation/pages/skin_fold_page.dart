import 'package:body_comp_app/modules/new_assessment/presentation/new_assessment_controller.dart';
import 'package:body_comp_app/modules/new_assessment/presentation/widgets/custom_form_field.dart';
import 'package:body_comp_app/shared/strings/assets_strings.dart';
import 'package:body_comp_app/shared/strings/help_strings.dart';
import 'package:body_comp_app/shared/widgets/custom_button.dart';
import 'package:body_comp_app/shared/widgets/custom_loading.dart';
import 'package:body_comp_app/shared/widgets/custom_radio_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SkinFoldPage extends StatefulWidget {
  const SkinFoldPage({super.key});

  @override
  State<SkinFoldPage> createState() => _SkinFoldPageState();
}

class _SkinFoldPageState extends State<SkinFoldPage> {
  late final NewAssessmentController controller;

  @override
  void initState() {
    super.initState();
    controller = NewAssessmentController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nova Avaliação')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: ListenableBuilder(
            listenable: Listenable.merge([controller.genderCommand, controller.validateInputsCommand]),
            builder: (context, _) {
              return controller.isLoadingCommand.data
                  ? const CustomLoading()
                  : Column(
                      spacing: 16.h,
                      children: [
                        Center(
                          child: CustomRadioButton(
                            selectedGender: controller.getSelectedGender(),
                            onChanged: (value) => controller.genderCommand.setData(value),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 80.w,
                              child: CustomFormField(
                                controller: controller.ageTextController,
                                labelText: 'Idade',
                                hasHelp: false,
                                onlyNumber: true,
                              ),
                            ),
                            SizedBox(width: 16.w),
                            SizedBox(
                              width: 100.w,
                              child: CustomFormField(
                                controller: controller.weightTextController,
                                labelText: 'Peso(kg)',
                                hasHelp: false,
                                onlyNumber: true,
                              ),
                            ),
                          ],
                        ),
                        CustomFormField(
                          controller: controller.tricepsTextController,
                          labelText: 'Tríceps(TR)',
                          helpImage: Image.asset(AssetsStrings.triceps),
                          helpText: HelpStrings.helpTriceps,
                        ),
                        CustomFormField(
                          controller: controller.subescapularTextController,
                          labelText: 'Subescapular(SS)',
                          helpImage: Image.asset(AssetsStrings.subscapular),
                          helpText: HelpStrings.helpsubscapular,
                        ),
                        CustomFormField(
                          controller: controller.axilarMediaTextController,
                          labelText: 'Axilar Média(AX)',
                          helpImage: Image.asset(AssetsStrings.axilarMedia),
                          helpText: HelpStrings.helpAxilarMedia,
                        ),
                        CustomFormField(
                          controller: controller.peitoralTextController,
                          labelText: 'Peitoral(PE)',
                          helpImage: Image.asset(
                            controller.getSelectedGender() == Gender.male
                                ? AssetsStrings.peitoralMale
                                : AssetsStrings.peitoralFemale,
                          ),
                          helpText: HelpStrings.helpPeitoral,
                        ),
                        CustomFormField(
                          controller: controller.suprailiacaTextController,
                          labelText: 'Supra Ilíaca(SI)',
                          helpImage: Image.asset(AssetsStrings.suprailiaca),
                          helpText: HelpStrings.helpSuprailiaca,
                        ),
                        CustomFormField(
                          controller: controller.abdominalTextController,
                          labelText: 'Abdominal(AB)',
                          helpImage: Image.asset(AssetsStrings.abdominal),
                          helpText: HelpStrings.helpAbdominal,
                        ),

                        CustomFormField(
                          controller: controller.coxaTextController,
                          labelText: 'Coxa(CX)',
                          helpImage: Image.asset(AssetsStrings.coxa),
                          helpText: HelpStrings.helpCoxa,
                        ),
                        Center(
                          child: CustomButton(
                            onPressed: controller.validateInputs()
                                ? () {
                                    Future.delayed(Duration(seconds: 3), () {
                                      controller.getResults(double.parse(controller.weightTextController.text));
                                    });
                                  }
                                : null,
                            text: 'Calcular',
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }
}

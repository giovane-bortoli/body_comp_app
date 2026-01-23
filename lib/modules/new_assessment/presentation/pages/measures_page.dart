import 'package:body_comp_app/modules/new_assessment/presentation/new_assessment_controller.dart';
import 'package:body_comp_app/modules/new_assessment/presentation/widgets/custom_form_field.dart';
import 'package:body_comp_app/shared/widgets/custom_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MeasuresPage extends StatefulWidget {
  const MeasuresPage({super.key});

  @override
  State<MeasuresPage> createState() => _MeasuresPageState();
}

class _MeasuresPageState extends State<MeasuresPage> {
  late final NewAssessmentController controller;
  final _globalKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    controller = NewAssessmentController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Medidas Corporais')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
          child: Form(
            key: _globalKey,
            child: Column(
              children: [
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  childAspectRatio: 2.5,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.peitoTextController,
                      labelText: 'Peito (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.cinturaTextController,
                      labelText: 'Cintura (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.abdomenTextController,
                      labelText: 'Abdomen (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.quadrilTextController,
                      labelText: 'Quadril (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.bicepsDireitoTextController,
                      labelText: 'Bíceps Direito (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.bicepsEsquerdoTextController,
                      labelText: 'Bíceps Esquerdo (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.coxaDireitaTextController,
                      labelText: 'Coxa Direita (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.coxaEsquerdaTextController,
                      labelText: 'Coxa Esquerda (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.panturrilhaDireitaTextController,
                      labelText: 'Panturrilha Direita (cm)',
                    ),
                    CustomFormField(
                      hasHelp: false,
                      controller: controller.panturrilhaEsquerdaTextController,
                      labelText: 'Panturrilha Esquerda (cm)',
                    ),
                  ],
                ),
                CustomButton(
                  text: 'Salvar',
                  onPressed: () {
                    if (_globalKey.currentState?.validate() ?? false) {
                      // Save action
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

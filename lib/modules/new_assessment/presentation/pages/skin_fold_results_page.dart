import 'package:body_comp_app/core/routes/app_routes.dart';
import 'package:body_comp_app/modules/new_assessment/domain/models/skin_fold_result_model.dart';
import 'package:body_comp_app/shared/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SkinFoldResultsPage extends StatefulWidget {
  final SkinFoldResultModel resultsData;
  const SkinFoldResultsPage({super.key, required this.resultsData});

  @override
  State<SkinFoldResultsPage> createState() => _SkinFoldResultsPageState();
}

class _SkinFoldResultsPageState extends State<SkinFoldResultsPage> {
  @override
  Widget build(BuildContext context) {
    final results = widget.resultsData.formattedResults;

    return Scaffold(
      appBar: AppBar(title: const Text('Resultados da Avaliação')),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: results.length,
              itemBuilder: (context, index) {
                final key = results[index].label;
                final value = results[index].value;
                return ListTile(title: Text(key), trailing: Text(value.toString()));
              },
            ),
            ListTile(
              title: Text(
                widget.resultsData.fatPercentage.label,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.43,
                  letterSpacing: 0.25,
                  color: Colors.red,
                ),
              ),
              trailing: Text(
                widget.resultsData.fatPercentage.value,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.43,
                  letterSpacing: 0.25,
                  color: Colors.red,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            CustomButton(text: 'Medidas corporais', onPressed: () => context.pushNamed(AppRoutes.measuresPageName)),
          ],
        ),
      ),
    );
  }
}

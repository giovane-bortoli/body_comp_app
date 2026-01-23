import 'package:body_comp_app/core/routes/app_routes.dart';
import 'package:body_comp_app/core/routes/navigation.dart';
import 'package:body_comp_app/shared/widgets/custom_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Theme.of(context).colorScheme.inversePrimary, title: Text(widget.title)),
      body: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  context.pushNamed(AppRoutes.newAssessmentName);
                },
                child: CustomCard(title: 'Nova avaliação'),
              ),
              InkWell(
                onTap: () {
                  context.pushNamed(AppRoutes.consultAssessmentsName);
                },
                child: CustomCard(title: 'Consultar avaliações'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

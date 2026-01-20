import 'package:flutter/material.dart';
import 'package:vavfoods/constants/app_colors.dart';
import 'package:vavfoods/data/models/query_model.dart';

class QueryCard extends StatelessWidget {

  final QueryModel queryModel;
  const QueryCard({required this.queryModel, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 18),
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(3),
          side: BorderSide(color: Colors.grey[200]!, width: 0.7),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(queryModel.name, style: TextStyle(fontSize: 16, color: AppColors.primaryBlack),),
        ),
      ),
    );
  }
}

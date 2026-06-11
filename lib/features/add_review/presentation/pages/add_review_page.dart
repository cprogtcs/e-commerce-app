import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../blocs/add_review_bloc.dart';
import '../widgets/add_review_view.dart';

class AddReviewPage extends StatelessWidget {
  const AddReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainScaffold(
      body: AddReviewView(),
    );
  }
}

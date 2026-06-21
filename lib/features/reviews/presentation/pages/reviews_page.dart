import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/main_scaffold.dart';
import '../blocs/reviews_bloc.dart';
import '../widgets/reviews_view.dart';

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({super.key});

  @override
  Widget build(BuildContext context) => MainScaffold(
        body: BlocBuilder<ReviewsBloc, ReviewsState>(
          builder: (context, state) => const ReviewsView(),
        ),
      );
}

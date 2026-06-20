import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/context_colors.dart';
import '../blocs/details_bloc.dart';
import '../widgets/details_bottom_bar_widget.dart';
import '../widgets/details_view.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});
  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<DetailsBloc>().add(LoadProductDetailsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.screenSurface,
      body: SafeArea(
        child: BlocBuilder<DetailsBloc, DetailsState>(
          builder: (context, state) {
            if (state is DetailsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            } else if (state is DetailsLoaded) {
              return Column(
                children: [
                  Expanded(
                    child: DetailsView(
                      selectedSize: state.selectedSize,
                      onSizeSelected: (size) => context
                          .read<DetailsBloc>()
                          .add(SelectProductSizeEvent(size)),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: DetailsBottomBarWidget(),
                  ),
                ],
              );
            } else if (state is DetailsFailure) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}

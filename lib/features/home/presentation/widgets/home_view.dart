import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../generated/l10n.dart';
import '../blocs/home_bloc.dart';
import 'Welcome_to_Laza_text.dart';
import 'brands_list_widget.dart';
import 'choose_brand_top_bar_row_widget.dart';
import 'hello_text_widget.dart';
import 'home_search_widget.dart';
import 'new_arrival_products_grid_view_widget.dart';
import 'new_arrival_top_barr_row_widget.dart';
import 'top_bar_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          switch (state.status) {
            case BaseStatus.error:
              return Center(child: Text(state.errorMessage ?? S.of(context).error));
            case BaseStatus.loading:
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            case BaseStatus.initial:
            case BaseStatus.success:
            case BaseStatus.resendSuccess:
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    const TobBarWidget(),
                    const SizedBox(height: 20),
                    const HelloTextWidget(),
                    const SizedBox(height: 4),
                    const WelcomeToLazatText(),
                    const SizedBox(height: 20),
                    const HomeSearchWidget(),
                    const SizedBox(height: 28),
                    const ChooseBrandTopBarRowWidget(),
                    const SizedBox(height: 12),
                    const BrandsListWidget(),
                    const SizedBox(height: 24),
                    const NewArrivalTopBarRowWidget(),
                    const SizedBox(height: 12),
                    NewArrivalProductsGridViewWidget(products: state.products),
                    const SizedBox(height: 20),
                  ],
                ),
              );
          }
        },
      );
}

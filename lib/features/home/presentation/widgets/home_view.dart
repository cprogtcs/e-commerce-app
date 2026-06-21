import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/home_bloc.dart';
import 'brands_list_widget.dart';
import 'choose_brand_top_bar_row_widget.dart';
import 'home_promo_banner.dart';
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
              return Center(
                child: Text(state.errorMessage ?? S.of(context).error),
              );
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
                    SizedBox(height: AppHelper.height(context) * 0.01),
                    const TobBarWidget(),
                    SizedBox(height: AppHelper.height(context) * 0.025),
                    const HomeSearchWidget(),
                    SizedBox(height: AppHelper.height(context) * 0.035),
                    const ChooseBrandTopBarRowWidget(),
                    SizedBox(height: AppHelper.height(context) * 0.015),
                    const BrandsListWidget(),
                    SizedBox(height: AppHelper.height(context) * 0.03),
                    const NewArrivalTopBarRowWidget(),
                    SizedBox(height: AppHelper.height(context) * 0.015),
                    NewArrivalProductsGridViewWidget(products: state.products),
                    SizedBox(height: AppHelper.height(context) * 0.025),
                    const HomePromoBanner(),
                    SizedBox(height: AppHelper.height(context) * 0.025),
                  ],
                ),
              );
          }
        },
      );
}

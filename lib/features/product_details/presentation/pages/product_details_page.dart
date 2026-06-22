import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../blocs/product_details_bloc.dart';
import '../widgets/product_details_view.dart';

/// Product details screen for the black tee. Owns only the bloc provision and
/// the scaffold; the layout lives in [ProductDetailsView].
class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<ProductDetailsBloc>(
        create: (_) =>
            getIt<ProductDetailsBloc>()..add(const LoadProductDetailsEvent()),
        child: const MainScaffold(
          isResponsive: false,
          body: ProductDetailsView(),
        ),
      );
}

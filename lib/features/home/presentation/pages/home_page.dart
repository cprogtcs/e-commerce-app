import 'package:ecommerce_app/features/home/presentation/blocs/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../widgets/home_bottom_navigation_bar.dart';
import '../widgets/home_view.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        child: MainScaffold(
          body: BlocProvider.value(
            value: getIt<HomeBloc>()..add(LoadHomeDataEvent()),
            child: const HomeView(),
          ),
          bottomNavigationBar: const HomeBottomNavigationBar(),
        ),
      );
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/snackbar_message.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../../../../generated/l10n.dart';
import '../blocs/new_card_bloc.dart';
import '../widgets/new_card_view.dart';

class NewCardPage extends StatelessWidget {
  const NewCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewCardBloc(),
      child: BlocListener<NewCardBloc, NewCardState>(
        listener: (context, state) {
          switch (state.status) {
            case BaseStatus.success:
              context.pushByNamed(Routs.orderConfirmed);
              break;
            case BaseStatus.error:
              SnackbarMessage().showErrorSnackBar(
                message: state.errorMessage ?? 'An error occurred',
                context: context,
              );
              break;
            default:
              break;
          }
        },
        child: MainScaffold(
          appBar: AppBar(
            title: Text(S.of(context).add_new_card),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.popPage(),
            ),
          ),
          body: const NewCardView(),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/new_card_bloc.dart';

class AddCardFormButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AddCardFormButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewCardBloc, NewCardState>(
      builder: (context, state) {
        return SizedBox(
          width: double.infinity,
          height: AppHelper.height(context) * 0.07,
          child: ElevatedButton(
            onPressed: state.status == BaseStatus.loading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
              elevation: 0,
            ),
            child: state.status == BaseStatus.loading
                ? const CircularProgressIndicator(color: Colors.white)
                : Text(
                    S.of(context).add_card,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
          ),
        );
      },
    );
  }
}

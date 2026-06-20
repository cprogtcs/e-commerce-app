import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';
import '../blocs/add_review_bloc.dart';
import 'add_review_app_bar.dart';
import 'review_success_image_widget.dart';
import 'review_text_field_widget.dart';
import 'star_rating_slider.dart';
import 'submit_review_button.dart';

class AddReviewView extends StatefulWidget {
  const AddReviewView({super.key});

  @override
  State<AddReviewView> createState() => _AddReviewViewState();
}

class _AddReviewViewState extends State<AddReviewView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final ValueNotifier<double> _ratingNotifier = ValueNotifier<double>(3.0);

  @override
  void dispose() {
    _nameController.dispose();
    _experienceController.dispose();
    _ratingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddReviewBloc, AddReviewState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == BaseStatus.success) {
          context.pushByNamed(Routs.cart);
        }
      },
      builder: (context, state) {
        if (state.status == BaseStatus.success) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              AddReviewAppBar(),
              SizedBox(height: 24),
              ReviewSuccessImageWidget(),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AddReviewAppBar(),
            SizedBox(height: AppHelper.height(context) * 0.04),
            StarRatingSlider(
              ratingNotifier: _ratingNotifier,
              onChanged: (value) => _ratingNotifier.value = value,
            ),
            SizedBox(height: AppHelper.height(context) * 0.05),
            ReviewTextFieldWidget(
              label: S.of(context).name,
              hintText: S.of(context).type_your_name,
              controller: _nameController,
              prefixIcon: Icons.person,
            ),
            SizedBox(height: AppHelper.height(context) * 0.03),
            ReviewTextFieldWidget(
              label: S.of(context).how_was_your_experience,
              hintText: S.of(context).describe_your_experience,
              controller: _experienceController,
              maxLines: 6,
            ),
            const Spacer(),
            BlocBuilder<AddReviewBloc, AddReviewState>(
              builder: (context, state) {
                switch (state.status) {
                  case BaseStatus.loading:
                    return const PrimaryButton(label: '', isLoading: true);
                  case BaseStatus.initial:
                  case BaseStatus.error:
                  case BaseStatus.resendSuccess:
                    return SubmitReviewButton(
                      onPressed: () => context.read<AddReviewBloc>().add(
                            SubmitReviewEvent(
                              name: _nameController.text,
                              experience: _experienceController.text,
                              rating: _ratingNotifier.value,
                            ),
                          ),
                    );
                  case BaseStatus.success:
                    return const SizedBox.shrink();
                }
              },
            ),
            SizedBox(height: AppHelper.height(context) * 0.02),
          ],
        );
      },
    );
  }
}

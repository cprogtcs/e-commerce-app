import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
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
    return BlocBuilder<AddReviewBloc, AddReviewState>(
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
            ReviewTextFieldWidget(
              label: S.of(context).name,
              hintText: S.of(context).type_your_name,
              controller: _nameController,
            ),
            SizedBox(height: AppHelper.height(context) * 0.03),
            ReviewTextFieldWidget(
              label: S.of(context).how_was_your_experience,
              hintText: S.of(context).describe_your_experience,
              controller: _experienceController,
              maxLines: 8,
            ),
            SizedBox(height: AppHelper.height(context) * 0.03),
            StarRatingSlider(
              ratingNotifier: _ratingNotifier,
              onChanged: (value) => _ratingNotifier.value = value,
            ),
            const Spacer(),
            BlocBuilder<AddReviewBloc, AddReviewState>(
              builder: (context, state) {
                switch (state.status) {
                  case BaseStatus.loading:
                    return const Center(child: CircularProgressIndicator());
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
          ],
        );
      },
    );
  }
}

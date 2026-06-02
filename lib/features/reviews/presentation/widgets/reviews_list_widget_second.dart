import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ReviewsListWidgetSecond extends StatelessWidget {
  const ReviewsListWidgetSecond({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          
          radius: 25,
          backgroundImage: AssetImage('assets/ronald.png' ,),
        ),
    
        const SizedBox(width: 12),
     
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Ronald Richards",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
    
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: List.generate(
                          5,
                          (index) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 18,
                          ),
                        ),
                      ),
    
                      const Text(
                        "5.0",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
    
              const SizedBox(height: 5),
    
              const Row(
                children: [
                  Icon(
                    Icons.access_time_outlined,
                    size: 16,
                    color: AppColors.grey,
                  ),
                  SizedBox(width: 3),
                  Text(
                    "13 Sep, 2020",
                    style: TextStyle(color: AppColors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class RatingWidget extends StatelessWidget {
  final double rating;
  final double size;
  final bool showNumber;

  const RatingWidget({
    super.key,
    required this.rating,
    this.size = 16,
    this.showNumber = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          if (index < rating.floor()) {
            return Icon(
              Icons.star,
              color: Colors.amber,
              size: size,
            );
          } else if (index < rating) {
            return Icon(
              Icons.star_half,
              color: Colors.amber,
              size: size,
            );
          } else {
            return Icon(
              Icons.star_border,
              color: Colors.grey[300],
              size: size,
            );
          }
        }),
        if (showNumber) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: size * 0.8,
              fontWeight: FontWeight.bold,
              color: AppTheme.textSecondaryColor,
            ),
          ),
        ],
      ],
    );
  }
}

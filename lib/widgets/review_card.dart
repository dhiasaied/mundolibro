import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/app_theme.dart';
import 'rating_widget.dart';

class ReviewCard extends StatelessWidget {
  final String userName;
  final double rating;
  final String comment;
  final DateTime date;
  final String? userAvatarUrl;
  final bool isVerifiedPurchase;

  const ReviewCard({
    super.key,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
    this.userAvatarUrl,
    this.isVerifiedPurchase = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête avec avatar et nom
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                  backgroundImage: userAvatarUrl != null
                      ? NetworkImage(userAvatarUrl!)
                      : null,
                  child: userAvatarUrl == null
                      ? Text(
                          userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                          style: const TextStyle(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            userName,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (isVerifiedPurchase) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.successColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Achat vérifié',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        DateFormat('dd MMMM yyyy', 'fr').format(date),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Note
            RatingWidget(rating: rating, size: 18),
            
            const SizedBox(height: 12),
            
            // Commentaire
            Text(
              comment,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            
            const SizedBox(height: 12),
            
            // Actions
            Row(
              children: [
                TextButton.icon(
                  onPressed: () {
                    // TODO: Marquer comme utile
                  },
                  icon: const Icon(Icons.thumb_up_outlined, size: 16),
                  label: const Text('Utile'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.textSecondaryColor,
                  ),
                ),
                const SizedBox(width: 16),
                TextButton.icon(
                  onPressed: () {
                    // TODO: Signaler
                  },
                  icon: const Icon(Icons.flag_outlined, size: 16),
                  label: const Text('Signaler'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

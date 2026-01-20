import 'package:flutter/material.dart';
import '../constants/app_dimens.dart';

class CustomEmptyState extends StatelessWidget {
  final String message;
  final IconData icon;

  const CustomEmptyState({
    super.key,
    required this.message,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimens.p20),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppDimens.iconXXLarge,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: AppDimens.p16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: AppDimens.fontLarge,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'dart:ui';
import '../utils/app_theme.dart';

class SearchBarWidget extends StatelessWidget {
  final String? hintText;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final bool readOnly;
  final bool glass;

  const SearchBarWidget({
    super.key,
    this.hintText,
    this.onTap,
    this.onChanged,
    this.controller,
    this.readOnly = false,
    this.glass = false,
  });

  @override
  Widget build(BuildContext context) {
    final textField = TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: glass ? Colors.white.withOpacity(0.8) : Colors.grey[500],
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 16, right: 8),
            child: Icon(
              Icons.search,
              color: glass ? Colors.white : AppTheme.primaryColor,
              size: 20,
            ),
          ),
          suffixIcon: readOnly
              ? Padding(
                  padding: const EdgeInsets.only(right: 16, left: 8),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: glass ? Colors.white : AppTheme.primaryColor,
                    size: 16,
                  ),
                )
              : null,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 0,
            vertical: 15,
          ),
        ),
        style: TextStyle(
          fontSize: 16,
          color: glass ? Colors.white : AppTheme.textPrimaryColor,
          fontWeight: FontWeight.w400,
        ),
      );

    if (!glass) {
      return Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: Colors.grey.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: textField,
      );
    }

    // Glass variant for use on gradient backgrounds
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: textField,
        ),
      ),
    );
  }
}

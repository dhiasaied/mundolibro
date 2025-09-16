import 'package:flutter/material.dart';
import 'app_theme.dart';

class MundoAppBar {
  static PreferredSizeWidget build({
    required String title,
    List<Widget>? actions,
    bool transparent = false,
    bool centerTitle = true,
  }) {
    return AppBar(
      elevation: 0,
      backgroundColor: transparent ? Colors.transparent : AppTheme.primaryColor,
      foregroundColor: Colors.white,
      title: Text(title),
      centerTitle: centerTitle,
      actions: actions,
    );
  }
}



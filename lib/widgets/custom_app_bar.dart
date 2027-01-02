import 'package:material_ui/material_ui.dart';

import '../utils/colors.dart';
import '../utils/styles.dart';

/// Branded reusable transparent [PreferredSizeWidget] app bar.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.showBack = true,
    this.onBack,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor = Colors.transparent,
  });

  final String? title;
  final bool showBack;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color backgroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leading: showBack && Navigator.of(context).canPop()
          ? IconButton(
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: AppColors.textDark,
              ),
            )
          : null,
      title: title != null
          ? Text(
              title!,
              style: AppStyles.title,
            )
          : null,
      actions: actions,
    );
  }
}

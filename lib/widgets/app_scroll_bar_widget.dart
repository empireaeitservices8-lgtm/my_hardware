import 'package:material_ui/material_ui.dart';

/// Reusable themed scrollbar wrapper for scrollable views.
class AppScrollBarWidget extends StatelessWidget {
  const AppScrollBarWidget({
    super.key,
    required this.child,
    this.controller,
    this.thumbVisibility = false,
  });

  final Widget child;
  final ScrollController? controller;
  final bool thumbVisibility;

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: controller,
      thumbVisibility: thumbVisibility,
      radius: const Radius.circular(8),
      thickness: 4,
      child: child,
    );
  }
}

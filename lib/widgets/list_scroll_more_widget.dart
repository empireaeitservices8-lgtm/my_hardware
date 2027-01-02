import 'package:material_ui/material_ui.dart';

import 'app_progress_widget.dart';

/// Pagination scroll wrapper that triggers [onLoadMore] when the user nears
/// the bottom of a scrollable list.
class ListScrollMoreWidget extends StatelessWidget {
  const ListScrollMoreWidget({
    super.key,
    required this.child,
    required this.onLoadMore,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.threshold = 180,
  });

  final Widget child;
  final VoidCallback onLoadMore;
  final bool isLoadingMore;
  final bool hasMore;
  final double threshold;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (!hasMore || isLoadingMore) return false;
        if (notification is ScrollUpdateNotification ||
            notification is OverscrollNotification) {
          final metrics = notification.metrics;
          if (metrics.pixels >= metrics.maxScrollExtent - threshold) {
            onLoadMore();
          }
        }
        return false;
      },
      child: Column(
        children: [
          Expanded(child: child),
          if (isLoadingMore)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: AppProgressWidget(size: 24, strokeWidth: 2.5),
            ),
        ],
      ),
    );
  }
}

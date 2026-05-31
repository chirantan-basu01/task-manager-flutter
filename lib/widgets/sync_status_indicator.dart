import 'package:assignment_app_arukus/enums/sync_status.dart';
import 'package:flutter/material.dart';

class SyncStatusIndicator extends StatelessWidget {
  final SyncStatus status;
  final VoidCallback? onRetry;

  const SyncStatusIndicator({super.key,
  required this.status,
    this.onRetry
  });

  @override
  Widget build(BuildContext context) {
    switch(status) {
      case SyncStatus.synced:
        return Icon(Icons.check_circle, size: 20,);
      case SyncStatus.peding:
        return Icon(Icons.access_time, size: 20,);
      case SyncStatus.failed:
        return GestureDetector(
          onTap: onRetry,
          child: Icon(Icons.error, size: 20,),
        );
    }
  }
}

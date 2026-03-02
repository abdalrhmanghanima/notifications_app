import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notification_pusher_manager/widgets/status_chip_widget.dart';

import '../models/notification_log.dart';

class HistoryTab extends StatelessWidget {
  final List<NotificationLog> notificationHistory;

  const HistoryTab({
    super.key,
    required this.notificationHistory,
  });

  @override
  Widget build(BuildContext context) {
    if (notificationHistory.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notificationHistory.length,
      itemBuilder: (context, index) {
        final log = notificationHistory[index];
        return _HistoryCard(log: log);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'No notifications sent yet',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final NotificationLog log;

  const _HistoryCard({required this.log});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 8),
            _buildBody(),
            const SizedBox(height: 12),
            _buildStatusChips(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Text(
            log.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
        Text(
          DateFormat('MMM dd, HH:mm').format(log.timestamp),
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Text(
      log.body,
      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildStatusChips() {
    return Row(
      children: [
        StatusChipWidget(
          icon: Icons.check_circle,
          label: '${log.successCount} Sent',
          color: Colors.green,
        ),

      ],
    );
  }
}
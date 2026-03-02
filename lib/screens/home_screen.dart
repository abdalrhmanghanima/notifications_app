import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../models/notification_log.dart';
import '../models/notification_templete.dart';
import '../services/notification_service.dart';
import '../widgets/compose_tab.dart';
import '../widgets/history_tab.dart';
import '../widgets/templates_tab.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final NotificationService _notificationService;
  late final TabController _tabController;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  String? deviceToken;
  String? selectedDeviceToken;
  int _selectedTab = 0;
  final List<NotificationLog> _notificationHistory = [];
  bool _isSending = false;

  final List<String> targetDeviceTokens = [
    'ef5yWTSyTKyn5C-E8iuQAO:APA91bFfV_eFe_Ijg7bWP4VM7EKOsOP7P48P2WE5WY_VN-DYSpxYvUL3YIwPHlfxsOoBc0SbZbYoh09jGwruCBpq8rFr7L3FzdtyqS9ri_hG1EyHYRvfp54'
  ];

  @override
  void initState() {
    super.initState();
    _notificationService = NotificationService(
    );
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedTab = _tabController.index;
      });
    });
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    final token = await _notificationService.initialize();
    setState(() {
      deviceToken = token;
    });
  }



  Future<void> _sendNotificationToDevice(String token) async {
    String title = _titleController.text.trim();
    String body = _bodyController.text.trim();

    if (title.isEmpty || body.isEmpty) {
      _showSnackBar('Please enter title and body', isError: true);
      return;
    }

    setState(() => _isSending = true);

    try {
      await _notificationService.sendNotification(token, title, body);
      _addToHistory(title, body, 1, 0);
      _showSnackBar('Notification sent successfully!', isError: false);
      _clearFields();
    } catch (e) {
      _showSnackBar('Failed to send: $e', isError: true);
    } finally {
      setState(() => _isSending = false);
    }
  }

  Future<void> _sendNotificationToAllDevices() async {
    String title = _titleController.text.trim();
    String body = _bodyController.text.trim();

    if (title.isEmpty || body.isEmpty) {
      _showSnackBar('Please enter title and body', isError: true);
      return;
    }

    setState(() => _isSending = true);

    final result = await _notificationService.sendNotificationToMultiple(
      targetDeviceTokens,
      title,
      body,
    );

    _addToHistory(title, body, result.successCount, result.failedCount);
    _showSnackBar(
      'Sent to ${result.successCount} devices. Failed: ${result.failedCount}',
      isError: result.failedCount > 0,
    );
    _clearFields();
    setState(() => _isSending = false);
  }

  void _addToHistory(String title, String body, int success, int failed) {
    setState(() {
      _notificationHistory.insert(
        0,
        NotificationLog(
          title: title,
          body: body,
          timestamp: DateTime.now(),
          successCount: success,
          failedCount: failed,
        ),
      );
    });
  }

  void _clearFields() {
    _titleController.clear();
    _bodyController.clear();
    setState(() => selectedDeviceToken = null);
  }

  void _useTemplate(NotificationTemplate template) {
    _titleController.text = template.title;
    _bodyController.text = template.body;
    _tabController.animateTo(0);
    _showSnackBar('Template applied', isError: false);
  }

  void _showSnackBar(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? Colors.red[700] : Colors.green[700],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Push Notification Manager'),
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.create), text: 'Compose'),
            Tab(icon: Icon(Icons.temple_buddhist), text: 'Templates'),
            Tab(icon: Icon(Icons.history), text: 'History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ComposeTab(
            titleController: _titleController,
            bodyController: _bodyController,
            targetDeviceTokens: targetDeviceTokens,
            selectedDeviceToken: selectedDeviceToken,
            isSending: _isSending,
            onDeviceSelected: (token) {
              setState(() => selectedDeviceToken = token);
            },
            onSendToDevice: _sendNotificationToDevice,
            onSendToAll: _sendNotificationToAllDevices,
          ),
          TemplatesTab(
            onTemplateSelected: _useTemplate,
          ),
          HistoryTab(
            notificationHistory: _notificationHistory,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _tabController.dispose();
    _notificationService.dispose();
    super.dispose();
  }
}
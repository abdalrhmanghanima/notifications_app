import 'package:flutter/material.dart';

class NotificationTemplate {
  final IconData icon;
  final Color color;
  final String category;
  final String title;
  final String body;

  NotificationTemplate({
    required this.icon,
    required this.color,
    required this.category,
    required this.title,
    required this.body,
  });

 static final List<NotificationTemplate>  templates = [
    NotificationTemplate(
      icon: Icons.local_shipping,
      color: Colors.blue,
      category: 'Delivery',
      title: 'Package Delivered',
      body: 'Your package has been delivered to your doorstep.',
    ),
    NotificationTemplate(
      icon: Icons.discount,
      color: Colors.orange,
      category: 'Promotion',
      title: 'Flash Sale! 50% Off',
      body: 'Limited time offer. Shop now and save big!',
    ),
    NotificationTemplate(
      icon: Icons.message,
      color: Colors.green,
      category: 'Message',
      title: 'New Message',
      body: 'You have a new message from your friend.',
    ),
    NotificationTemplate(
      icon: Icons.event,
      color: Colors.purple,
      category: 'Reminder',
      title: 'Meeting in 15 minutes',
      body: 'Don\'t forget your team meeting at 3:00 PM.',
    ),
    NotificationTemplate(
      icon: Icons.payment,
      color: Colors.teal,
      category: 'Payment',
      title: 'Payment Successful',
      body: 'Your payment of \$49.99 has been processed.',
    ),
    NotificationTemplate(
      icon: Icons.security,
      color: Colors.red,
      category: 'Security',
      title: 'Security Alert',
      body: 'New login detected from unknown device.',
    ),
  ];

}
import 'package:flutter/material.dart';

import '../models/notification_templete.dart';

class TemplatesTab extends StatelessWidget {
  final Function(NotificationTemplate) onTemplateSelected;

  const TemplatesTab({
    super.key,
    required this.onTemplateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: NotificationTemplate.templates.length,
      itemBuilder: (context, index) {
        final template = NotificationTemplate.templates[index];
        return _TemplateCard(
          template: template,
          onTap: () => onTemplateSelected(template),
        );
      },
    );
  }
}

class _TemplateCard extends StatelessWidget {
  final NotificationTemplate template;
  final VoidCallback onTap;

  const _TemplateCard({
    required this.template,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIconHeader(),
            _buildContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildIconHeader() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: template.color.withValues(alpha: 0.1),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Center(
        child: Icon(template.icon, size: 40, color: template.color),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCategoryBadge(),
          const SizedBox(height: 8),
          _buildTitle(),
          const SizedBox(height: 4),
          _buildBody(),
        ],
      ),
    );
  }

  Widget _buildCategoryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: template.color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        template.category,
        style: TextStyle(
          fontSize: 10,
          color: template.color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      template.title,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildBody() {
    return Text(
      template.body,
      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
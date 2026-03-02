import 'package:flutter/material.dart';

class ComposeTab extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController bodyController;
  final List<String> targetDeviceTokens;
  final String? selectedDeviceToken;
  final bool isSending;
  final Function(String?) onDeviceSelected;
  final Function(String) onSendToDevice;
  final VoidCallback onSendToAll;

  const ComposeTab({
    super.key,
    required this.titleController,
    required this.bodyController,
    required this.targetDeviceTokens,
    required this.selectedDeviceToken,
    required this.isSending,
    required this.onDeviceSelected,
    required this.onSendToDevice,
    required this.onSendToAll,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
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
            const Text(
              'Compose Notification',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildTitleField(),
            const SizedBox(height: 16),
            _buildBodyField(),
            const SizedBox(height: 20),
            _buildDeviceSelector(),
            const SizedBox(height: 20),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleField() {
    return TextField(
      controller: titleController,
      decoration: InputDecoration(
        labelText: 'Title',
        hintText: 'Enter notification title',
        prefixIcon: const Icon(Icons.title),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }

  Widget _buildBodyField() {
    return TextField(
      controller: bodyController,
      decoration: InputDecoration(
        labelText: 'Message',
        hintText: 'Enter notification message',
        prefixIcon: const Icon(Icons.message),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      maxLines: 4,
    );
  }

  Widget _buildDeviceSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.blue.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.devices, size: 20, color: Colors.blue),
              SizedBox(width: 8),
              Text(
                'Select Target Device',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: selectedDeviceToken,
            decoration: InputDecoration(
              labelText: 'Device',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            items: targetDeviceTokens.asMap().entries.map((entry) {
              int idx = entry.key;
              String token = entry.value;
              return DropdownMenuItem<String>(
                value: token,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors
                          .primaries[idx % Colors.primaries.length]
                          .withValues(alpha: 0.2),
                      child: Text(
                        '${idx + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.primaries[idx % Colors.primaries.length],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text('Device ${idx + 1}'),
                  ],
                ),
              );
            }).toList(),
            onChanged: onDeviceSelected,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: (isSending || selectedDeviceToken == null)
                ? null
                : () => onSendToDevice(selectedDeviceToken!),
            icon: isSending
                ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
                : const Icon(Icons.send),
            label: const Text('Send to Selected'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: isSending ? null : onSendToAll,
            icon: const Icon(Icons.send_to_mobile),
            label: const Text('Send to All'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../services/storage_service.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  final NotificationService _notificationService = NotificationService();
  
  bool _morningNotificationsEnabled = true;
  bool _eveningNotificationsEnabled = true;
  List<Map<String, dynamic>> _pendingNotifications = [];

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadPendingNotifications();
  }

  Future<void> _loadSettings() async {
    final morningEnabled = await StorageService.getNotificationSetting('morning_notifications', true);
    final eveningEnabled = await StorageService.getNotificationSetting('evening_notifications', true);
    
    setState(() {
      _morningNotificationsEnabled = morningEnabled;
      _eveningNotificationsEnabled = eveningEnabled;
    });
  }

  Future<void> _loadPendingNotifications() async {
    final notifications = await _notificationService.getPendingNotifications();
    setState(() {
      _pendingNotifications = notifications.map((notification) => {
        'id': notification.id,
        'title': notification.title,
        'body': notification.body,
      }).toList();
    });
  }

  Future<void> _toggleMorningNotifications(bool value) async {
    setState(() {
      _morningNotificationsEnabled = value;
    });
    
    await StorageService.saveNotificationSetting('morning_notifications', value);
    
    if (value) {
      await _notificationService.scheduleMorningNotifications();
      _showSnackBar('Notificaciones matutinas activadas');
    } else {
      // Cancel morning notifications (IDs 1, 2, 3)
      for (int i = 1; i <= 3; i++) {
        await _notificationService.cancelNotification(i);
      }
      _showSnackBar('Notificaciones matutinas desactivadas');
    }
    
    _loadPendingNotifications();
  }

  Future<void> _toggleEveningNotifications(bool value) async {
    setState(() {
      _eveningNotificationsEnabled = value;
    });
    
    await StorageService.saveNotificationSetting('evening_notifications', value);
    
    if (value) {
      await _notificationService.scheduleEveningNotifications();
      _showSnackBar('Notificaciones vespertinas activadas');
    } else {
      // Cancel evening notifications (IDs 4, 5, 6)
      for (int i = 4; i <= 6; i++) {
        await _notificationService.cancelNotification(i);
      }
      _showSnackBar('Notificaciones vespertinas desactivadas');
    }
    
    _loadPendingNotifications();
  }

  Future<void> _scheduleAllNotifications() async {
    await _notificationService.scheduleMorningNotifications();
    await _notificationService.scheduleEveningNotifications();
    _showSnackBar('Todas las notificaciones han sido programadas');
    _loadPendingNotifications();
  }

  Future<void> _cancelAllNotifications() async {
    await _notificationService.cancelAllNotifications();
    _showSnackBar('Todas las notificaciones han sido canceladas');
    _loadPendingNotifications();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración de Notificaciones'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Notificaciones Matutinas (7:00 AM)',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '• Tareas diarias creadas\n'
                      '• Tareas semanales creadas (lunes)\n'
                      '• Tareas mensuales creadas (primer día del mes)',
                      style: TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Activar notificaciones matutinas'),
                      value: _morningNotificationsEnabled,
                      onChanged: _toggleMorningNotifications,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Notificaciones Vespertinas (6:00 PM)',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '• Tareas diarias pendientes\n'
                      '• Tareas semanales pendientes (sábados)\n'
                      '• Tareas mensuales pendientes (28 de cada mes)',
                      style: TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Activar notificaciones vespertinas'),
                      value: _eveningNotificationsEnabled,
                      onChanged: _toggleEveningNotifications,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Acciones',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _scheduleAllNotifications,
                            icon: const Icon(Icons.schedule),
                            label: const Text('Programar Todas'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _cancelAllNotifications,
                            icon: const Icon(Icons.cancel),
                            label: const Text('Cancelar Todas'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Notificaciones Programadas (${_pendingNotifications.length})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_pendingNotifications.isEmpty)
                      const Text(
                        'No hay notificaciones programadas actualmente.',
                        style: TextStyle(fontStyle: FontStyle.italic),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _pendingNotifications.length,
                        itemBuilder: (context, index) {
                          final notification = _pendingNotifications[index];
                          return ListTile(
                            leading: const Icon(Icons.notifications),
                            title: Text(notification['title'] ?? ''),
                            subtitle: Text(notification['body'] ?? ''),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () async {
                                await _notificationService.cancelNotification(notification['id']);
                                _loadPendingNotifications();
                                _showSnackBar('Notificación cancelada');
                              },
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    // Initialize timezone
    tz.initializeTimeZones();

    // Android settings
    const AndroidInitializationSettings androidSettings = 
        AndroidInitializationSettings('@mipmap/launcher_icon');

    // iOS settings
    const DarwinInitializationSettings iosSettings = 
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    // Initialize settings
    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    // Initialize the plugin
    await _notifications.initialize(initSettings);

    // Request permissions
    await _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
  }

  Future<void> scheduleMorningNotifications() async {
    // Daily notification at 7:00 AM
    await _scheduleDailyNotification(
      id: 1,
      title: 'Tareas Diarias Creadas',
      body: 'Se han creado tus tareas diarias predeterminadas. ¡Revisa tu lista!',
      hour: 7,
      minute: 0,
    );

    // Weekly notification on Mondays at 7:00 AM
    await _scheduleWeeklyNotification(
      id: 2,
      title: 'Tareas Semanales Creadas',
      body: 'Se han creado tus tareas semanales predeterminadas. ¡Planifica tu semana!',
      hour: 7,
      minute: 0,
      weekday: DateTime.monday,
    );

    // Monthly notification on the first day of each month at 7:00 AM
    await _scheduleMonthlyNotification(
      id: 3,
      title: 'Tareas Mensuales Creadas',
      body: 'Se han creado tus tareas mensuales predeterminadas. ¡Comienza el mes organizado!',
      hour: 7,
      minute: 0,
      day: 1,
    );
  }

  Future<void> scheduleEveningNotifications() async {
    // Daily notification at 6:00 PM for pending tasks
    await _scheduleDailyNotification(
      id: 4,
      title: 'Tareas Pendientes',
      body: 'Tienes tareas diarias pendientes que terminan hoy. ¡No las olvides!',
      hour: 18,
      minute: 0,
    );

    // Weekly notification on Saturdays at 6:00 PM for pending tasks
    await _scheduleWeeklyNotification(
      id: 5,
      title: 'Tareas Semanales Pendientes',
      body: 'Tienes tareas semanales pendientes que terminan mañana. ¡Revisa tu lista!',
      hour: 18,
      minute: 0,
      weekday: DateTime.saturday,
    );

    // Monthly notification on the 28th of each month at 6:00 PM for pending tasks
    await _scheduleMonthlyNotification(
      id: 6,
      title: 'Tareas Mensuales Pendientes',
      body: 'Tienes tareas mensuales pendientes que terminan pronto. ¡No las dejes para el último momento!',
      hour: 18,
      minute: 0,
      day: 28,
    );
  }

  Future<void> _scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    final now = DateTime.now();
    var scheduledDate = DateTime(now.year, now.month, now.day, hour, minute);
    
    // If the time has already passed today, schedule for tomorrow
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_notifications',
          'Notificaciones de Tareas',
          channelDescription: 'Notificaciones para recordar tareas diarias, semanales y mensuales',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/launcher_icon',
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> _scheduleWeeklyNotification({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required int weekday,
  }) async {
    final now = DateTime.now();
    var scheduledDate = _nextInstanceOfWeekday(weekday, hour, minute);
    
    // If the time has already passed this week, schedule for next week
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 7));
    }

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_notifications',
          'Notificaciones de Tareas',
          channelDescription: 'Notificaciones para recordar tareas diarias, semanales y mensuales',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/launcher_icon',
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  Future<void> _scheduleMonthlyNotification({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required int day,
  }) async {
    final now = DateTime.now();
    var scheduledDate = _nextInstanceOfMonthDay(day, hour, minute);
    
    // If the time has already passed this month, schedule for next month
    if (scheduledDate.isBefore(now)) {
      scheduledDate = _nextMonth(scheduledDate);
    }

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_notifications',
          'Notificaciones de Tareas',
          channelDescription: 'Notificaciones para recordar tareas diarias, semanales y mensuales',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/launcher_icon',
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
    );
  }

  DateTime _nextInstanceOfWeekday(int weekday, int hour, int minute) {
    final now = DateTime.now();
    var scheduledDate = DateTime(now.year, now.month, now.day, hour, minute);
    
    while (scheduledDate.weekday != weekday) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    
    return scheduledDate;
  }

  DateTime _nextInstanceOfMonthDay(int day, int hour, int minute) {
    final now = DateTime.now();
    var scheduledDate = DateTime(now.year, now.month, day, hour, minute);
    
    // If the day has already passed this month, move to next month
    if (scheduledDate.isBefore(now)) {
      scheduledDate = _nextMonth(scheduledDate);
    }
    
    return scheduledDate;
  }

  DateTime _nextMonth(DateTime date) {
    if (date.month == 12) {
      return DateTime(date.year + 1, 1, date.day, date.hour, date.minute);
    } else {
      return DateTime(date.year, date.month + 1, date.day, date.hour, date.minute);
    }
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }
} 
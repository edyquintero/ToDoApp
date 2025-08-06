# Mis Tareas - Aplicación Flutter

Una aplicación de gestión de tareas moderna y completa desarrollada en Flutter con una arquitectura modular y profesional.

## 🏗️ Estructura del Proyecto

El proyecto ha sido reorganizado siguiendo las mejores prácticas de desarrollo Flutter con una arquitectura modular:

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── models/                      # Modelos de datos
│   ├── enums.dart              # Enumeraciones (TaskCategory, TaskStatus)
│   ├── todo.dart               # Modelo de tarea individual
│   └── default_task.dart       # Modelo de tarea por defecto
├── services/                    # Servicios y lógica de negocio
│   ├── storage_service.dart    # Servicio de almacenamiento local
│   └── task_service.dart       # Servicio de gestión de tareas
├── utils/                       # Utilidades y helpers
│   ├── category_utils.dart     # Utilidades para categorías
│   └── date_utils.dart         # Utilidades para fechas
├── widgets/                     # Widgets reutilizables
│   ├── progress_card.dart      # Tarjeta de progreso
│   ├── todo_item.dart          # Item de tarea individual
│   └── category_selector.dart  # Selector de categorías
├── screens/                     # Pantallas de la aplicación
│   ├── home_screen.dart        # Pantalla principal
│   ├── settings_screen.dart    # Pantalla de configuración
│   ├── default_tasks_screen.dart # Gestión de tareas por defecto
│   ├── history_screen.dart     # Historial de tareas
│   ├── stats_screen.dart       # Estadísticas generales
│   └── monthly_report_screen.dart # Reporte mensual
└── dialogs/                     # Diálogos y modales
    └── add_task_dialog.dart    # Diálogo para agregar tareas
```

## 📱 Características

### Funcionalidades Principales
- ✅ Gestión de tareas por categorías (Diarias, Semanales, Mensuales, Futuras)
- ✅ Tareas por defecto que se generan automáticamente
- ✅ Sistema de estados (Pendiente, Completada, No Completada)
- ✅ Persistencia de datos con SharedPreferences
- ✅ Estadísticas detalladas y reportes
- ✅ Historial completo con filtros por tiempo
- ✅ **Sistema de notificaciones push locales**
- ✅ **Modo oscuro/claro con tema del sistema**
- ✅ **Configuración de tema personalizable**

### Características Técnicas
- 🎨 Material Design 3 con tema personalizado
- 📊 Animaciones fluidas y transiciones
- 🔄 Gestión de estado eficiente
- 📱 Diseño responsive y adaptativo
- 🗂️ Arquitectura modular y escalable

## 🚀 Cómo Usar

### Instalación
1. Clona el repositorio
2. Ejecuta `flutter pub get` para instalar dependencias
3. Ejecuta `flutter run` para iniciar la aplicación

### Dependencias
```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.2.2
  flutter_local_notifications: ^17.2.2
  timezone: ^0.9.4
```

## 🏛️ Arquitectura

### Modelos (models/)
- **enums.dart**: Define las enumeraciones `TaskCategory` y `TaskStatus`
- **todo.dart**: Modelo principal de tarea con métodos de serialización
- **default_task.dart**: Modelo para tareas por defecto

### Servicios (services/)
- **storage_service.dart**: Maneja el almacenamiento local con SharedPreferences
- **task_service.dart**: Contiene la lógica de negocio para gestión de tareas
- **notification_service.dart**: Gestiona las notificaciones push locales
- **theme_service.dart**: Maneja la configuración de temas (claro/oscuro)

### Utilidades (utils/)
- **category_utils.dart**: Funciones para manejar categorías, colores e iconos
- **date_utils.dart**: Utilidades para formateo y manipulación de fechas

### Widgets (widgets/)
- **progress_card.dart**: Widget reutilizable para mostrar progreso
- **todo_item.dart**: Widget para mostrar items de tarea individuales
- **category_selector.dart**: Selector de categorías en la parte inferior

### Pantallas (screens/)
- **home_screen.dart**: Pantalla principal con lista de tareas
- **settings_screen.dart**: Menú de configuración
- **default_tasks_screen.dart**: Gestión de tareas por defecto
- **history_screen.dart**: Historial con filtros por tiempo
- **stats_screen.dart**: Estadísticas generales
- **monthly_report_screen.dart**: Reporte mensual detallado
- **notification_settings_screen.dart**: Configuración de notificaciones
- **theme_settings_screen.dart**: Configuración de tema (claro/oscuro)

## 🔧 Mejoras Implementadas

### Antes (Archivo Único)
- ❌ 2,674 líneas en un solo archivo
- ❌ Difícil mantenimiento
- ❌ Código duplicado
- ❌ Poca reutilización

### Después (Arquitectura Modular)
- ✅ Código organizado en 18 archivos
- ✅ Separación clara de responsabilidades
- ✅ Widgets reutilizables
- ✅ Fácil mantenimiento y escalabilidad
- ✅ Mejor legibilidad del código

## 📊 Estadísticas del Refactor

- **Archivos creados**: 18
- **Líneas de código**: ~1,500 (reducidas de 2,674)
- **Carpetas organizadas**: 6
- **Widgets reutilizables**: 3
- **Servicios separados**: 2
- **Utilidades**: 2

## 🎯 Beneficios de la Nueva Estructura

1. **Mantenibilidad**: Código más fácil de mantener y actualizar
2. **Escalabilidad**: Fácil agregar nuevas características
3. **Reutilización**: Widgets y servicios reutilizables
4. **Legibilidad**: Código más limpio y organizado
5. **Testing**: Más fácil escribir pruebas unitarias
6. **Colaboración**: Múltiples desarrolladores pueden trabajar en paralelo

## 🔔 Sistema de Notificaciones

### Notificaciones Matutinas (7:00 AM)
- **Tareas Diarias**: Notificación cuando se crean las tareas diarias predeterminadas
- **Tareas Semanales**: Notificación los lunes cuando se crean las tareas semanales predeterminadas  
- **Tareas Mensuales**: Notificación el primer día de cada mes cuando se crean las tareas mensuales predeterminadas

### Notificaciones Vespertinas (6:00 PM)
- **Tareas Diarias Pendientes**: Recordatorio de tareas diarias que aún no se han completado
- **Tareas Semanales Pendientes**: Recordatorio los sábados de tareas semanales pendientes
- **Tareas Mensuales Pendientes**: Recordatorio el día 28 de cada mes de tareas mensuales pendientes

### Características
- ✅ **Notificaciones push locales** programadas automáticamente
- ✅ Configuración personalizable desde la aplicación
- ✅ Gestión individual de cada notificación
- ✅ Persistencia de preferencias de usuario

## 🌙 Modo Oscuro

### Características del Tema
- ✅ **Tres modos disponibles**: Claro, Oscuro, Sistema
- ✅ **Tema del sistema**: Se adapta automáticamente a la configuración del dispositivo
- ✅ **Persistencia**: Las preferencias se guardan localmente
- ✅ **Vista previa**: Muestra cómo se verá cada tema antes de aplicarlo
- ✅ **Transición suave**: Cambio de tema sin reiniciar la aplicación

### Configuración
- Accede a **Configuración → Tema**
- Selecciona entre Claro, Oscuro o Sistema
- La aplicación se adapta inmediatamente al tema seleccionado

## 🔮 Próximos Pasos

- [ ] Implementar pruebas unitarias
- [ ] Agregar sincronización en la nube
- [ ] Crear widgets adicionales reutilizables
- [ ] Implementar backup y restauración de datos

---

**Desarrollado con ❤️ usando Flutter**

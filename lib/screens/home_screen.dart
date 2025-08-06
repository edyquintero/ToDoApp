import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/default_task.dart';
import '../models/enums.dart';
import '../services/storage_service.dart';
import '../services/task_service.dart';
import '../utils/category_utils.dart';
import '../widgets/progress_card.dart';
import '../widgets/todo_item.dart';
import '../widgets/category_selector.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  List<Todo> _todos = [];
  List<DefaultTask> _defaultTasks = [];
  final TextEditingController _textController = TextEditingController();
  TaskCategory _selectedCategory = TaskCategory.daily;
  late AnimationController _listAnimationController;
  late AnimationController _fabAnimationController;
  late Animation<double> _fabScaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadData();
  }

  void _initializeAnimations() {
    _listAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _fabScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _fabAnimationController,
      curve: Curves.easeInOut,
    ));

    _listAnimationController.forward();
  }

  @override
  void dispose() {
    _textController.dispose();
    _listAnimationController.dispose();
    _fabAnimationController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final data = await TaskService.loadInitialData();
    setState(() {
      _todos = data['todos'];
      _defaultTasks = data['defaultTasks'];
    });
  }

  void _addTodo() {
    if (_textController.text.trim().isNotEmpty) {
      final newTodo = TaskService.createTodo(_textController.text, _selectedCategory);
      setState(() {
        _todos.insert(0, newTodo);
      });
      _textController.clear();
      StorageService.saveTodos(_todos);
      _fabAnimationController.forward().then((_) {
        _fabAnimationController.reverse();
      });
    }
  }

  void _toggleTodo(String id) {
    setState(() {
      final todoIndex = _todos.indexWhere((todo) => todo.id == id);
      if (todoIndex != -1) {
        TaskService.toggleTodoStatus(_todos[todoIndex]);
      }
    });
    StorageService.saveTodos(_todos);
  }

  void _deleteTodo(String id) {
    setState(() {
      _todos.removeWhere((todo) => todo.id == id);
    });
    StorageService.saveTodos(_todos);
  }

  void _changeCategory(TaskCategory category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  List<Todo> _getCurrentTodos() {
    return TaskService.getTodosByCategory(_todos, _selectedCategory);
  }

  @override
  Widget build(BuildContext context) {
    final currentTodos = _getCurrentTodos();
    final stats = TaskService.getTaskStats(currentTodos, null);
    final completedCount = stats['completed']!;
    final totalCount = stats['total']!;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          'Mis Tareas',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        actions: [
          IconButton(
            onPressed: () => _showSettingsDialog(context),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          ProgressCard(
            category: _selectedCategory,
            completedCount: completedCount,
            totalCount: totalCount,
            onTap: () => _showStatsDialog(context),
          ),

          // Todo list
          Expanded(
            child: currentTodos.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CategoryUtils.getCategoryIcon(_selectedCategory),
                          size: 80,
                          color: CategoryUtils.getCategoryColor(_selectedCategory).withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No hay tareas ${CategoryUtils.getCategoryTitle(_selectedCategory).split(' ')[1].toLowerCase()}',
                          style: TextStyle(
                            fontSize: 18,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Agrega tu primera tarea',
                          style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.4),
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: currentTodos.length,
                    itemBuilder: (context, index) {
                      final todo = currentTodos[index];
                      return AnimatedBuilder(
                        animation: _listAnimationController,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(
                              0,
                              (1 - _listAnimationController.value) * 50,
                            ),
                            child: Opacity(
                              opacity: _listAnimationController.value,
                              child: TodoItem(
                                todo: todo,
                                onToggle: () => _toggleTodo(todo.id),
                                onDelete: () => _deleteTodo(todo.id),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),

          // Add todo input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      hintText: 'Agregar nueva tarea ${CategoryUtils.getCategoryTitle(_selectedCategory).split(' ')[1].toLowerCase()}...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Theme.of(context).colorScheme.surfaceVariant,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 12),
                ScaleTransition(
                  scale: _fabScaleAnimation,
                  child: FloatingActionButton(
                    onPressed: _addTodo,
                    backgroundColor: CategoryUtils.getCategoryColor(_selectedCategory),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    child: const Icon(Icons.add),
                  ),
                ),
              ],
            ),
          ),

          // Bottom navigation bar
          CategorySelector(
            selectedCategory: _selectedCategory,
            onCategoryChanged: _changeCategory,
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SettingsScreen(
          todos: _todos,
          defaultTasks: _defaultTasks,
        ),
      ),
    );
  }

  void _showStatsDialog(BuildContext context) {
    final stats = TaskService.getTaskStats(_getCurrentTodos(), _selectedCategory);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Estadísticas ${CategoryUtils.getCategoryTitle(_selectedCategory).split(' ')[1]}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatItem('Total de tareas', stats['total'].toString()),
            _buildStatItem('Completadas', stats['completed'].toString()),
            _buildStatItem('Pendientes', stats['pending'].toString()),
            _buildStatItem('No completadas', stats['notCompleted'].toString()),
            _buildStatItem('Por defecto', stats['default'].toString()),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: stats['total']! > 0 
                  ? stats['completed']! / stats['total']!
                  : 0,
              backgroundColor: CategoryUtils.getCategoryColor(_selectedCategory).withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(CategoryUtils.getCategoryColor(_selectedCategory)),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
} 
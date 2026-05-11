import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/util/custome_snack.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

import '../models/quote_model.dart';
import '../models/task_model.dart';
import '../services/auth_service.dart';
import '../services/quote_service.dart';
import '../services/task_service.dart';
import '../widgets/empty_state.dart';
import '../widgets/quote_card.dart';
import '../widgets/task_tile.dart';
import 'task_form_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({
    super.key,
    required this.user,
    required this.authService,
    required this.taskService,
    required this.quoteService,
  });

  final User user;
  final AuthService authService;
  final TaskService taskService;
  final QuoteService quoteService;

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  late Future<QuoteModel> _quoteFuture;

  @override
  void initState() {
    super.initState();
    _quoteFuture = widget.quoteService.fetchRandomQuote();
  }

  void _refreshQuote() {
    setState(() {
      _quoteFuture = widget.quoteService.fetchRandomQuote();
    });
  }

  Future<void> _openTaskForm([TaskModel? task]) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TaskFormScreen(
          uid: widget.user.uid,
          taskService: widget.taskService,
          initialTask: task,
        ),
      ),
    );
  }

  Future<void> _toggleTask(TaskModel task, bool? value) async {
    final nextStatus = value == true
        ? TaskStatus.completed
        : TaskStatus.pending;
    try {
      await widget.taskService.updateTaskStatus(
        uid: widget.user.uid,
        task: task,
        status: nextStatus,
      );
      showTopSnackBar(
  Overlay.of(context),

  const CustomSnackBar.success(
    message: 'Task updated',

  
  ),
);
    } catch (error) {
      _showError('Could not update task status.');
    }
  }

  Future<void> _confirmDelete(TaskModel task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete task?'),
          content: Text('This will remove "${task.title}".'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    try {
      await widget.taskService.deleteTask(
        uid: widget.user.uid,
        taskId: task.id,
      );
    } catch (error) {
      _showError('Could not delete task.');
    }
  }

  Future<void> _logout() async {
    try {
      await widget.authService.signOut();
      showTopSnackBar(
  Overlay.of(context),

  const CustomSnackBar.success(
    message: 'Logged out successfully',

   
  ),
);
    } catch (error) {
      _showError('Could not log out. Try again.');
    }
  }

void _showError(String message) {
  if (!mounted) {
    return;
  }

  showTopSnackBar(
    Overlay.of(context),

    CustomSnackBar.error(
      message: message,

     
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFFF8F8F8),

  appBar: AppBar(
    backgroundColor: const Color(0xFFF8F8F8),
    elevation: 0,
    centerTitle: false,

    title: Text(
      'My Tasks',
      style: GoogleFonts.beVietnamPro(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        color: const Color(0xFF261C12),
      ),
    ),

    actions: [
      Padding(
        padding: const EdgeInsets.only(
          right: 16,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(16),
          ),
          child: IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(
              Icons.logout,
              color: Color(0xFFD5715B),
            ),
          ),
        ),
      ),
    ],
  ),

  body: SafeArea(
    child: LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding =
            constraints.maxWidth > 720
                ? 32.0
                : 20.0;

        return Center(
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(
              maxWidth: 780,
            ),

            child: Padding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                12,
                horizontalPadding,
                0,
              ),

              child: Column(
                children: [

                  /// QUOTE CARD
                  FutureBuilder<QuoteModel>(
                    future: _quoteFuture,
                    builder:
                        (context, snapshot) {
                      return ClipRRect(
                        borderRadius:
                            BorderRadius.circular(
                          28,
                        ),
                        child: Material(
                          color: Colors.white,
                          child: Padding(
                            padding:
                                const EdgeInsets.all(
                              4,
                            ),
                            child: QuoteCard(
                              snapshot:
                                  snapshot,
                              onRefresh:
                                  _refreshQuote,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 22),

                  /// TASK LIST
                  Expanded(
                    child:
                        StreamBuilder<
                            List<TaskModel>>(
                      stream: widget
                          .taskService
                          .watchTasks(
                        widget.user.uid,
                      ),

                      builder:
                          (context, snapshot) {
                        if (snapshot
                                .connectionState ==
                            ConnectionState
                                .waiting) {
                          return const Center(
                            child:
                                CircularProgressIndicator(
                              color: Color(
                                0xFFD5715B,
                              ),
                            ),
                          );
                        }

                        if (snapshot
                            .hasError) {
                          return const EmptyState(
                            icon: Icons
                                .error_outline,
                            title:
                                'Tasks unavailable',
                            message:
                                'Check Firestore access and try again.',
                          );
                        }

                        final tasks =
                            snapshot.data ??
                                const <
                                    TaskModel>[];

                        if (tasks
                            .isEmpty) {
                          return const EmptyState(
                            icon: Icons
                                .playlist_add_check_circle_outlined,
                            title:
                                'No tasks yet',
                            message:
                                'Tap + to add your first task.',
                          );
                        }

                        return ListView.separated(
                          padding:
                              const EdgeInsets.only(
                            bottom: 120,
                          ),

                          itemCount:
                              tasks.length,

                          separatorBuilder:
                              (_, _) =>
                                  const SizedBox(
                            height: 14,
                          ),

                          itemBuilder:
                              (context,
                                  index) {
                            final task =
                                tasks[index];

                            return Container(
                              decoration:
                                  BoxDecoration(
                                color:
                                    Colors
                                        .white,

                                borderRadius:
                                    BorderRadius.circular(
                                  24,
                                ),

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors
                                        .black
                                        .withOpacity(
                                      .03,
                                    ),
                                    blurRadius:
                                        12,
                                    offset:
                                        const Offset(
                                      0,
                                      4,
                                    ),
                                  ),
                                ],
                              ),

                              child:
                                  TaskTile(
                                task: task,
                                onChanged:
                                    (
                                      value,
                                    ) =>
                                        _toggleTask(
                                  task,
                                  value,
                                ),
                                onEdit:
                                    () =>
                                        _openTaskForm(
                                  task,
                                ),
                                onDelete:
                                    () =>
                                        _confirmDelete(
                                  task,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  ),

  floatingActionButton:
      FloatingActionButton.extended(
    backgroundColor:
        const Color(0xFFD5715B),

    elevation: 0,

    shape: RoundedRectangleBorder(
      borderRadius:
          BorderRadius.circular(22),
    ),

    onPressed: () => _openTaskForm(),

    icon: const Icon(
      Icons.add,
      color: Colors.white,
    ),

    label: Text(
      'Add task',
      style: GoogleFonts.beVietnamPro(
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
  ),
);
  /*   return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth > 720 ? 32.0 : 16.0;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 780),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    12,
                    horizontalPadding,
                    0,
                  ),
                  child: Column(
                    children: [
                      FutureBuilder<QuoteModel>(
                        future: _quoteFuture,
                        builder: (context, snapshot) {
                          return QuoteCard(
                            snapshot: snapshot,
                            onRefresh: _refreshQuote,
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: StreamBuilder<List<TaskModel>>(
                          stream: widget.taskService.watchTasks(
                            widget.user.uid,
                          ),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (snapshot.hasError) {
                              return const EmptyState(
                                icon: Icons.error_outline,
                                title: 'Tasks unavailable',
                                message:
                                    'Check Firestore access and try again.',
                              );
                            }

                            final tasks = snapshot.data ?? const <TaskModel>[];
                            if (tasks.isEmpty) {
                              return const EmptyState(
                                icon: Icons.playlist_add_check_circle_outlined,
                                title: 'No tasks yet',
                                message: 'Tap + to add your first task.',
                              );
                            }

                            return ListView.separated(
                              padding: const EdgeInsets.only(bottom: 96),
                              itemCount: tasks.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final task = tasks[index];
                                return TaskTile(
                                  task: task,
                                  onChanged: (value) =>
                                      _toggleTask(task, value),
                                  onEdit: () => _openTaskForm(task),
                                  onDelete: () => _confirmDelete(task),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openTaskForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add task'),
      ),
    ); */
  }
}

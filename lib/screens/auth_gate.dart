import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/quote_service.dart';
import '../services/task_service.dart';
import '../widgets/empty_state.dart';
import 'login_screen.dart';
import 'task_list_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final AuthService _authService;
  late final TaskService _taskService;
  late final QuoteService _quoteService;

  @override
  void initState() {
    super.initState();
    _authService = AuthService();
    _taskService = TaskService();
    _quoteService = QuoteService();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authService.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: EmptyState(
              icon: Icons.error_outline,
              title: 'Session unavailable',
              message: 'Restart the app and try again.',
            ),
          );
        }

        final user = snapshot.data;
        if (user == null) {
          return LoginScreen(authService: _authService);
        }

        return TaskListScreen(
          user: user,
          authService: _authService,
          taskService: _taskService,
          quoteService: _quoteService,
        );
      },
    );
  }
}

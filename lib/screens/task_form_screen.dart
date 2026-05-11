import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../models/task_model.dart';
import '../services/task_service.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_action_button.dart';

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({
    super.key,
    required this.uid,
    required this.taskService,
    this.initialTask,
  });

  final String uid;
  final TaskService taskService;
  final TaskModel? initialTask;

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  late DateTime _selectedDate;
  bool _isSaving = false;

  bool get _isEditing => widget.initialTask != null;

  @override
  void initState() {
    super.initState();
    final task = widget.initialTask;
    _titleController.text = task?.title ?? '';
    _descriptionController.text = task?.description ?? '';
    _selectedDate = task?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _saveTask() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isSaving = true);
    try {
      if (_isEditing) {
        final updatedTask = widget.initialTask!.copyWith(
          title: _titleController.text,
          description: _descriptionController.text,
          date: _selectedDate,
        );
        await widget.taskService.updateTask(uid: widget.uid, task: updatedTask);
      } else {
        await widget.taskService.addTask(
          uid: widget.uid,
          title: _titleController.text,
          description: _descriptionController.text,
          date: _selectedDate,
        );
      }

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      _showError(_isEditing ? 'Could not update task.' : 'Could not add task.');
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _showError(String message) {
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

@override
Widget build(BuildContext context) {
  final formattedDate =
      DateFormat.yMMMd().format(_selectedDate);

  return Scaffold(
    backgroundColor: const Color(0xFFF8F8F8),

    appBar: AppBar(
      backgroundColor: const Color(0xFFF8F8F8),
      elevation: 0,

      title: Text(
        _isEditing
            ? 'Edit Task'
            : 'Add Task',
        style: GoogleFonts.beVietnamPro(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: const Color(0xFF261C12),
        ),
      ),
    ),

    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),

          child: ConstrainedBox(
            constraints:
                const BoxConstraints(
              maxWidth: 620,
            ),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 18),

                  /// HEADER TEXT
                  Text(
                    _isEditing
                        ? "Update your task"
                        : "Create a new task",

                    style:
                        GoogleFonts.beVietnamPro(
                      fontSize: 18,
                      color: Colors.black45,
                      fontWeight:
                          FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// TITLE
                  AppTextField(
                    controller:
                        _titleController,

                    label: 'Task Title',

                    icon: Icons.title,

                    textInputAction:
                        TextInputAction.next,

                    validator:
                        _validateTitle,
                  ),

                  const SizedBox(height: 22),

                  /// DESCRIPTION
                  AppTextField(
                    controller:
                        _descriptionController,

                    label: 'Description',

                    icon:
                        Icons.notes_outlined,

                    maxLines: 5,

                    textInputAction:
                        TextInputAction.newline,

                    validator:
                        _validateDescription,
                  ),

                  const SizedBox(height: 22),

                  /// DATE BUTTON
                  GestureDetector(
                    onTap:
                        _isSaving
                            ? null
                            : _pickDate,

                    child: Container(
                      height: 72,

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),

                      decoration:
                          BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                          22,
                        ),

                        border: Border.all(
                          color: Colors
                              .grey
                              .shade400,
                        ),
                      ),

                      child: Row(
                        children: [
                          Icon(
                            Icons
                                .event_outlined,
                            color:
                                Colors.black38,
                          ),

                          const SizedBox(
                              width: 14),

                          Text(
                            formattedDate,

                            style:
                                GoogleFonts.beVietnamPro(
                              fontSize: 17,
                              fontWeight:
                                  FontWeight
                                      .w600,
                              color:
                                  Colors
                                      .black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// SAVE BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 72,

                    child: ElevatedButton(
                      onPressed:
                          _isSaving
                              ? null
                              : _saveTask,

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(
                          0xFFD5715B,
                        ),

                        elevation: 0,

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            28,
                          ),
                        ),
                      ),

                      child: _isSaving
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child:
                                  CircularProgressIndicator(
                                color:
                                    Colors
                                        .white,
                                strokeWidth:
                                    2,
                              ),
                            )
                          : Text(
                              _isEditing
                                  ? 'Save Changes'
                                  : 'Add Task',

                              style:
                                  GoogleFonts.beVietnamPro(
                                fontSize:
                                    22,
                                fontWeight:
                                    FontWeight
                                        .w700,
                                color: Colors
                                    .white,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
  String? _validateTitle(String? value) {
    final title = value?.trim() ?? '';
    if (title.length < 3) {
      return 'Title must be at least 3 characters.';
    }
    return null;
  }

  String? _validateDescription(String? value) {
    final description = value?.trim() ?? '';
    if (description.length < 5) {
      return 'Description must be at least 5 characters.';
    }
    return null;
  }
}

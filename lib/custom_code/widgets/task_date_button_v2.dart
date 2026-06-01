// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

String _fmt(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class TaskDateButtonV2 extends StatefulWidget {
  const TaskDateButtonV2({super.key, this.width, this.height, this.taskId});
  final double? width;
  final double? height;
  final String? taskId;
  @override
  State<TaskDateButtonV2> createState() => _TaskDateButtonV2State();
}

class _TaskDateButtonV2State extends State<TaskDateButtonV2> {
  String _due = '';
  String _msg = '';

  String get _id => widget.taskId ?? '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_id.isEmpty) return;
    try {
      final r = await Supabase.instance.client
          .from('tasks')
          .select('due_date')
          .eq('id', _id)
          .maybeSingle();
      if (!mounted) return;
      setState(() => _due = (r?['due_date'] ?? '').toString());
    } catch (_) {}
  }

  Future<void> _pick() async {
    if (_id.isEmpty) {
      setState(() => _msg = 'Guarda la tarea primero');
      return;
    }
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (d == null) return;
    final s = _fmt(d);
    try {
      await Supabase.instance.client
          .from('tasks')
          .update({'due_date': s}).eq('id', _id);
      setState(() {
        _due = s;
        _msg = '';
      });
    } catch (e) {
      setState(() => _msg = 'Error: $e');
    }
  }

  Future<void> _clear() async {
    if (_id.isEmpty) return;
    try {
      await Supabase.instance.client
          .from('tasks')
          .update({'due_date': null}).eq('id', _id);
      setState(() => _due = '');
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final label = _due.isEmpty
        ? 'Fecha de entrega (opcional)'
        : 'Entrega: ${_due.length >= 10 ? _due.substring(0, 10) : _due}';
    return SizedBox(
      width: widget.width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pick,
                  icon: const Icon(Icons.event, size: 18),
                  label: Text(label),
                ),
              ),
              if (_due.isNotEmpty)
                IconButton(
                  onPressed: _clear,
                  icon: const Icon(Icons.clear, size: 18),
                  tooltip: 'Quitar fecha',
                ),
            ],
          ),
          if (_msg.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child:
                  Text(_msg, style: const TextStyle(color: Color(0xFFD93025))),
            ),
        ],
      ),
    );
  }
}

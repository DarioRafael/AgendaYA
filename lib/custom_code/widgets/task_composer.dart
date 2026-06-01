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

class TaskComposer extends StatefulWidget {
  const TaskComposer({super.key, this.width, this.height});
  final double? width;
  final double? height;
  @override
  State<TaskComposer> createState() => _TaskComposerState();
}

class _TaskComposerState extends State<TaskComposer> {
  final TextEditingController _t = TextEditingController();
  String _imp = 'Normal';
  DateTime? _due;
  bool _busy = false;
  String _msg = '';

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _due ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (d != null) setState(() => _due = d);
  }

  Future<void> _add() async {
    final title = _t.text.trim();
    if (title.isEmpty) {
      setState(() => _msg = 'Escribe la tarea');
      return;
    }
    setState(() {
      _busy = true;
      _msg = '';
    });
    try {
      final c = Supabase.instance.client;
      final uid = c.auth.currentUser?.id ?? 'anon';
      final row = <String, dynamic>{
        'user_id': uid,
        'title': title,
        'done': false,
        'importance': _imp,
        'description': '',
      };
      if (_due != null) row['due_date'] = _fmt(_due!);
      await c.from('tasks').insert(row);
      _t.clear();
      setState(() {
        _due = null;
        _msg = 'Tarea agregada. Cambia de pestana y vuelve para verla.';
      });
    } catch (e) {
      setState(() => _msg = 'Error: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _t,
            decoration: const InputDecoration(
              labelText: 'Nueva tarea',
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Importancia: '),
              const SizedBox(width: 6),
              DropdownButton<String>(
                value: _imp,
                items: const [
                  DropdownMenuItem(value: 'Alta', child: Text('Alta')),
                  DropdownMenuItem(value: 'Normal', child: Text('Normal')),
                  DropdownMenuItem(value: 'Baja', child: Text('Baja')),
                ],
                onChanged: (v) => setState(() => _imp = v ?? 'Normal'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pick,
                  icon: const Icon(Icons.event, size: 18),
                  label: Text(_due == null
                      ? 'Fecha de entrega (opcional)'
                      : _fmt(_due!)),
                ),
              ),
              if (_due != null)
                IconButton(
                  onPressed: () => setState(() => _due = null),
                  icon: const Icon(Icons.clear, size: 18),
                ),
            ],
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _busy ? null : _add,
            icon: const Icon(Icons.add),
            label: const Text('Agregar'),
          ),
          if (_msg.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child:
                  Text(_msg, style: const TextStyle(color: Color(0xFF1A73E8))),
            ),
        ],
      ),
    );
  }
}

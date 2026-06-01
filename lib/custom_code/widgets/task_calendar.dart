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

class TaskCalendar extends StatefulWidget {
  const TaskCalendar({super.key, this.width, this.height});

  final double? width;
  final double? height;

  @override
  State<TaskCalendar> createState() => _TaskCalendarState();
}

class _TaskCalendarState extends State<TaskCalendar> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime? _selected;
  final TextEditingController _titleCtrl = TextEditingController();
  String _importance = 'Normal';
  List<Map<String, dynamic>> _tasks = <Map<String, dynamic>>[];
  bool _busy = false;
  String _msg = '';

  static const List<String> _weekDays = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
  static const List<String> _monthNames = [
    'Enero',
    'Febrero',
    'Marzo',
    'Abril',
    'Mayo',
    'Junio',
    'Julio',
    'Agosto',
    'Septiembre',
    'Octubre',
    'Noviembre',
    'Diciembre',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  String _key(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _load() async {
    try {
      final res = await Supabase.instance.client
          .from('tasks')
          .select()
          .order('created_at', ascending: false);
      if (!mounted) return;
      setState(() => _tasks = List<Map<String, dynamic>>.from(res as List));
    } catch (_) {}
  }

  List<Map<String, dynamic>> _tasksOn(DateTime day) {
    final k = _key(day);
    return _tasks.where((t) {
      final raw = (t['due_date'] ?? '').toString();
      if (raw.isEmpty) return false;
      return raw.length >= 10 && raw.substring(0, 10) == k;
    }).toList();
  }

  Future<void> _addForSelected() async {
    final day = _selected;
    final title = _titleCtrl.text.trim();
    if (day == null) {
      setState(() => _msg = 'Elige un dia primero');
      return;
    }
    if (title.isEmpty) {
      setState(() => _msg = 'Escribe la tarea');
      return;
    }
    setState(() {
      _busy = true;
      _msg = '';
    });
    try {
      final client = Supabase.instance.client;
      final uid = client.auth.currentUser?.id ?? 'anon';
      await client.from('tasks').insert({
        'user_id': uid,
        'title': title,
        'done': false,
        'importance': _importance,
        'due_date': _key(day),
        'description': '',
      });
      _titleCtrl.clear();
      await _load();
      setState(() => _msg = 'Tarea agregada el ${_key(day)}');
    } catch (e) {
      setState(() => _msg = 'Error: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _toggle(Map<String, dynamic> t) async {
    try {
      final client = Supabase.instance.client;
      await client
          .from('tasks')
          .update({'done': !((t['done'] ?? false) as bool)}).eq('id', t['id']);
      await _load();
    } catch (_) {}
  }

  Color _impColor(String imp) {
    switch (imp) {
      case 'Alta':
        return const Color(0xFFD93025);
      case 'Baja':
        return const Color(0xFF80868B);
      default:
        return const Color(0xFF1A73E8);
    }
  }

  @override
  Widget build(BuildContext context) {
    final firstWeekday = DateTime(_month.year, _month.month, 1).weekday;
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final leading = firstWeekday - 1;
    final cells = <Widget>[];

    for (int i = 0; i < leading; i++) {
      cells.add(const SizedBox());
    }
    for (int d = 1; d <= daysInMonth; d++) {
      final day = DateTime(_month.year, _month.month, d);
      final dayTasks = _tasksOn(day);
      final hasPending = dayTasks.any((t) => (t['done'] ?? false) == false);
      final hasDone = dayTasks.isNotEmpty &&
          dayTasks.every((t) => (t['done'] ?? false) == true);
      final selected = _selected != null &&
          _selected!.year == day.year &&
          _selected!.month == day.month &&
          _selected!.day == day.day;
      cells.add(
        GestureDetector(
          onTap: () => setState(() => _selected = day),
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: selected ? const Color(0x331A73E8) : null,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: selected
                    ? const Color(0xFF1A73E8)
                    : const Color(0x00000000),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$d', style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 2),
                if (dayTasks.isNotEmpty)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: hasPending
                          ? const Color(0xFFF29900)
                          : (hasDone
                              ? const Color(0xFF188038)
                              : const Color(0xFF1A73E8)),
                    ),
                  )
                else
                  const SizedBox(height: 6),
              ],
            ),
          ),
        ),
      );
    }

    final selectedTasks =
        _selected == null ? <Map<String, dynamic>>[] : _tasksOn(_selected!);

    return SizedBox(
      width: widget.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () => setState(
                    () => _month = DateTime(_month.year, _month.month - 1, 1)),
              ),
              Text(
                '${_monthNames[_month.month - 1]} ${_month.year}',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () => setState(
                    () => _month = DateTime(_month.year, _month.month + 1, 1)),
              ),
            ],
          ),
          Row(
            children: [
              for (final w in _weekDays)
                Expanded(
                  child: Center(
                    child: Text(
                      w,
                      style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF80868B),
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.85,
            children: cells,
          ),
          const Divider(height: 24),
          if (_selected == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text('Toca un dia para ver o agregar sus tareas.'),
            )
          else ...[
            Text(
              'Tareas del ${_key(_selected!)}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 6),
            if (selectedTasks.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: 6),
                child: Text('Sin tareas este dia.'),
              )
            else
              for (final t in selectedTasks)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Icon(
                          (t['done'] ?? false) == true
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: (t['done'] ?? false) == true
                              ? const Color(0xFF188038)
                              : const Color(0xFF80868B),
                        ),
                        onPressed: () => _toggle(t),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          (t['title'] ?? '').toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _impColor(
                              (t['importance'] ?? 'Normal').toString()),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          (t['importance'] ?? 'Normal').toString(),
                          style: const TextStyle(
                              color: Colors.white, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Nueva tarea para este dia',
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
                  value: _importance,
                  items: const [
                    DropdownMenuItem(value: 'Alta', child: Text('Alta')),
                    DropdownMenuItem(value: 'Normal', child: Text('Normal')),
                    DropdownMenuItem(value: 'Baja', child: Text('Baja')),
                  ],
                  onChanged: (v) => setState(() => _importance = v ?? 'Normal'),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: _busy ? null : _addForSelected,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Agregar'),
                ),
              ],
            ),
          ],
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

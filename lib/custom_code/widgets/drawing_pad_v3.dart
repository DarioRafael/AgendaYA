// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DrawingPadV3 extends StatefulWidget {
  const DrawingPadV3({super.key, this.width, this.height});

  final double? width;
  final double? height;

  @override
  State<DrawingPadV3> createState() => _DrawingPadV3State();
}

class _DrawingPadV3State extends State<DrawingPadV3> {
  final GlobalKey _boundaryKey = GlobalKey();
  final TextEditingController _titleCtrl = TextEditingController();
  final List<Offset?> _points = <Offset?>[];
  int _bg = 0;
  Color _pen = const Color(0xFF202124);
  final double _stroke = 3.0;
  bool _saving = false;
  String _msg = '';
  List<Map<String, dynamic>> _sketches = <Map<String, dynamic>>[];

  static const List<Color> _bgColors = [
    Color(0xFFFFFFFF),
    Color(0xFFFFFFFF),
    Color(0xFFFFFFFF),
    Color(0xFFFFF59D),
  ];
  static const List<String> _bgLabels = [
    'Blanco',
    'Cuadricula',
    'Puntos',
    'Color'
  ];
  static const List<Color> _pens = [
    Color(0xFF202124),
    Color(0xFF1A73E8),
    Color(0xFFD93025),
    Color(0xFF34A853),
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

  Future<void> _load() async {
    try {
      final res = await Supabase.instance.client
          .from('sketches')
          .select()
          .order('created_at', ascending: false);
      if (!mounted) return;
      setState(() {
        _sketches = List<Map<String, dynamic>>.from(res as List);
      });
    } catch (_) {}
  }

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      setState(() => _msg = 'Ponle un titulo a tu dibujo');
      return;
    }
    if (_points.isEmpty) {
      setState(() => _msg = 'Dibuja algo primero');
      return;
    }
    setState(() {
      _saving = true;
      _msg = '';
    });
    try {
      final boundary = _boundaryKey.currentContext!.findRenderObject()
          as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 2.5);
      final ByteData? data =
          await image.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List bytes = data!.buffer.asUint8List();

      final client = Supabase.instance.client;
      final uid = client.auth.currentUser?.id ?? 'anon';
      final path = '$uid/${DateTime.now().millisecondsSinceEpoch}.png';
      await client.storage.from('sketches').uploadBinary(
            path,
            bytes,
            fileOptions:
                const FileOptions(contentType: 'image/png', upsert: true),
          );
      final url = client.storage.from('sketches').getPublicUrl(path);
      await client.from('sketches').insert({
        'user_id': uid,
        'title': title,
        'image_url': url,
      });

      setState(() {
        _points.clear();
        _titleCtrl.clear();
        _msg = 'Dibujo guardado!';
      });
      await _load();
    } catch (e) {
      setState(() => _msg = 'Error al guardar: $e');
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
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
            controller: _titleCtrl,
            decoration: const InputDecoration(
              labelText: 'Titulo del dibujo',
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 6),
                  child: Text('Fondo:'),
                ),
                for (int i = 0; i < _bgLabels.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(_bgLabels[i]),
                      selected: _bg == i,
                      onSelected: (_) => setState(() => _bg = i),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          RepaintBoundary(
            key: _boundaryKey,
            child: Container(
              height: widget.height ?? 260,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE0E0E0)),
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: GestureDetector(
                onPanStart: (d) => setState(() => _points.add(d.localPosition)),
                onPanUpdate: (d) =>
                    setState(() => _points.add(d.localPosition)),
                onPanEnd: (d) => setState(() => _points.add(null)),
                child: CustomPaint(
                  painter: _DrawingPainter(
                    points: _points,
                    bg: _bg,
                    bgColor: _bgColors[_bg],
                    pen: _pen,
                    stroke: _stroke,
                  ),
                  size: Size.infinite,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 6),
                  child: Text('Lapiz:'),
                ),
                for (final c in _pens)
                  GestureDetector(
                    onTap: () => setState(() => _pen = c),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _pen == c
                              ? const Color(0xFF000000)
                              : const Color(0x00000000),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed:
                      _saving ? null : () => setState(() => _points.clear()),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Limpiar'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: _saving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(_saving ? 'Guardando...' : 'Guardar dibujo'),
                ),
              ),
            ],
          ),
          if (_msg.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                _msg,
                style: const TextStyle(
                    color: Color(0xFF1A73E8), fontWeight: FontWeight.w500),
              ),
            ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mis dibujos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: _load,
                icon: const Icon(Icons.refresh, size: 20),
                tooltip: 'Actualizar',
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_sketches.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('Aun no tienes dibujos guardados.'),
            )
          else
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final s in _sketches)
                  SizedBox(
                    width: 150,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            (s['image_url'] ?? '').toString(),
                            height: 110,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, st) => Container(
                              height: 110,
                              color: const Color(0xFFEEEEEE),
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          (s['title'] ?? '').toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _DrawingPainter extends CustomPainter {
  _DrawingPainter({
    required this.points,
    required this.bg,
    required this.bgColor,
    required this.pen,
    required this.stroke,
  });

  final List<Offset?> points;
  final int bg;
  final Color bgColor;
  final Color pen;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = bgColor);

    if (bg == 1) {
      final line = Paint()
        ..color = const Color(0xFFD8D8D8)
        ..strokeWidth = 1;
      for (double x = 0; x < size.width; x += 24) {
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
      }
      for (double y = 0; y < size.height; y += 24) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
      }
    } else if (bg == 2) {
      final dot = Paint()..color = const Color(0xFFCACACA);
      for (double x = 12; x < size.width; x += 24) {
        for (double y = 12; y < size.height; y += 24) {
          canvas.drawCircle(Offset(x, y), 1.4, dot);
        }
      }
    }

    final p = Paint()
      ..color = pen
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke
      ..style = PaintingStyle.stroke;
    for (int i = 0; i < points.length - 1; i++) {
      final a = points[i];
      final b = points[i + 1];
      if (a != null && b != null) {
        canvas.drawLine(a, b, p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingPainter old) => true;
}

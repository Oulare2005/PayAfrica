import 'package:flutter/material.dart';

class PinPad extends StatefulWidget {
  final int length;
  final Future<bool> Function(String pin) onSubmit;
  const PinPad({super.key, this.length = 4, required this.onSubmit});

  @override
  State<PinPad> createState() => _PinPadState();
}

class _PinPadState extends State<PinPad> {
  String _value = '';
  bool _busy = false;
  String? _error;

  Future<void> _trySubmit() async {
    if (_value.length != widget.length || _busy) return;
    setState(() { _busy = true; _error = null; });
    final ok = await widget.onSubmit(_value);
    if (!mounted) return;
    if (ok) {
      // succès → l'écran parent décide de la navigation
    } else {
      setState(() {
        _error = 'PIN incorrect';
        _value = '';
        _busy = false;
      });
    }
  }

  void _tap(String d) {
    if (_busy) return;
    if (_value.length < widget.length) {
      setState(() => _value += d);
      if (_value.length == widget.length) {
        _trySubmit();
      }
    }
  }

  void _backspace() {
    if (_busy) return;
    if (_value.isNotEmpty) setState(() => _value = _value.substring(0, _value.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final dots = List.generate(widget.length, (i) {
      final filled = i < _value.length;
      return Container(
        width: 16, height: 16, margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? Colors.black : Colors.black26,
        ),
      );
    });

    Widget keyBtn(String label, {VoidCallback? onPressed}) {
      return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(minimumSize: const Size(70, 56)),
        child: Text(label, style: const TextStyle(fontSize: 22)),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.center, children: dots),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(_error!, style: const TextStyle(color: Colors.red)),
        ],
        const SizedBox(height: 16),
        for (final row in [
          ['1','2','3'],
          ['4','5','6'],
          ['7','8','9'],
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: row.map((d) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: keyBtn(d, onPressed: () => _tap(d)),
              )).toList(),
            ),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: keyBtn('⌫', onPressed: _backspace),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: keyBtn('0', onPressed: () => _tap('0')),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: ElevatedButton(
                onPressed: _value.length == widget.length ? _trySubmit : null,
                style: ElevatedButton.styleFrom(minimumSize: const Size(70, 56)),
                child: _busy
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.check),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

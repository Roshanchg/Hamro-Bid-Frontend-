import 'dart:async';

import 'package:hamro_bid/imports/colors.dart';
import 'package:material_ui/material_ui.dart';

class CountdownText extends StatefulWidget {
  final DateTime endTime;
  final void Function()? onEnded;
  final TextStyle? textStyle;
  const CountdownText({
    super.key,
    required this.endTime,
    this.onEnded,
    this.textStyle,
  });

  @override
  State<CountdownText> createState() => _CountdownTextState();
}

class _CountdownTextState extends State<CountdownText> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (widget.endTime.difference(DateTime.now()).isNegative) {
        _timer?.cancel();
        widget.onEnded?.call();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.endTime.difference(DateTime.now());
    if (remaining.isNegative) {
      return const Text("Ended", style: TextStyle(color: SEEDBG));
    }
    return Text(
      _format(remaining),
      style: (widget.textStyle != null)
          ? widget.textStyle
          : TextStyle(color: SEEDBG, fontWeight: FontWeight(550)),
    );
  }

  String _format(Duration d) {
    if (d.inDays > 0) return "${d.inDays}d ${d.inHours % 24}h";
    if (d.inHours > 0) return "${d.inHours}h ${d.inMinutes % 60}m";
    return "${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}";
  }
}

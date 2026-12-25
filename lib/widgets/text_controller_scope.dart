import 'package:flutter/widgets.dart';

/// Owns a [TextEditingController] for a dialog. Disposing it after
/// `await showDialog` is too early: the dialog still rebuilds while it closes.
class TextControllerScope extends StatefulWidget {
  final String text;
  final Widget Function(BuildContext context, TextEditingController controller)
      builder;

  const TextControllerScope({super.key, this.text = '', required this.builder});

  @override
  State<TextControllerScope> createState() => _TextControllerScopeState();
}

class _TextControllerScopeState extends State<TextControllerScope> {
  late final _controller = TextEditingController(text: widget.text);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _controller);
}

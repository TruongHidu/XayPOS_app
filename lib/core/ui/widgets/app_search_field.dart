import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/app_l10n.dart';

/// The search box of list screens: search icon, clear button, optional
/// debounce so typing does not reload on every key.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText,
    this.onChanged,
    this.onSubmitted,
    this.debounce = Duration.zero,
    this.autofocus = false,
    this.dense = true,
    this.fieldKey,
    this.maxLength,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Delay before [onChanged] fires; zero reports every key at once.
  final Duration debounce;
  final bool autofocus, dense;

  /// Key of the inner [TextField], for tests that type into it.
  final Key? fieldKey;

  /// Longest search the server accepts; no counter is shown.
  final int? maxLength;
  final bool enabled;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  TextEditingController? _own;
  Timer? _timer;

  TextEditingController get _controller =>
      widget.controller ?? (_own ??= TextEditingController());

  @override
  void dispose() {
    _timer?.cancel();
    _own?.dispose();
    super.dispose();
  }

  void _changed(String value) {
    final onChanged = widget.onChanged;
    if (onChanged == null) return;
    _timer?.cancel();
    if (widget.debounce == Duration.zero) {
      onChanged(value);
    } else {
      _timer = Timer(widget.debounce, () => onChanged(value));
    }
  }

  void _clear() {
    _controller.clear();
    _timer?.cancel();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) => TextField(
    key: widget.fieldKey,
    controller: _controller,
    focusNode: widget.focusNode,
    autofocus: widget.autofocus,
    enabled: widget.enabled,
    maxLength: widget.maxLength,
    textInputAction: TextInputAction.search,
    onChanged: _changed,
    onSubmitted: widget.onSubmitted,
    decoration: InputDecoration(
      isDense: widget.dense,
      counterText: '',
      hintText: widget.hintText ?? context.l10n.commonSearch,
      prefixIcon: const Icon(Icons.search),
      suffixIcon: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => _controller.text.isEmpty
            ? const SizedBox.shrink()
            : IconButton(
                tooltip: context.l10n.commonClearSearch,
                onPressed: _clear,
                icon: const Icon(Icons.close),
              ),
      ),
    ),
  );
}

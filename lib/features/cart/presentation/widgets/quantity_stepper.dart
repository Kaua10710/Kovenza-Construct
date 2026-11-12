import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';

/// Seletor "[ − | 24 | + m ]" com campo editável.
class QuantityStepper extends StatefulWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.unit,
    required this.onChanged,
    this.min = 1,
    this.max = 9999,
  });

  final int quantity;
  final String unit;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;

  @override
  State<QuantityStepper> createState() => _QuantityStepperState();
}

class _QuantityStepperState extends State<QuantityStepper> {
  late final TextEditingController _controller;
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: '${widget.quantity}');
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(covariant QuantityStepper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (int.tryParse(_controller.text) != widget.quantity) {
      _controller.text = '${widget.quantity}';
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    // Ao sair do campo vazio ou inválido, volta ao valor atual.
    if (!_focusNode.hasFocus) _commit(_controller.text);
  }

  void _commit(String text) {
    final parsed = int.tryParse(text);
    if (parsed == null) {
      _controller.text = '${widget.quantity}';
      return;
    }
    final clamped = parsed.clamp(widget.min, widget.max);
    if ('$clamped' != text) _controller.text = '$clamped';
    if (clamped != widget.quantity) widget.onChanged(clamped);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final border = BorderSide(color: colorScheme.outlineVariant);
    final canDecrease = widget.quantity > widget.min;
    final canIncrease = widget.quantity < widget.max;

    Widget button({
      required IconData icon,
      required String tooltip,
      required VoidCallback? onPressed,
    }) => IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      color: colorScheme.onSurfaceVariant,
      constraints: const BoxConstraints.tightFor(width: 36, height: 36),
      padding: EdgeInsets.zero,
    );

    return Container(
      height: 38,
      decoration: BoxDecoration(
        border: Border.fromBorderSide(border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          button(
            icon: LucideIcons.minus,
            tooltip: AppStrings.decreaseQuantity,
            onPressed: canDecrease
                ? () => widget.onChanged(widget.quantity - 1)
                : null,
          ),
          Container(
            width: 68,
            decoration: BoxDecoration(
              border: Border(left: border, right: border),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter('${widget.max}'.length),
              ],
              style: const TextStyle(fontSize: 16),
              decoration: const InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
              ),
              onSubmitted: _commit,
            ),
          ),
          button(
            icon: LucideIcons.plus,
            tooltip: AppStrings.increaseQuantity,
            onPressed: canIncrease
                ? () => widget.onChanged(widget.quantity + 1)
                : null,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Text(
              widget.unit,
              style: TextStyle(
                color: colorScheme.onSurfaceVariant,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

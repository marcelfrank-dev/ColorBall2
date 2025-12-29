import 'package:flutter/material.dart';
import '../models/models.dart';

/// Widget that displays a color panel at top or bottom
class ColorPanelWidget extends StatelessWidget {
  final ColorPanel panel;
  
  const ColorPanelWidget({super.key, required this.panel});
  
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: panel.x,
      top: panel.y,
      child: Container(
        width: panel.width,
        height: panel.height,
        decoration: BoxDecoration(
          color: panel.color.color,
          borderRadius: panel.isTop
              ? const BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                )
              : const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
          boxShadow: [
            BoxShadow(
              color: panel.color.color.withOpacity(0.5),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.3),
            width: 2,
          ),
        ),
      ),
    );
  }
}

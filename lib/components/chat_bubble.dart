import 'package:material_ui/material_ui.dart';

class ChatBubble extends StatelessWidget {
  final Widget child;
  final bool isMe;

  const ChatBubble({super.key, required this.child, required this.isMe});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = isMe
        ? colorScheme.surfaceContainerLowest
        : colorScheme.surfaceContainerLow;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isMe)
          CustomPaint(
            size: Size(20, 20),
            painter: TrianglePainter(color: backgroundColor),
          ),
        Flexible(
          child: Container(
            padding: const .symmetric(vertical: 10, horizontal: 14),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: .all(.circular(16)),
            ),
            child: child,
          ),
        ),
        if (isMe)
          CustomPaint(
            size: Size(20, 20),
            painter: TrianglePainter(color: backgroundColor, toLeft: false),
          ),
      ],
    );
  }
}

class TrianglePainter extends CustomPainter {
  const TrianglePainter({required this.color, this.toLeft = true});

  final Color color;
  final bool toLeft;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill; // alternativ: PaintingStyle.stroke

    final path = Path()
      ..moveTo(toLeft ? size.width : 0, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant TrianglePainter oldDelegate) =>
      oldDelegate.color != color;
}

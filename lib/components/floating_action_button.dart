import 'package:material_ui/material_ui.dart';

FloatingActionButton createFAB(
  BuildContext context,
  String tooltip,
  IconData icon,
  Function() onPressed, {
  bool isSecondary = false,
}) {
  return FloatingActionButton(
    onPressed: onPressed,
    heroTag: icon,
    tooltip: tooltip,
    backgroundColor: isSecondary
        ? Theme.of(context).colorScheme.surfaceContainer
        : Theme.of(context).colorScheme.primary,
    child: Icon(
      icon,
      color: isSecondary
          ? Theme.of(context).colorScheme.primary
          : Theme.of(context).colorScheme.onPrimary,
    ),
  );
}

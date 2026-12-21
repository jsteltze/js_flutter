import 'package:material_ui/material_ui.dart';

const editIcon = Icons.edit_outlined;
const deleteIcon = Icons.delete_outline;
const settingsIcon = Icons.settings;
const exportIcon = Icons.file_upload_outlined;
const importIcon = Icons.file_download_outlined;
const copyIcon = Icons.copy;
const addIcon = Icons.add;

enum ArrowDirection { good, bad }

Widget getArrow(ArrowDirection flavor, BuildContext ctx) {
  return Transform.rotate(
    angle: flavor == .bad ? 0.8 : -0.8,
    child: Icon(
      Icons.arrow_forward,
      color: flavor == .good
          ? Colors.green.withAlpha(150)
          : Colors.red.withAlpha(150),
      applyTextScaling: true,
      size: Theme.of(ctx).textTheme.bodyMedium!.fontSize,
    ),
  );
}

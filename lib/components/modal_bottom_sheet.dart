import 'package:material_ui/material_ui.dart';

void showMyModalBottomSheet(
  BuildContext context, {
  required String title,
  required List<Widget> children,
}) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
    builder: (ctx) => SizedBox(
      width: .infinity,
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          Container(
            width: .infinity,
            padding: .only(left: 20, bottom: 5),
            child: Text(
              title,
              style: Theme.of(ctx).textTheme.headlineSmall!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
          ),
          Divider(height: 1),
          Container(
            width: .infinity,
            padding: .only(left: 20, right: 20, bottom: 40),
            color: Theme.of(context).colorScheme.surfaceContainer,
            child: Column(crossAxisAlignment: .start, children: children),
          ),
        ],
      ),
    ),
  );
}

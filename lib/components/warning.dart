import 'package:material_ui/material_ui.dart';

class Warning extends StatelessWidget {
  final String text;
  final bool small;

  const Warning(this.text, {this.small = false, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: small
          ? EdgeInsets.symmetric(horizontal: 10)
          : EdgeInsets.all(10),
      decoration: small
          ? null
          : BoxDecoration(
              color: Theme.of(context).colorScheme.errorContainer
                  .withAlpha(100),
              border: BoxBorder.all(
                color: Theme.of(context).colorScheme.error.withAlpha(50),
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
      child: Row(
        crossAxisAlignment: .center,
        spacing: 5,
        children: [
          if (small)
            Icon(
              Icons.warning,
              size: 14,
              applyTextScaling: true,
              color: Theme.of(context).colorScheme.error,
            ),
          Flexible(
            child: Text(
              text,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

class WidgetWithText extends StatelessWidget {
  final String text;
  final Widget? widget;
  final TextStyle? style;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;

  const WidgetWithText(
    this.text, {
    super.key,
    this.widget,
    this.style,
    this.align,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) => Text.rich(
    style: style,
    TextSpan(
      style: style,
      children: [
        if (widget != null)
          WidgetSpan(
            alignment: .middle,
            child: Padding(
              padding: .only(right: 5.0),
              child: MediaQuery(
                // This MediaQuery prevents the badge from being
                // over-scaled when flutter scales sizes for
                // bigger device font sizes.
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.noScaling),
                child: widget!,
              ),
            ),
          ),
        TextSpan(text: text, style: style),
      ],
    ),
    textAlign: align,
    maxLines: maxLines,
    overflow: overflow,
  );
}

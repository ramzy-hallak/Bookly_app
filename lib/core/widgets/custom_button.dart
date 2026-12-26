import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.backgroundcolor,
    required this.textcolor,
    this.borderRadius,
    required this.text,
  });
  final String text;
  final Color backgroundcolor;
  final Color textcolor;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        backgroundColor: backgroundcolor,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(16),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 20,
          fontFamily: 'GT Sectra Fine',
          color: textcolor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

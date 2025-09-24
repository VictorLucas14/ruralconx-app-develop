import 'package:flutter/cupertino.dart';

class HalfFilledIcon extends StatelessWidget {
  final IconData? icon;
  final Color? backColor;
  final Color? mainColor;

  const HalfFilledIcon(
      {Key? key, this.icon, this.mainColor, this.backColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (Rect rect) {
        return LinearGradient(
          stops: const [0, 0.5, 0.5],
          colors: [mainColor!, mainColor!, mainColor!.withOpacity(0)],
        ).createShader(rect);
      },
      child: Icon(icon, size: 20, color: backColor),
    );
  }
}

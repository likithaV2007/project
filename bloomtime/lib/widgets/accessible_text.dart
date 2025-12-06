import 'package:flutter/material.dart';
import '../services/tts_service.dart';

class AccessibleText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final bool enableTTS;
  final int? maxLines;
  final TextOverflow? overflow;

  const AccessibleText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.enableTTS = true,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enableTTS ? () => TTSService().speak(text) : null,
      child: Semantics(
        label: text,
        hint: enableTTS ? 'Tap to hear this text' : null,
        child: Text(
          text,
          style: style,
          textAlign: textAlign,
          maxLines: maxLines,
          overflow: overflow,
        ),
      ),
    );
  }
}

class AccessibleButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Widget? icon;
  final bool enableTTS;
  final ButtonStyle? style;

  const AccessibleButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.enableTTS = true,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: text,
      hint: 'Button',
      child: ElevatedButton(
        onPressed: () {
          if (enableTTS) TTSService().speak(text);
          onPressed?.call();
        },
        style: style,
        child: icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  icon!,
                  const SizedBox(width: 8),
                  Text(text),
                ],
              )
            : Text(text),
      ),
    );
  }
}
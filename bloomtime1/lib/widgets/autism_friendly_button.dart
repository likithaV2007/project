import 'package:flutter/material.dart';
import '../services/tts_service.dart';
import '../utils/app_theme.dart';

class AutismFriendlyButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isPrimary;
  final bool isLarge;

  const AutismFriendlyButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isPrimary = true,
    this.isLarge = false,
  });

  @override
  State<AutismFriendlyButton> createState() => _AutismFriendlyButtonState();
}

class _AutismFriendlyButtonState extends State<AutismFriendlyButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppTheme.fastAnimation,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: AppTheme.easeInOutCurve,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.text,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: GestureDetector(
              onTapDown: _handleTapDown,
              onTapUp: _handleTapUp,
              onTapCancel: _handleTapCancel,
              onTap: () {
                TTSService().speakButtonLabel(widget.text);
                widget.onPressed();
              },
              child: AnimatedContainer(
                duration: AppTheme.fastAnimation,
                curve: AppTheme.easeInOutCurve,
                width: widget.isLarge ? double.infinity : null,
                padding: EdgeInsets.symmetric(
                  horizontal: widget.isLarge ? 32 : 24,
                  vertical: widget.isLarge ? 20 : 16,
                ),
                decoration: BoxDecoration(
                  gradient: widget.isPrimary ? AppTheme.primaryGradient : null,
                  color: widget.isPrimary ? null : AppTheme.primaryWhite,
                  borderRadius: BorderRadius.circular(28),
                  border: widget.isPrimary ? null : Border.all(
                    color: AppTheme.primaryColor,
                    width: 2,
                  ),
                  boxShadow: _isPressed ? AppTheme.cardShadow : AppTheme.softShadow,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(
                        widget.icon,
                        color: widget.isPrimary ? AppTheme.primaryWhite : AppTheme.primaryColor,
                        size: widget.isLarge ? 24 : 20,
                      ),
                      const SizedBox(width: 12),
                    ],
                    Flexible(
                      child: Text(
                        widget.text,
                        style: TextStyle(
                          color: widget.isPrimary ? AppTheme.primaryWhite : AppTheme.primaryColor,
                          fontSize: widget.isLarge ? 16 : 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.visible,
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
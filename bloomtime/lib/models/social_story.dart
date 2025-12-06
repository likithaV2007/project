import 'package:flutter/material.dart';

class SocialStory {
  final String title;
  final String content;
  final IconData icon;
  final Color color;
  final List<String>? steps;
  final List<String>? tips;

  SocialStory({
    required this.title,
    required this.content,
    required this.icon,
    required this.color,
    this.steps,
    this.tips,
  });
}
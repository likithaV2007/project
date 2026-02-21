import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../screens/wish_action_screen.dart';

class WishSharingService {
  static String createWishLink(Map<String, dynamic> shareData) {
    final encodedData = base64Encode(utf8.encode(jsonEncode(shareData)));
    return "https://deathwish-35e8d.web.app/wish/$encodedData";
  }

  static Future<void> shareWishList({
    required List<Map<String, dynamic>> wishes,
    required String userName,
  }) async {
    try {
      final shareData = {
        'senderName': userName,
        'wishes': wishes,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };
      
      final link = createWishLink(shareData);
      
      // Instagram-style sharing with content preview
      await _shareCardWithPreview(userName, wishes, link);
    } catch (e) {
      print('Error sharing wish list: $e');
    }
  }

  static Future<void> _shareCardWithPreview(String userName, List<Map<String, dynamic>> wishes, String appLink) async {
    try {
      final completedCount = wishes.where((w) => w['completed'] == true).length;
      final totalCount = wishes.length;
      
      // Simple text format that works everywhere
      final shareText = '''
💀 DeathWish App - "Where final wishes live"

👤 $userName shared their Death Wish List
📊 Progress: $completedCount/$totalCount completed

📱 To view their wishes, copy this link and paste it in your DeathWish app, or just click it:
$appLink

💀 Download DeathWish App to see shared wishes!''';
      
      await Share.share(shareText);
    } catch (e) {
      print('Error sharing card: $e');
    }
  }

  static Map<String, dynamic>? parseSharedLink(String link) {
    try {
      final uri = Uri.parse(link);
      
      // Handle custom scheme
      if (uri.scheme == 'deathwish' && uri.host == 'wish') {
        final encodedData = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : '';
        if (encodedData.isNotEmpty) {
          final decodedData = utf8.decode(base64Decode(encodedData));
          return jsonDecode(decodedData);
        }
      }
      
      // Handle https scheme (Firebase Hosting)
      if ((uri.scheme == 'https' || uri.scheme == 'http') && 
          uri.host == 'deathwish-35e8d.web.app' && 
          uri.pathSegments.contains('wish')) {
        
        // Find the segment after 'wish'
        final wishIndex = uri.pathSegments.indexOf('wish');
        if (wishIndex + 1 < uri.pathSegments.length) {
          final encodedData = uri.pathSegments[wishIndex + 1];
          // Remove any potential trailing fragments or query params if encoded in path (unlikely with pathSegments)
          if (encodedData.isNotEmpty) {
             final decodedData = utf8.decode(base64Decode(encodedData));
             return jsonDecode(decodedData);
          }
        }
      }
    } catch (e) {
      print('Error parsing shared link: $e');
    }
    return null;
  }

  static void showSharedWishDialog(BuildContext context, Map<String, dynamic> shareData) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WishActionScreen(shareData: shareData),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class Contact {
  final String id;
  final String name;
  final String phoneNumber;
  final String lastMessage;
  final String lastMessageTime;
  final int unreadCount;
  final Color avatarColor;

  Contact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    required this.avatarColor,
  });
}



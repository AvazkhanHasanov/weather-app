import 'dart:async';
import 'package:flutter/material.dart';

class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TextEditingController controller;
  final VoidCallback onBackTap;
  final Function(String) onSearchChanged;
  final VoidCallback onSearchTap;

  const SearchAppBar({
    super.key,
    required this.controller,
    required this.onBackTap,
    required this.onSearchChanged,
    required this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: onBackTap,
      ),
      title: TextField(
        controller: controller,
        autofocus: true,
        style: const TextStyle(color: Colors.white),
        onChanged: onSearchChanged,
        decoration: const InputDecoration(
          hintText: "Search city...",
          hintStyle: TextStyle(color: Colors.white54),
          border: InputBorder.none,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: onSearchTap,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class StickyNoteCard extends StatefulWidget {
  final Color color;
  final double rotation;
  final String title;
  final String content;
  final DateTime updatedAt;

  const StickyNoteCard({
    super.key,
    required this.color,
    required this.rotation,
    required this.title,
    required this.content,
    required this.updatedAt,
  });

  @override
  State<StickyNoteCard> createState() => _StickyNoteCardState();
}

class _StickyNoteCardState extends State<StickyNoteCard> {
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: widget.rotation * pi / 180,
      child: Container(
        width: 170,
        height: 160,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.25),
              blurRadius: 20,
              spreadRadius: 1,
              offset: const Offset(0, 10), // bottom shadow
            ),
            BoxShadow(
              color: Colors.white.withOpacity(0.4),
              blurRadius: 6,
              offset: const Offset(-3, -3), // top highlight
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title.isNotEmpty ? widget.title : 'New Note',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(
                  widget.content.isNotEmpty ? widget.content : '...',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                  overflow: TextOverflow.fade,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  "${widget.updatedAt.day}/${widget.updatedAt.month}/${widget.updatedAt.year}",
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black45,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

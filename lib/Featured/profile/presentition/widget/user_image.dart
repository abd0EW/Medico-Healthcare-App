import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UserImage extends StatefulWidget {
  final bool isEditable;
  final VoidCallback? onEditTap;
  String? oldImageUrl;
  String? FileImage;
  void Function()? onTap;

  UserImage({
    super.key,
    this.isEditable = false,
    this.onEditTap,
    this.FileImage,
    this.oldImageUrl,
    this.onTap,
  });

  @override
  State<UserImage> createState() => _UserImageState();
}

class _UserImageState extends State<UserImage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          GestureDetector(
            onTap: widget.onTap,
            child: widget.oldImageUrl == null
                ? CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: FileImage(File(widget.FileImage ?? "")),
                  )
                : CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: FileImage(File(widget.oldImageUrl ?? "")),
                  ),
          ),
          if (widget.isEditable)
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: widget.onEditTap,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5E81FF),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 18),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

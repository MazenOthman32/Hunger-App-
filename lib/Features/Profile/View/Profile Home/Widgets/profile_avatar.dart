import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileAvatar extends StatefulWidget {
  final double progress;
  const ProfileAvatar({super.key, required this.progress});

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  File? _image;

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = 110 - (70 * widget.progress);
    final screenWidth = MediaQuery.of(context).size.width;

    final startLeft = (screenWidth / 2) - size / 2;
    final endLeft = 20.0;

    final left = startLeft - (startLeft - endLeft) * widget.progress;

    final top = 140 - (110 * widget.progress);

    return Stack(
      children: [
        Positioned(
          top: top,
          left: left,
          child: Transform.scale(
            scale: 1 - (widget.progress * 0.1),
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Hero(
                  tag: "profile_avatar",
                  child: CircleAvatar(
                    radius: size / 2,
                    backgroundImage: _image != null
                        ? FileImage(_image!)
                        : const AssetImage("assets/images/avatar.png")
                              as ImageProvider,
                  ),
                ),

                if (widget.progress < 0.3)
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: const Icon(Icons.edit, size: 18),
                    ),
                  ),
              ],
            ),
          ),
        ),

        Positioned(
          top: top + 10,
          left: left + size + 12,
          child: Opacity(
            opacity: widget.progress,
            child: Transform.translate(
              offset: Offset(30 * (1 - widget.progress), 0),
              child: const Text(
                "Mazen Othman",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:day45/controller/image_controller.dart';

class ImagePickView extends StatefulWidget {
  const ImagePickView({super.key});

  @override
  State<ImagePickView> createState() => _ImagePickViewState();
}

class _ImagePickViewState extends State<ImagePickView> {
  // Create an instance of our Controller
  final ImageController _controller = ImageController();
  
  // Local state to hold the selected image bytes
  Uint8List? _displayImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Device Image Picker")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Container to show the picked image
            Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(15),
              ),
              // Use Image.memory for cross-platform compatibility
              child: _displayImage != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.memory(_displayImage!, fit: BoxFit.cover),
                    )
                  : const Icon(Icons.image, size: 100, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            
            // Trigger the Controller logic
            ElevatedButton.icon(
              onPressed: () async {
                final bytes = await _controller.pickImageFromDevice();
                if (bytes != null) {
                  setState(() => _displayImage = bytes);
                }
              },
              icon: const Icon(Icons.add_a_photo),
              label: const Text("Pick Image from Device"),
            ),
          ],
        ),
      ),
    );
  }
}
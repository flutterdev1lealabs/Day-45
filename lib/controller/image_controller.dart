import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';

class ImageController {
  final ImagePicker _picker = ImagePicker();

  // Logic to pick the image from the device
  Future<Uint8List?> pickImageFromDevice() async {
    // Open the gallery to pick an image
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      // Return the bytes so it works on Web, Android, and iOS
      return await image.readAsBytes();
    }
    return null;
  }
}
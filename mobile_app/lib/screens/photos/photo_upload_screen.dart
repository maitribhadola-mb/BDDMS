import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PhotoUploadScreen extends StatefulWidget {
  const PhotoUploadScreen({super.key});

  @override
  State<PhotoUploadScreen> createState() =>
      _PhotoUploadScreenState();
}

class _PhotoUploadScreenState
    extends State<PhotoUploadScreen> {

  File? image;

  Future<void> pickImage() async {

    final pickedFile =
        await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {

      setState(() {
        image = File(
          pickedFile.path,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Upload Photo",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.grey[300],

                child: image != null
                    ? Image.file(image!)
                    : const Center(
                        child: Text(
                          "No Image Selected",
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: pickImage,

              child: const Text(
                "Select Photo",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
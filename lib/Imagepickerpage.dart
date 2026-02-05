import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
class Imagepick extends StatefulWidget {
  const Imagepick({super.key});

  @override
  State<Imagepick> createState() => _ImagepickState();
}

class _ImagepickState extends State<Imagepick> {
  ImagePicker picker = ImagePicker();
  XFile? file;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('IMAGE PICKER'),
        ),
        body:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                height: 300,
                color: Colors.grey,
                child:Center(child:file==null? Text('Image will come here'):Image.file(File(file!.path))),
              ),
            ),
            ElevatedButton(
                onPressed: () async{
                  print('success');
                  final photo = await picker.pickImage(source: ImageSource.gallery);
                  setState(() {
                    file = photo;
                  });
                }, child: Text('Pick Image'))

          ],
        )

    );
  }
}


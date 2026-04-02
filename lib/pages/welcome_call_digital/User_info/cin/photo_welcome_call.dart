import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class Photo_cin extends StatefulWidget {
  Photo_cin({Key? key, required this.name, required this.onImagePicked})
      : super(key: key);

  final String name;
  final Function(String base64Image) onImagePicked;

  @override
  State<Photo_cin> createState() => _Photo_cinState();
}

class _Photo_cinState extends State<Photo_cin> {
  late dynamic _image;
  final TranslationController _translationController = Get.find();
  @override
  void initState() {
    super.initState();
    _setImage(widget.name.isNotEmpty ? widget.name : '');
  }

  void _setImage(String path) {
    if (path.startsWith("assets/")) {
      _image = GestureDetector(
        onTap: () {
          _showImageDialog();
        },
        child: Image(
          // width: 152.w,
          // height: 25.h,
          //fit: BoxFit.fill,
          image: AssetImage(
            path,
          ),
        ),
      );
    } else {
      _image = GestureDetector(
        onTap: () {
          _showImageDialog();
        },
        child: Image(
          image: FileImage(File(path)),
        ),
      );
    }
  }

  void _showImageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: IntrinsicHeight(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.camera_alt_outlined),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              _translationController.translations["pages"]
                                  ["create_profile"]["open_camera"],
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 12.sp,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _pickImage(ImageSource.camera);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                // Expanded(
                //   child: ListTile(
                //     title: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Icon(Icons.file_copy),
                //         SizedBox(
                //           width: 10.w,
                //         ),
                //         Expanded(
                //           child: Text(
                //             _translationController.translations["pages"]
                //                 ["create_profile"]["open_gallery"],
                //             overflow: TextOverflow.ellipsis,
                //             style:
                //                 Theme.of(context).textTheme.bodyLarge?.copyWith(
                //                       fontSize: 12.sp,
                //                     ),
                //           ),
                //         ),
                //       ],
                //     ),
                //     onTap: () {
                //       _pickImage(ImageSource.gallery);
                //       Navigator.of(context).pop();
                //     },
                //   ),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _setImage(pickedFile.path);
      });
      List<int> imageBytes = (await FlutterImageCompress.compressWithFile(
        pickedFile.path,
        quality: 20,
      )) as List<int>;
      // String base64Image =
      //     base64Encode(File(pickedFile.path).readAsBytesSync());
      String base64Image = base64Encode(imageBytes);
      widget.onImagePicked(base64Image);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 48.w),
      child: GestureDetector(
        onTap: () {
          _showImageDialog();
        },
        child: _image,
      ),
    );

    // SizedBox(
    //   height: 115,
    //   width: double.infinity,
    //   child: Stack(
    //     clipBehavior: Clip.none,
    //     fit: StackFit.expand,
    //     children: <Widget>[
    //       _image,
    //       Positioned(
    //         bottom: 0,
    //         right: -25,
    //         child: RawMaterialButton(
    //           onPressed: () {
    //             _showImageDialog();
    //           },
    //           elevation: 2.0,
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}

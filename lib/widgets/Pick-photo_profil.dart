import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:usmile/internationalization/translation_controller.dart';
// import 'package:usmile/core/colors/app_const.dart';

// class Pick_photo extends StatefulWidget {
//   Pick_photo({Key? key, required this.name, required this.onImagePicked})
//       : super(key: key);

//   final String name;
//   final Function(String base64Image) onImagePicked;

//   @override
//   State<Pick_photo> createState() => _Pick_photoState();
// }

// class _Pick_photoState extends State<Pick_photo> {
//   late dynamic _image;

//   @override
//   void initState() {
//     super.initState();
//     _setImage(widget.name.isNotEmpty ? widget.name : '');
//   }

//   void _setImage(String path) {
//     if (path.startsWith("assets/")) {
//       _image =
//           //  Container(
//           //   decoration: const BoxDecoration(
//           //       color: Colors.red,
//           //       borderRadius: BorderRadius.all(Radius.circular(80))),
//           //   child: CircleAvatar(
//           //     backgroundImage: AssetImage(path),
//           //   ),
//           // );
//           Container(
//         width: 120.w,
//         height: 120.h,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: AppConst.text,
//             width: 3,
//           ),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(2),
//           child: CircleAvatar(
//             radius: 98.r,
//             backgroundColor: Colors.transparent,
//             backgroundImage: AssetImage(path),
//           ),
//         ),
//       );
//     } else {
//       _image = CircleAvatar(
//         backgroundImage: FileImage(File(path)),
//       );
//     }
//   }

//   Future<void> _pickImage(ImageSource source) async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: source);

//     if (pickedFile != null) {
//       setState(() {
//         _setImage(pickedFile.path);
//       });

//       String base64Image =
//           base64Encode(File(pickedFile.path).readAsBytesSync());
//       widget.onImagePicked(base64Image);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 115,
//       width: 115,
//       child: Stack(
//         clipBehavior: Clip.none,
//         fit: StackFit.expand,
//         children: <Widget>[
//           _image,
//           Positioned(
//             bottom: 0,
//             right: -25,
//             child: RawMaterialButton(
//               onPressed: () {
//                 showDialog(
//                   context: context,
//                   builder: (BuildContext context) {
//                     return AlertDialog(
//                       title: Text("Choose Image Source"),
//                       content: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           ListTile(
//                             title: Text("Camera"),
//                             onTap: () {
//                               _pickImage(ImageSource.camera);
//                               Navigator.of(context).pop();
//                             },
//                           ),
//                           ListTile(
//                             title: Text("Gallery"),
//                             onTap: () {
//                               _pickImage(ImageSource.gallery);
//                               Navigator.of(context).pop();
//                             },
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 );
//               },
//               elevation: 2.0,
//               fillColor: Color(0xFFF5F6F9),
//               child: Icon(
//                 Icons.camera_alt_outlined,
//                 color: Colors.blue,
//               ),
//               padding: EdgeInsets.all(15.0),
//               shape: CircleBorder(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

/////////////////////////////////////////////////////////////////////////////////
///                                                                           ///
///                               Cin photos                                  ///
///                                                                           ///
/////////////////////////////////////////////////////////////////////////////////

class Pick_photo_cin extends StatefulWidget {
  Pick_photo_cin({Key? key, required this.name, required this.onImagePicked})
      : super(key: key);

  final String name;
  final Function(String base64Image) onImagePicked;

  @override
  State<Pick_photo_cin> createState() => _Pick_photo_cinState();
}

class _Pick_photo_cinState extends State<Pick_photo_cin> {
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
        child: Container(
          decoration: const BoxDecoration(
            // color: Colors.red,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Container(
            width: 10,
            height: 10,
            child: CircleAvatar(
              backgroundImage: AssetImage(
                path,
              ),
            ),
          ),
        ),
      );
    } else {
      _image = GestureDetector(
        onTap: () {
          _showImageDialog();
        },
        child: CircleAvatar(
          backgroundImage: FileImage(File(path)),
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
                Expanded(
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.file_copy),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: Text(
                            _translationController.translations["pages"]
                                ["create_profile"]["open_gallery"],
                            overflow: TextOverflow.ellipsis,
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 12.sp,
                                    ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _pickImage(ImageSource.gallery);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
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
    return SizedBox(
      height: 115,
      width: 115,
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.expand,
        children: <Widget>[
          _image,
          Positioned(
            bottom: 0,
            right: -25,
            child: RawMaterialButton(
              onPressed: () {
                _showImageDialog();
              },
              elevation: 2.0,
            ),
          ),
        ],
      ),
    );
  }
}

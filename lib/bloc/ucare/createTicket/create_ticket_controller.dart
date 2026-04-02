import 'dart:convert';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import 'package:usmile/bloc/ucare/createTicket/create_ticket_repo.dart';

class CreateTicketController extends GetxController {
  final CreateTicketApiService _apiService = CreateTicketApiService();

  RxBool isLoading = false.obs;
  RxList<XFile> attachments = <XFile>[].obs;
  RxList<String> selectedAttachments = <String>[].obs;

  Future<void> createTicket({
    required String subject,
    required String description,
    required List<String> attachments,
  }) async {
    try {
      isLoading(true);

      final response = await _apiService.createTicket(
        subject: subject,
        description: description,
        attachments: attachments,
      );

      if (response.statusCode == 200) {
        print("Ticket created successfully");
      } else {
        print(
            "Failed to create ticket. Status code: ${response.statusCode}${response.body}");
      }
    } catch (e) {
      print("Exception while creating ticket: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> pickImageOrPDF() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
        allowMultiple: true,
      );

      if (result != null) {
        for (PlatformFile file in result.files) {
          if (file.extension == 'pdf') {
            _convertAndStorePDFAttachment(XFile(file.path!));
          } else {
            attachments.add(XFile(file.path!));
            await _convertAndStoreImageAttachment(XFile(file.path!));
          }
        }

        displayBase64Attachments();
      }
    } catch (e) {
      print("Exception while picking files: $e");
    }
  }

  Future<void> _convertAndStoreImageAttachment(XFile attachment) async {
    final bytes = await attachment.readAsBytes();

    final compressedBytes = await FlutterImageCompress.compressWithList(
      bytes,
      minHeight: 800,
      minWidth: 800,
      quality: 90,
      format: CompressFormat.jpeg,
    );

    final String base64String = 'data:${_getMimeType(attachment)};base64,' +
        base64Encode(compressedBytes);

    selectedAttachments.add(base64String);
  }

  Future<void> _convertAndStorePDFAttachment(XFile attachment) async {
    print("Handling PDF file: ${attachment.path}");
  }

  String _getMimeType(XFile file) {
    if (file.path.endsWith('.png')) {
      return 'image/png';
    } else if (file.path.endsWith('.jpg') || file.path.endsWith('.jpeg')) {
      return 'image/jpeg';
    } else if (file.path.endsWith('.pdf')) {
      return 'application/pdf';
    } else {
      return 'application/octet-stream';
    }
  }

  void displayBase64Attachments() {
    for (int i = 0; i < selectedAttachments.length; i++) {
      print("Attachment ${i + 1} base64: ${selectedAttachments[i]}");
    }
  }
}

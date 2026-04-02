import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/ucare/createTicket/create_ticket_controller.dart';

class CreateTicketView extends StatelessWidget {
  final CreateTicketController createTicketController =
      Get.put(CreateTicketController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Ticket'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
           
            ElevatedButton(
              onPressed: () {
                createTicketController.pickImageOrPDF();
              },
              child: Text('Pick Attachment'),
            ),
            SizedBox(height: 16),
            Obx(() {
              final attachments = createTicketController.attachments;
              return Row(
                children: [
                  for (int i = 0; i < attachments.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: _buildAttachmentWidget(attachments[i].path),
                    ),
                ],
              );
            }),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                createTicketController.displayBase64Attachments();
              },
              child: Text('Create Ticket'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentWidget(String filePath) {
    if (filePath.endsWith('.pdf')) {
      // Display PDF using flutter_pdfview
      return Container(
        height: 200,
        child: PDFView(
          filePath: filePath,
          enableSwipe: true,
          swipeHorizontal: true,
        ),
      );
    } else {
      // Display image using Image.file
      return Image.file(
        File(filePath),
        height: 200,
        width: 200,
      );
    }
  }
}

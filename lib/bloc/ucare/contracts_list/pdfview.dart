import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PDFViewer extends StatefulWidget {
  final String pdfUrl;

  PDFViewer({Key? key, required this.pdfUrl}) : super(key: key);

  @override
  State<PDFViewer> createState() => _PDFViewerState();
}

class _PDFViewerState extends State<PDFViewer> {
  late PdfViewerController _pdfViewerController;

  @override
  void initState() {
    _pdfViewerController = PdfViewerController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("PDF PDF PFD  ${widget.pdfUrl}");

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  _pdfViewerController.zoomLevel += 0.1;
                });
              },
              icon: Icon(Icons.zoom_in, color: Colors.white),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  _pdfViewerController.zoomLevel -= 0.1;
                });
              },
              icon: Icon(Icons.zoom_out, color: Colors.white),
            ),
          ],
        ),
        body: SfPdfViewer.network(
          canShowScrollHead: true,
          widget.pdfUrl,
          controller: _pdfViewerController,
        ),
      ),
    );
  }
}

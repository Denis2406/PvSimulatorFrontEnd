import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:printing/printing.dart';

class PdfViewer extends StatelessWidget {
  final String path;

  const PdfViewer({Key? key, required this.path}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Viewer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () {
              Printing.layoutPdf(
                  onLayout: (format) async => await File(path).readAsBytes());
            },
          ),
        ],
      ),
      body: PDFView(
        filePath: path,
      ),
    );
  }
}

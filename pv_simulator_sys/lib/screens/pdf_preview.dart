import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_pdfview/flutter_pdfview.dart';

class PdfViewerScreen extends StatefulWidget {
  final String path;

  const PdfViewerScreen({super.key, required this.path});

  @override
  _PdfViewerScreenState createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  bool _isSaved = false;
  bool _isUploading = false;

  static const storage = FlutterSecureStorage();

  // Function to store the token in secure storage
  // Future<void> storeToken(
  //   String token,
  // ) async {
  //   await storage.write(key: 'token', value: token);
  // }

  // // Function to get the token from secure storage (unchanged)
  // Future<String?> getToken() async {
  //   return await storage.read(key: 'token');
  // }

  Future<void> uploadPdf(String filePath, String fileName) async {
    setState(() {
      _isUploading = true;
    });

    const String apiUrl = 'https://10.38.239.170:7001/api/Pdf/save';

    try {
      // Read the file as bytes
      final file = File(filePath);
      if (!await file.exists()) {
        throw Exception('File does not exist at path: $filePath');
      }

      final pdfData = await file.readAsBytes();

      // Encode the data to base64
      final base64PdfData = base64Encode(pdfData);
      //final dateCreated = "";

      // Create the JSON payload
      Map<String, dynamic> jsonMap = {
        'FileName': fileName,
        'Data': base64PdfData,
        //'DateCreated': dateCreated,
      };
      String jsonString = jsonEncode(jsonMap);
      // String? token = await getToken();
      // if (token == null) {
      //   throw Exception('Token is null');
      // }
      // Send the JSON data to the server
      var response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          //'Authorization': 'Bearer $token',
        },
        body: jsonString,
      );

      if (response.statusCode == 200) {
        setState(() {
          _isSaved = true;
          _isUploading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PDF saved successfully')),
        );
      } else {
        setState(() {
          _isUploading = false;
        });
        print(response.body);
        print(response.statusCode);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('File already saved:'),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isUploading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
    }
  }

  Future<void> _showFileNameInputDialog() async {
    String? fileName;

    await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Enter File Name'),
          content: TextField(
            onChanged: (value) {
              fileName = value;
            },
            decoration: const InputDecoration(
                hintText: "File Name", labelText: "PDF Name"),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Save'),
              onPressed: () {
                Navigator.of(context).pop(fileName);
              },
            ),
          ],
        );
      },
    );

    if (fileName != null && fileName!.isNotEmpty) {
      await uploadPdf(widget.path, fileName!);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('File name cannot be empty')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Viewer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _isSaved || _isUploading
                ? null
                : () async {
                    await _showFileNameInputDialog();
                  },
          ),
        ],
      ),
      body: PDFView(
        filePath: widget.path,
        autoSpacing: true,
        enableSwipe: true,
        swipeHorizontal: false,
        pageFling: true,
        onError: (error) {
          print(error.toString());
        },
        onPageError: (page, error) {
          print('$page: ${error.toString()}');
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _isSaved || _isUploading
            ? null
            : () async {
                await _showFileNameInputDialog();
              },
        child: const Icon(Icons.save),
      ),
    );
  }
}

class PdfFile {
  final int id;
  final String fileName;
  final String data;
  final DateTime dateCreated;

  PdfFile({
    required this.id,
    required this.fileName,
    required this.data,
    required this.dateCreated,
  });

  factory PdfFile.fromJson(Map<String, dynamic> json) {
    return PdfFile(
      id: json['id'],
      fileName: json['fileName'],
      data: json['data'],
      dateCreated: json['dateCreated'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fileName': fileName,
      'data': data,
      'dateCreated': dateCreated,
    };
  }
}

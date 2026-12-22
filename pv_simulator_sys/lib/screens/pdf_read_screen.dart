import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:convert';
import 'dart:io';

import 'package:pv_simulator_sys/screens/pdf_preview.dart';
import 'package:pv_simulator_sys/screens/pv_size_calc.dart';

class PdfListScreen extends StatefulWidget {
  static const String routeName = "/pdf-read";

  const PdfListScreen({super.key});

  @override
  _PdfListScreenState createState() => _PdfListScreenState();
}

class _PdfListScreenState extends State<PdfListScreen> {
  late Future<List<PdfFile>> futurePdfFiles;

  @override
  void initState() {
    super.initState();
    futurePdfFiles = fetchPdfFiles();
  }

  Future<List<PdfFile>> fetchPdfFiles() async {
    final response =
        await http.get(Uri.parse('https://10.38.239.170:7001/api/Pdf/allPdfs'));

    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => PdfFile.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load PDF files');
    }
  }

  Future<void> deletePdfFile(int id) async {
    final String apiUrl = 'https://10.0.2.2:7001/api/Pdf/$id';

    final response = await http.delete(Uri.parse(apiUrl));

    if (response.statusCode == 204) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PDF deleted successfully'),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to delete PDF'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _showDeleteConfirmationDialog(int id) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Confirmation'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Are you sure you want to delete this PDF?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Delete'),
              onPressed: () async {
                Navigator.of(context).pop();
                await deletePdfFile(id);
                _refreshPdfFiles();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _refreshPdfFiles() async {
    setState(() {
      futurePdfFiles = fetchPdfFiles();
    });
  }

  Future<void> fetchAndOpenPdf(int id) async {
    final response =
        await http.get(Uri.parse('https://10.0.2.2:7001/api/Pdf/$id'));

    if (response.statusCode == 200) {
      final file = File('${(await getTemporaryDirectory()).path}/temp.pdf');
      await file.writeAsBytes(response.bodyBytes);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PdfViewerScreen(path: file.path),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to load PDF file'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Your PDF List'),
        backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: RefreshIndicator(
          onRefresh: _refreshPdfFiles,
          child: FutureBuilder<List<PdfFile>>(
            future: futurePdfFiles,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (snapshot.hasData) {
                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: const [
                            DataColumn(label: Text('Icon')),
                            DataColumn(label: Text('Filename')),
                            DataColumn(label: Text('Date Created')),
                            DataColumn(label: Text('Actions')),
                          ],
                          rows: snapshot.data!.map((pdfFile) {
                            return DataRow(cells: [
                              const DataCell(Icon(
                                Icons.picture_as_pdf,
                                color: Colors.purple,
                              )),
                              DataCell(Text(pdfFile.fileName)),
                              DataCell(Text(pdfFile.dateCreated != null
                                  ? DateFormat.yMMMd()
                                      .format(pdfFile.dateCreated!)
                                  : 'date not available why?')),
                              DataCell(Row(
                                children: [
                                  IconButton(
                                    color: Colors.blue,
                                    onPressed: () =>
                                        fetchAndOpenPdf(pdfFile.id),
                                    icon: const Icon(Icons.download),
                                  ),
                                  IconButton(
                                    color: Colors.green,
                                    onPressed: () =>
                                        fetchAndOpenPdf(pdfFile.id),
                                    icon: const Icon(Icons.read_more),
                                  ),
                                  IconButton(
                                    color: Colors.red,
                                    onPressed: () {
                                      _showDeleteConfirmationDialog(pdfFile.id);
                                    },
                                    icon: const Icon(Icons.delete),
                                  ),
                                ],
                              )),
                            ]);
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(
                              context, SolarPVCalculator.routeName);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
                          //iconColor: Color.fromARGB(40, 39, 8, 95),
                          backgroundColor:
                              const Color.fromARGB(255, 25, 11, 146),
                        ),
                        child: const Text(
                          'Return PV Simulator',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return const Center(child: Text('No PDF files found'));
              }
            },
          ),
        ),
      ),
    );
  }
}

class PdfFile {
  final int id;
  final String fileName;
  final DateTime? dateCreated;

  PdfFile({
    required this.id,
    required this.fileName,
    required this.dateCreated,
  });

  factory PdfFile.fromJson(Map<String, dynamic> json) {
    return PdfFile(
      id: json['id'],
      fileName: json['fileName'],
      dateCreated: parseDate(json['dateCreated']),
    );
  }

  static DateTime? parseDate(String? dateStr) {
    return dateStr != null ? DateTime.tryParse(dateStr) : null;
  }
}

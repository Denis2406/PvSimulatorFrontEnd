import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/providers/user_pdf_provider.dart';

class UserPdfScreen extends ConsumerWidget {
  static const String routeName = "/user_pdf";

  const UserPdfScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pdfState = ref.watch(pdfProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My PDFs'),
      ),
      body: pdfState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : pdfState.error != null
              ? Center(child: Text('Error: ${pdfState.error}'))
              : ListView.builder(
                  itemCount: pdfState.pdfs.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text('PDF ${pdfState.pdfs[index].id}'),
                      subtitle: Text(pdfState.pdfs[index].fileName),
                    );
                  },
                ),
    );
  }
}

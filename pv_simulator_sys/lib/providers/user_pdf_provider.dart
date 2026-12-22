import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/repositories/user_pdf_service.dart';
import 'package:pv_simulator_sys/screens/pdf_preview.dart';

final pdfProvider = StateNotifierProvider<PdfNotifier, PdfState>((ref) {
  return PdfNotifier();
});

// State class
class PdfState {
  final List<PdfFile> pdfs;
  final bool isLoading;
  final String? error;

  PdfState({required this.pdfs, required this.isLoading, this.error});

  PdfState copyWith({
    List<PdfFile>? pdfs,
    bool? isLoading,
    String? error,
  }) {
    return PdfState(
      pdfs: pdfs ?? this.pdfs,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class PdfNotifier extends StateNotifier<PdfState> {
  PdfNotifier() : super(PdfState(pdfs: [], isLoading: true)) {
    fetchPdfs();
  }

  final UserPdfService _apiService = UserPdfService();

  Future<void> fetchPdfs() async {
    state = state.copyWith(isLoading: true);
    try {
      final pdfs = await _apiService.fetchUserPdfs();
      state = state.copyWith(pdfs: pdfs, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }
}

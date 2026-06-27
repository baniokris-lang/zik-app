import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../diary/diary_entry_model.dart';

class PdfExportService {
  static Future<void> exportHistory(List<DiaryEntry> entries) async {
    final pdf = pw.Document();

    final font = await PdfGoogleFonts.notoSansRegular();
    final fontBold = await PdfGoogleFonts.notoSansBold();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          // Nagłówek
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'ZIK – Zdrowie Intymne Kobiet',
                    style: pw.TextStyle(
                      font: fontBold,
                      fontSize: 18,
                      color: const PdfColor.fromInt(0xFF7B4FA6),
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    'Historia objawów',
                    style: pw.TextStyle(font: font, fontSize: 13),
                  ),
                ],
              ),
              pw.Text(
                _formatDate(DateTime.now()),
                style: pw.TextStyle(font: font, fontSize: 11),
              ),
            ],
          ),
          pw.Divider(color: const PdfColor.fromInt(0xFF7B4FA6), thickness: 2),
          pw.SizedBox(height: 16),

          // Podsumowanie
          if (entries.isNotEmpty) ...[
            pw.Text(
              'Podsumowanie',
              style: pw.TextStyle(font: fontBold, fontSize: 14),
            ),
            pw.SizedBox(height: 8),
            pw.Row(
              children: [
                _summaryBox(
                    'Liczba wpisów', '${entries.length}', font, fontBold),
                pw.SizedBox(width: 12),
                _summaryBox(
                  'Średni ból',
                  (entries.map((e) => e.painLevel).reduce((a, b) => a + b) /
                          entries.length)
                      .toStringAsFixed(1),
                  font,
                  fontBold,
                ),
                pw.SizedBox(width: 12),
                _summaryBox(
                  'Średni nastrój',
                  (entries.map((e) => e.moodLevel).reduce((a, b) => a + b) /
                          entries.length)
                      .toStringAsFixed(1),
                  font,
                  fontBold,
                ),
              ],
            ),
            pw.SizedBox(height: 20),
          ],

          // Tabela wpisów
          pw.Text(
            'Dziennik wpisów',
            style: pw.TextStyle(font: fontBold, fontSize: 14),
          ),
          pw.SizedBox(height: 8),
          pw.Table(
            border: pw.TableBorder.all(
              color: const PdfColor.fromInt(0xFFE8DAEF),
              width: 0.5,
            ),
            columnWidths: {
              0: const pw.FlexColumnWidth(2),
              1: const pw.FlexColumnWidth(1),
              2: const pw.FlexColumnWidth(1),
              3: const pw.FlexColumnWidth(2),
              4: const pw.FlexColumnWidth(3),
            },
            children: [
              // Nagłówek tabeli
              pw.TableRow(
                decoration: const pw.BoxDecoration(
                  color: PdfColor.fromInt(0xFF7B4FA6),
                ),
                children: [
                  _tableHeader('Data', fontBold),
                  _tableHeader('Ból', fontBold),
                  _tableHeader('Nastrój', fontBold),
                  _tableHeader('Faza cyklu', fontBold),
                  _tableHeader('Notatki', fontBold),
                ],
              ),
              // Wiersze
              ...entries.map((e) => pw.TableRow(
                    decoration: pw.BoxDecoration(
                      color: entries.indexOf(e) % 2 == 0
                          ? const PdfColor.fromInt(0xFFFAF8FF)
                          : PdfColors.white,
                    ),
                    children: [
                      _tableCell(_formatDate(e.date), font),
                      _tableCell('${e.painLevel}/10', font),
                      _tableCell('${e.moodLevel}/10', font),
                      _tableCell(e.cyclePhase, font),
                      _tableCell(e.notes ?? '–', font),
                    ],
                  )),
            ],
          ),
          pw.SizedBox(height: 24),

          // Stopka
          pw.Divider(),
          pw.Text(
            'Dokument wygenerowany przez aplikację ZIK – Fundacja CentrumFeedbacku\ncenrumfeedbacku.pl',
            style: pw.TextStyle(
              font: font,
              fontSize: 9,
              color: PdfColors.grey600,
            ),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (_) async => pdf.save(),
      name: 'ZIK_Historia_${_formatDateFile(DateTime.now())}.pdf',
    );
  }

  static pw.Widget _summaryBox(
      String label, String value, pw.Font font, pw.Font fontBold) {
    return pw.Expanded(
      child: pw.Container(
        padding: const pw.EdgeInsets.all(10),
        decoration: const pw.BoxDecoration(
          color: PdfColor.fromInt(0xFFF3EEF9),
          borderRadius: pw.BorderRadius.all(pw.Radius.circular(8)),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(value,
                style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 16,
                    color: const PdfColor.fromInt(0xFF7B4FA6))),
            pw.Text(label, style: pw.TextStyle(font: font, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  static pw.Widget _tableHeader(String text, pw.Font fontBold) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: fontBold,
          fontSize: 10,
          color: PdfColors.white,
        ),
      ),
    );
  }

  static pw.Widget _tableCell(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: 10),
      ),
    );
  }

  static String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  static String _formatDateFile(DateTime date) {
    return '${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}';
  }
}

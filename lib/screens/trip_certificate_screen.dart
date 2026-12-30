import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:file_saver/file_saver.dart';
import 'dart:io' as io;

class TripCertificateScreen extends StatefulWidget {
  final Map<String, dynamic> booking;
  const TripCertificateScreen({super.key, required this.booking});

  @override
  State<TripCertificateScreen> createState() => _TripCertificateScreenState();
}

class _TripCertificateScreenState extends State<TripCertificateScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();

  Future<void> _shareAsImage() async {
    try {
      final image = await _screenshotController.capture(pixelRatio: 3.0);
      if (image != null) {
        final trip = widget.booking['trip'] ?? widget.booking['trips'] ?? {};
        final tripTitle = trip['title'] ?? widget.booking['trip_name'] ?? 'Expedition';
        final fileName = 'certificate_${widget.booking['id'] ?? DateTime.now().millisecondsSinceEpoch}.png';

        if (kIsWeb) {
          await FileSaver.instance.saveFile(
            name: fileName.replaceAll('.png', ''),
            bytes: image,
            ext: 'png',
            mimeType: MimeType.png,
          );
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Certificate image saved to downloads!'), backgroundColor: Colors.green),
            );
          }
          return;
        }

        final directory = await getTemporaryDirectory();
        final imagePath = await io.File('${directory.path}/$fileName').create();
        await imagePath.writeAsBytes(image);
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(imagePath.path)],
            text: 'Certificate of Appreciation: Finished $tripTitle with Trek with Mussafirr!',
          ),
        );
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to share image: $e'), backgroundColor: Colors.red));
    }
  }

  Future<void> _shareAsPdf() async {
    try {
      final image = await _screenshotController.capture(pixelRatio: 3.0);
      if (image == null) return;

      final pdf = pw.Document();
      final pdfImage = pw.MemoryImage(image);

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.zero,
          build: (pw.Context context) {
            return pw.Center(
              child: pw.Image(pdfImage, fit: pw.BoxFit.contain),
            );
          },
        ),
      );

      final trip = widget.booking['trip'] ?? widget.booking['trips'] ?? {};
      final tripTitle = trip['title'] ?? widget.booking['trip_name'] ?? 'Expedition';
      final fileName = 'certificate_${widget.booking['id'] ?? DateTime.now().millisecondsSinceEpoch}.pdf';
      final pdfBytes = await pdf.save();

      if (kIsWeb) {
        await Printing.layoutPdf(
          onLayout: (PdfPageFormat format) async => pdfBytes,
          name: fileName,
        );
        return;
      }

      final directory = await getTemporaryDirectory();
      final file = io.File('${directory.path}/$fileName');
      await file.writeAsBytes(pdfBytes);

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: 'Official Certificate of Appreciation PDF - $tripTitle',
        ),
      );
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to generate PDF: $e'), backgroundColor: Colors.red));
    }
  }

  void _showShareOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (sheetCtx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Save & Share Certificate', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              const Text('Choose your preferred certificate format:', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 16),
              ListTile(
                leading: const CircleAvatar(backgroundColor: Color(0xFFE3F2FD), child: Icon(Icons.image_outlined, color: Colors.blue)),
                title: Text(kIsWeb ? 'Download High-Resolution Image (PNG)' : 'Share as High-Resolution Image', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: const Text('Ideal for WhatsApp Status, Instagram & Social Media', style: TextStyle(fontSize: 11, color: Colors.grey)),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _shareAsImage();
                },
              ),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(backgroundColor: Color(0xFFFFEBEE), child: Icon(Icons.picture_as_pdf_outlined, color: Colors.red)),
                title: Text(kIsWeb ? 'Print / Download Official PDF' : 'Share as Official PDF Document', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: const Text('Printable high-quality A4 vector PDF format', style: TextStyle(fontSize: 11, color: Colors.grey)),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _shareAsPdf();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trip = widget.booking['trip'] ?? widget.booking['trips'] ?? {};
    final user = widget.booking['profiles'] ?? {};
    
    // 1. Participant Name Mapping
    String userName = widget.booking['hiker_name'] ?? user['full_name'] ?? '';
    if (userName.isEmpty && widget.booking['traveler_details'] is List && (widget.booking['traveler_details'] as List).isNotEmpty) {
      final first = (widget.booking['traveler_details'] as List).first;
      if (first is Map && first['name'] != null) {
        userName = first['name'].toString();
      }
    }
    if (userName.isEmpty) userName = 'Adventurer';

    // 2. Trip Title Mapping
    final tripName = (trip['title'] ?? widget.booking['trip_name'] ?? 'Himalayan Expedition').toString();

    // 3. Peak Elevation / Altitude Mapping
    final height = (trip['max_height'] ?? trip['peak_elevation'] ?? trip['altitude'] ?? '14,000 ft').toString();

    // 4. Duration Mapping
    final duration = (trip['duration'] ?? '6 Days / 5 Nights').toString();

    // 5. Difficulty Mapping
    final difficulty = (trip['difficulty'] ?? 'Moderate').toString();
    
    // 6. Dates Mapping from booking
    DateTime startDate = DateTime.now();
    try {
      final rawDate = widget.booking['trip_date'] ?? widget.booking['booking_date'];
      if (rawDate != null) {
        startDate = DateTime.parse(rawDate.toString());
      }
    } catch (_) {}

    final regexDays = RegExp(r'\d+');
    final match = regexDays.firstMatch(duration);
    final daysCount = match != null ? (int.tryParse(match.group(0)!) ?? 5) : 5;
    final endDate = startDate.add(Duration(days: daysCount > 1 ? daysCount - 1 : 1));

    final dateFromStr = DateFormat('dd MMM yyyy').format(startDate);
    final dateToStr = DateFormat('dd MMM yyyy').format(endDate);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          'CERTIFICATE OF APPRECIATION',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 1.5, color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white),
            tooltip: 'Share Certificate (Image / PDF)',
            onPressed: _showShareOptions,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: FadeInUp(
              duration: const Duration(milliseconds: 400),
              child: Screenshot(
                controller: _screenshotController,
                child: AspectRatio(
                  aspectRatio: 738 / 1024, // Exact certificate image dimensions (738 x 1024)
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBFBFB),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.35),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        )
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.maxWidth;
                        final h = constraints.maxHeight;

                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            // 1. Background Template
                            Image.asset(
                              'assets/images/certificate_bg.png',
                              fit: BoxFit.fill,
                              errorBuilder: (context, error, stackTrace) => Container(
                                color: const Color(0xFFFBFBFB),
                              ),
                            ),

                            // 2. Participant Name Line (Mr/Mrs/Miss ______) -> Underline is at Y=406 (0.3965), X=258..630 (0.350..0.854)
                            Positioned(
                              top: h * 0.350,
                              left: w * 0.355,
                              right: w * 0.145,
                              height: h * 0.046,
                              child: Container(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  userName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.marckScript(
                                    fontSize: (w * 0.048).clamp(15.0, 26.0),
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0D47A1),
                                  ),
                                ),
                              ),
                            ),

                            // 3. Trek / Trip Title Line (for successfully completing the ______) -> Underline is at Y=443 (0.4326), X=330..601 (0.447..0.814)
                            Positioned(
                              top: h * 0.388,
                              left: w * 0.450,
                              right: w * 0.180,
                              height: h * 0.044,
                              child: Container(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  tripName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.marckScript(
                                    fontSize: (w * 0.042).clamp(13.0, 23.0),
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0D47A1),
                                  ),
                                ),
                              ),
                            ),

                            // 4. Start Date Line (from ______) -> Underline is at Y=518 (0.5059), X=205..352 (0.278..0.477)
                            Positioned(
                              top: h * 0.468,
                              left: w * 0.278,
                              width: w * 0.200,
                              height: h * 0.038,
                              child: Container(
                                alignment: Alignment.bottomCenter,
                                child: Text(
                                  dateFromStr,
                                  maxLines: 1,
                                  overflow: TextOverflow.visible,
                                  softWrap: false,
                                  style: GoogleFonts.marckScript(
                                    fontSize: (w * 0.029).clamp(9.5, 15.0),
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0D47A1),
                                  ),
                                ),
                              ),
                            ),

                            // 5. End Date Line (to ______) -> Underline is at Y=518 (0.5059), X=380..527 (0.515..0.714)
                            Positioned(
                              top: h * 0.468,
                              left: w * 0.515,
                              width: w * 0.200,
                              height: h * 0.038,
                              child: Container(
                                alignment: Alignment.bottomCenter,
                                child: Text(
                                  dateToStr,
                                  maxLines: 1,
                                  overflow: TextOverflow.visible,
                                  softWrap: false,
                                  style: GoogleFonts.marckScript(
                                    fontSize: (w * 0.029).clamp(9.5, 15.0),
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0D47A1),
                                  ),
                                ),
                              ),
                            ),

                            // 6. Max Altitude Line (Max Altitude : ______) -> Underline is at Y=555 (0.5420), X=284..519 (0.385..0.703)
                            Positioned(
                              top: h * 0.504,
                              left: w * 0.388,
                              right: w * 0.295,
                              height: h * 0.040,
                              child: Container(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  height,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.marckScript(
                                    fontSize: (w * 0.036).clamp(11.0, 19.0),
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0D47A1),
                                  ),
                                ),
                              ),
                            ),

                            // 7. Trek Grade Single Green Tick Overlay (Trek Grade : Easy/Moderate/Hard) -> Text is at Y=577..590 (0.563..0.576)
                            // Easy: X=316..350 (0.428..0.474), Moderate: X=360..435 (0.488..0.589), Hard: X=440..478 (0.596..0.648)
                            ..._buildGradeCheckmarks(difficulty, w, h),

                            // 8. Duration Line (Duration : ______) -> Underline is at Y=630 (0.6152), X=304..469 (0.412..0.635)
                            Positioned(
                              top: h * 0.577,
                              left: w * 0.415,
                              right: w * 0.360,
                              height: h * 0.040,
                              child: Container(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  duration,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.marckScript(
                                    fontSize: (w * 0.036).clamp(11.0, 19.0),
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0D47A1),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildGradeCheckmarks(String difficulty, double w, double h) {
    final diffLower = difficulty.toLowerCase();
    final bool isEasy = diffLower.contains('easy');
    final bool isMod = diffLower.contains('mod');

    double leftPos = w * 0.530; // Default Moderate center

    if (isEasy) {
      leftPos = w * 0.445; // Easy center
    } else if (isMod) {
      leftPos = w * 0.530; // Moderate center
    } else {
      leftPos = w * 0.615; // Hard center
    }

    return [
      Positioned(
        top: h * 0.552,
        left: leftPos,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_circle,
            size: (w * 0.030).clamp(14.0, 19.0),
            color: const Color(0xFF2E7D32), // Single consistent green filled checkmark
          ),
        ),
      ),
    ];
  }
}
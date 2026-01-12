import 'dart:async'; // أضيفي هذه import
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:project1/service/generateotp_service.dart';
import 'package:project1/view/verificatio_confirm_order_page.dart';

class MobileScannerWithOverlay extends StatefulWidget {
  const MobileScannerWithOverlay({super.key, required this.orderId});
  final int orderId;

  @override
  State<MobileScannerWithOverlay> createState() =>
      _MobileScannerWithOverlayState();
}

class _MobileScannerWithOverlayState extends State<MobileScannerWithOverlay>
    with SingleTickerProviderStateMixin {
  Barcode? _barcode;
  late final AnimationController _animationController;
  final MobileScannerController _controller = MobileScannerController(
      torchEnabled: false, formats: [BarcodeFormat.qrCode]);

  // متغيرات جديدة لمنع التكرار
  String? _lastScannedBarcode;
  DateTime? _lastScanTime;
  final Duration _scanCooldown = Duration(seconds: 3); // فترة تبريد بين المسحات

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleBarcode(BarcodeCapture barcodes) async {
    if (barcodes.barcodes.isEmpty) return;
    final barcode = barcodes.barcodes.first;
    final raw = barcode.rawValue ?? "";

    // منع معالجة نفس الباركود بشكل متكرر
    final now = DateTime.now();
    if (_lastScannedBarcode == raw &&
        _lastScanTime != null &&
        now.difference(_lastScanTime!) < _scanCooldown) {
      return; // تجاهل إذا كان نفس الباركود خلال فترة التبريد
    }

    // تحديث آخر باركود ووقت المسح
    _lastScannedBarcode = raw;
    _lastScanTime = now;

    print("QR DATA: $raw");
    print("Order ID: ${widget.orderId}");

    try {
      // الحالة: QR عبارة عن UUID
      if (RegExp(
              r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$')
          .hasMatch(raw)) {
        final qrCodeText = raw;
        final orderId = widget.orderId.toString();

        print("Order ID: $orderId, QR Code Text: $qrCodeText");

        // استدعاء API باستخدام qr_code_text
        final result = await GenerateOTP(orderId, qrCodeText);

        if (result['success'] == true) {
          if (mounted) {
            // إيقاف الماسح الضوئي بعد نجاح المسح
            _controller.stop();
            _animationController.stop();

            ScaffoldMessenger.of(context).showSnackBar(
             const SnackBar(
                content: Text("OTP generated, Pleas order it from the system"),
                duration: Duration(seconds: 5),
                backgroundColor: Colors.green,
              ),
            );

            // الانتقال إلى صفحة إدخال OTP بعد تأخير بسيط
            Future.delayed(Duration(seconds: 1), () {
              if (mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VerificatioConfirmOrderPage(
                      id: orderId,
                      tableId: qrCodeText,
                      orderId: orderId,
                    ),
                  ),
                );
              }
            });
          }
        } else {
          String errorMessage = result['message'] ?? ' Faild in confirm   ';

          if (result['statusCode'] == 404) {
            errorMessage = " No QR Code Found";
          } else if (result['statusCode'] == 400) {
            errorMessage = "   QR code already used   ";
          }

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                duration: Duration(seconds: 3),

              ),
            );
          }
        }
        return;
      }

      // إذا ما انطبقت أي حالة
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(
            content: Text("Invalid QR Code  "),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      print("QR decode error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Ther is a mistack in QR Code"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _resetScanner() {
    setState(() => _barcode = null);
    _lastScannedBarcode = null; // إعادة تعيين آخر باركود مسح
    _controller.start();
    _animationController.repeat(reverse: true);
  }

  Widget _barcodePreview(Barcode? value) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        value?.displayValue ?? 'Center QR code here',
        textAlign: TextAlign.center,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        style: const TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF436850),
        title: const Text(
          "QR Scanner",
          style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 30),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            size: 30,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Colors.black,
      floatingActionButton: _barcode != null
          ? FloatingActionButton(
              backgroundColor: const Color(0xFF436850),
              onPressed: _resetScanner,
              child: const Icon(Icons.refresh, size: 30),
            )
          : null,
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _handleBarcode,
          ),

          // Overlay مربع المسح
          Center(
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                margin: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFF436850),
                    width: 3,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, _) => CustomPaint(
                    painter: _ScannerLinePainter(
                      _animationController.value,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // مربع النتائج
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: _barcodePreview(_barcode),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScannerLinePainter extends CustomPainter {
  final double progress;
  final Color color;

  _ScannerLinePainter(this.progress, {required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..shader = LinearGradient(
        colors: [color, Colors.transparent],
        stops: [0.1, 1.0],
      ).createShader(Rect.fromLTRB(0, 0, size.width, size.height));

    final y = size.height * progress;
    canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
  }

  @override
  bool shouldRepaint(covariant _ScannerLinePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

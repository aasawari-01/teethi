import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import '../../../../constants/colors.dart';

class ToothDiagramWithMarkers extends StatefulWidget {
  final Set<String> selectedTeeth; // Format: "Upper 3", "Lower 14", etc.
  final ImageProvider imageProvider;
  final void Function()? onTap;
  const ToothDiagramWithMarkers({
    required this.selectedTeeth,
    required this.imageProvider,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  State<ToothDiagramWithMarkers> createState() => _ToothDiagramWithMarkersState();
}

class _ToothDiagramWithMarkersState extends State<ToothDiagramWithMarkers> {
  ui.Image? _diagramImage;
  ImageStream? _imageStream;
  ImageStreamListener? _imageListener;

  // Positions for all teeth (using Universal Numbering System)
  final Map<String, Offset> toothPositions = {
    // Upper Right (1-8)
    '1': const Offset(0.11, 0.46),  // Third Molar (Wisdom)
    '2': const Offset(0.12, 0.39),  // Second Molar
    '3': const Offset(0.135, 0.31),  // First Molar
    '4': const Offset(0.17, 0.23),  // Second Premolar
    '5': const Offset(0.21, 0.18),  // First Premolar
    '6': const Offset(0.26, 0.13),  // Canine
    '7': const Offset(0.35, 0.10),  // Lateral Incisor
    '8': const Offset(0.43, 0.09),  // Central Incisor

    // Upper Left (9-16)
    '9': const Offset(0.54, 0.09),  // Central Incisor
    '10': const Offset(0.62, 0.10), // Lateral Incisor
    '11': const Offset(0.69, 0.13), // Canine
    '12': const Offset(0.75, 0.18), // First Premolar
    '13': const Offset(0.78, 0.24), // Second Premolar
    '14': const Offset(0.82, 0.31), // First Molar
    '15': const Offset(0.85, 0.39), // Second Molar
    '16': const Offset(0.87, 0.46), // Third Molar (Wisdom)

    // Lower Left (17-24)
    '17': const Offset(0.1, 0.57), // Third Molar (Wisdom)
    '18': const Offset(0.14, 0.65), // Second Molar
    '19': const Offset(0.18, 0.74), // First Molar
    '20': const Offset(0.22, 0.805), // Second Premolar
    '21': const Offset(0.26, 0.85), // First Premolar
    '22': const Offset(0.32, 0.89), // Canine
    '23': const Offset(0.38, 0.91), // Lateral Incisor
    '24': const Offset(0.45, 0.92), // Central Incisor

    // Lower Right (25-32)
    '25': const Offset(0.52, 0.915), // Central Incisor
    '26': const Offset(0.59, 0.91), // Lateral Incisor
    '27': const Offset(0.66, 0.89), // Canine
    '28': const Offset(0.71, 0.85), // First Premolar
    '29': const Offset(0.77, 0.80), // Second Premolar
    '30': const Offset(0.80, 0.73), // First Molar
    '31': const Offset(0.85, 0.65), // Second Molar
    '32': const Offset(0.89, 0.57), // Third Molar (Wisdom)
  };

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  void _loadImage() {
    _imageStream = widget.imageProvider.resolve(ImageConfiguration.empty);
    _imageListener = ImageStreamListener(_updateImage);
    _imageStream!.addListener(_imageListener!);
  }

  void _updateImage(ImageInfo info, bool _) {
    if (mounted) {
      setState(() {
        _diagramImage = info.image;
      });
    }
  }

  @override
  void dispose() {
    _imageStream?.removeListener(_imageListener!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgColor,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0x40C7C7C7),
            blurRadius: 25,
            offset: Offset(0, 0),
          ),
        ],
      ),
      padding: EdgeInsets.all(16),
      child: AspectRatio(
        aspectRatio: 0.8,
        child: GestureDetector(
          onTap: widget.onTap,
          child: CustomPaint(
            painter: _ToothPainter(
              diagramImage: _diagramImage,
              selectedTeeth: widget.selectedTeeth,
              toothPositions: toothPositions,
            ),
          ),
        ),
      ),
    );
  }
}

class _ToothPainter extends CustomPainter {
  final ui.Image? diagramImage;
  final Set<String> selectedTeeth; // Format: "Upper 3", "Lower 14", etc.
  final Map<String, Offset> toothPositions;

  _ToothPainter({
    required this.diagramImage,
    required this.selectedTeeth,
    required this.toothPositions,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (diagramImage == null) return;

    // Draw the image (centered and scaled to fit)
    final imageRatio = diagramImage!.width / diagramImage!.height;
    final canvasRatio = size.width / size.height;

    Rect destRect;
    if (canvasRatio > imageRatio) {
      final imageHeight = size.height;
      final imageWidth = imageHeight * imageRatio;
      destRect = Rect.fromLTWH(
        (size.width - imageWidth) / 2,
        0,
        imageWidth,
        imageHeight,
      );
    } else {
      final imageWidth = size.width;
      final imageHeight = imageWidth / imageRatio;
      destRect = Rect.fromLTWH(
        0,
        (size.height - imageHeight) / 2,
        imageWidth,
        imageHeight,
      );
    }

    canvas.drawImageRect(
      diagramImage!,
      Rect.fromLTWH(0, 0, diagramImage!.width.toDouble(), diagramImage!.height.toDouble()),
      destRect,
      Paint(),
    );

    // Draw tooth markers
    final markerRadius = min(size.width, size.height) * 0.015;
    final paint = Paint()..color = Colors.red;
    final borderPaint = Paint()
      ..color = AppColors.bgColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (final tooth in selectedTeeth) {
      final parts = tooth.split(' ');
      final jaw = parts[0]; // "Upper" or "Lower"
      final number = parts[1]; // Tooth number as string

      // Convert to Universal Numbering System
      String? toothId;
      if (jaw == 'Upper') {
        toothId = number; // Already matches Universal System (1-16)
      } else if (jaw == 'Lower') {
        // Convert to Universal System (17-32)
        final lowerNumber = int.tryParse(number);
        if (lowerNumber != null && lowerNumber >= 1 && lowerNumber <= 16) {
          toothId = (lowerNumber + 16).toString();
        }
      }

      if (toothId != null && toothPositions.containsKey(toothId)) {
        final position = toothPositions[toothId]!;
        final pixelPosition = Offset(
          destRect.left + (position.dx * destRect.width),
          destRect.top + (position.dy * destRect.height),
        );

        canvas.drawCircle(pixelPosition, markerRadius, paint);
        canvas.drawCircle(pixelPosition, markerRadius, borderPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_ToothPainter oldDelegate) {
    return oldDelegate.diagramImage != diagramImage ||
        oldDelegate.selectedTeeth != selectedTeeth;
  }
}
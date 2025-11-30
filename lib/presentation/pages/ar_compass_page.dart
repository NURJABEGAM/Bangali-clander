import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:camera/camera.dart';
import '../providers/location_provider.dart';
import '../widgets/glass_card.dart';
import '../../core/themes/app_theme.dart';
import '../../domain/entities/ar_compass_data.dart';
import 'dart:math' as math;

class ARCompassPage extends ConsumerStatefulWidget {
  const ARCompassPage({super.key});

  @override
  ConsumerState<ARCompassPage> createState() => _ARCompassPageState();
}

class _ARCompassPageState extends ConsumerState<ARCompassPage> {
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  ARCompassData? _compassData;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _initializeCompass();
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isNotEmpty) {
        _cameraController = CameraController(
          cameras.first, // Use back camera
          ResolutionPreset.high,
          enableAudio: false,
        );
        
        await _cameraController!.initialize();
        
        if (mounted) {
          setState(() {
            _isCameraInitialized = true;
          });
        }
      }
    } catch (e) {
      print('Camera initialization error: $e');
    }
  }

  void _initializeCompass() {
    // Mock compass data - in real app, use device sensors
    _compassData = ARCompassData(
      heading: 0.0,
      pitch: 0.0,
      roll: 0.0,
      qiblaAngle: _calculateQiblaAngle(),
      pujaDirection: _calculatePujaDirection(),
      isFacingQibla: false,
      isFacingPuja: false,
      cardinalDirection: 'উত্তর',
    );

    // Simulate compass updates
    Stream.periodic(const Duration(milliseconds: 16), (index) => index)
        .listen((_) {
      if (mounted) {
        setState(() {
          _compassData = _updateCompassData(_compassData!);
        });
      }
    });
  }

  ARCompassData _updateCompassData(ARCompassData current) {
    final newHeading = (current.heading + 1) % 360;
    final cardinalDirection = _getCardinalDirection(newHeading);
    
    return ARCompassData(
      heading: newHeading,
      pitch: current.pitch,
      roll: current.roll,
      qiblaAngle: current.qiblaAngle,
      pujaDirection: current.pujaDirection,
      isFacingQibla: _isFacingDirection(newHeading, current.qiblaAngle),
      isFacingPuja: current.pujaDirection != null 
          ? _isFacingDirection(newHeading, current.pujaDirection!)
          : false,
      cardinalDirection: cardinalDirection,
    );
  }

  double _calculateQiblaAngle() {
    final location = ref.read(locationStateProvider).location;
    if (location == null) return 0.0;
    
    // Simplified Qibla calculation
    // Kaaba coordinates: 21.4225° N, 39.8262° E
    final kaabaLat = 21.4225;
    final kaabaLng = 39.8262;
    
    final deltaLng = kaabaLng - location.longitude;
    final lat1 = location.latitude * (3.14159 / 180);
    final lat2 = kaabaLat * (3.14159 / 180);
    final deltaLngRad = deltaLng * (3.14159 / 180);
    
    final y = math.sin(deltaLngRad);
    final x = math.cos(lat1) * math.tan(lat2) - math.sin(lat1) * math.cos(deltaLngRad);
    
    final qiblaRad = math.atan2(y, x);
    var qiblaDeg = qiblaRad * (180 / 3.14159);
    qiblaDeg = (qiblaDeg + 360) % 360;
    
    return qiblaDeg;
  }

  double? _calculatePujaDirection() {
    final location = ref.read(locationStateProvider).location;
    if (location == null) return null;
    
    // Simplified Puja direction (generally East for most Hindu rituals)
    return 90.0; // East
  }

  bool _isFacingDirection(double heading, double targetDirection) {
    final difference = (heading - targetDirection).abs();
    return difference <= 10 || difference >= 350; // Within 10 degrees
  }

  String _getCardinalDirection(double heading) {
    if (heading >= 337.5 || heading < 22.5) return 'উত্তর';
    if (heading >= 22.5 && heading < 67.5) return 'উত্তর-পূর্ব';
    if (heading >= 67.5 && heading < 112.5) return 'পূর্ব';
    if (heading >= 112.5 && heading < 157.5) return 'দক্ষিণ-পূর্ব';
    if (heading >= 157.5 && heading < 202.5) return 'দক্ষিণ';
    if (heading >= 202.5 && heading < 247.5) return 'দক্ষিণ-পশ্চিম';
    if (heading >= 247.5 && heading < 292.5) return 'পশ্চিম';
    return 'উত্তর-পশ্চিম';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: Stack(
        children: [
          // Camera Background
          if (_isCameraInitialized && _cameraController != null)
            SizedBox.expand(
              child: CameraPreview(_cameraController!),
            )
          else
            Container(
              decoration: BoxDecoration(
                gradient: theme.brightness == Brightness.dark
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF000000),
                          Color(0xFF1A1A2E),
                          Color(0xFF16213E),
                        ],
                      )
                    : const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF667EEA),
                          Color(0xFF764BA2),
                          Color(0xFF6366F1),
                        ],
                      ),
              ),
            ),
          
          // AR Overlay
          if (_compassData != null)
            _buildAROverlay(theme),
          
          // Header
          _buildHeader(theme),
          
          // Bottom Info Panel
          _buildBottomPanel(theme),
        ],
      ),
    );
  }

  Widget _buildAROverlay(ThemeData theme) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Compass Circle
          Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: CustomPaint(
              painter: CompassPainter(_compassData!),
            ),
          ),
          
          // Center Marker
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Qibla Indicator
          if (_compassData!.qiblaAngle != null)
            Positioned(
              top: 20,
              child: Transform.rotate(
                angle: (_compassData!.qiblaAngle - _compassData!.heading) * (3.14159 / 180),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'কিবলা',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'NotoSansBengali',
                    ),
                  ),
                ),
              ),
            ),
          
          // Puja Direction Indicator
          if (_compassData!.pujaDirection != null)
            Positioned(
              bottom: 20,
              child: Transform.rotate(
                angle: (_compassData!.pujaDirection! - _compassData!.heading) * (3.14159 / 180),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'পূজা',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'NotoSansBengali',
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              Expanded(
                child: GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.explore,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _compassData?.cardinalDirection ?? '...',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'NotoSansBengali',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(_compassData?.heading ?? 0).toStringAsFixed(1)}°',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Icon(
                Icons.camera,
                color: Colors.white,
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomPanel(ThemeData theme) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Direction Status
              Row(
                children: [
                  Expanded(
                    child: GlassCard(
                      child: Column(
                        children: [
                          Icon(
                            Icons.mosque,
                            color: _compassData?.isFacingQibla == true 
                                ? Colors.green 
                                : Colors.white70,
                            size: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'কিবলার দিকে',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white70,
                              fontFamily: 'NotoSansBengali',
                            ),
                          ),
                          Text(
                            _compassData?.isFacingQibla == true ? 'হ্যাঁ' : 'না',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: _compassData?.isFacingQibla == true 
                                  ? Colors.green 
                                  : Colors.white70,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 8),
                  
                  Expanded(
                    child: GlassCard(
                      child: Column(
                        children: [
                          Icon(
                            Icons.temple_hindu,
                            color: _compassData?.isFacingPuja == true 
                                ? Colors.orange 
                                : Colors.white70,
                            size: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'পূজার দিকে',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white70,
                              fontFamily: 'NotoSansBengali',
                            ),
                          ),
                          Text(
                            _compassData?.isFacingPuja == true ? 'হ্যাঁ' : 'না',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: _compassData?.isFacingPuja == true 
                                  ? Colors.orange 
                                  : Colors.white70,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Instructions
              GlassCard(
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.white70,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'ফোনটি ধরে ঘুরিয়ে কিবলা এবং পূজার সঠিক দিক খুঁজুন',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                          fontFamily: 'NotoSansBengali',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CompassPainter extends CustomPainter {
  final ARCompassData compassData;

  CompassPainter(this.compassData);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw compass directions
    final directions = [
      {'text': 'N', 'angle': 0, 'color': Colors.red},
      {'text': 'E', 'angle': 90, 'color': Colors.green},
      {'text': 'S', 'angle': 180, 'color': Colors.blue},
      {'text': 'W', 'angle': 270, 'color': Colors.yellow},
    ];

    for (final direction in directions) {
      final angle = (direction['angle']! - compassData.heading) * (3.14159 / 180);
      final x = center.dx + radius * 0.8 * math.sin(angle);
      final y = center.dy - radius * 0.8 * math.cos(angle);

      final textPainter = TextPainter(
        text: TextSpan(
          text: direction['text'] as String,
          style: TextStyle(
            color: direction['color'] as Color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          x - textPainter.width / 2,
          y - textPainter.height / 2,
        ),
      );
    }

    // Draw degree marks
    for (int i = 0; i < 360; i += 30) {
      final angle = (i - compassData.heading) * (3.14159 / 180);
      final startRadius = radius * 0.9;
      final endRadius = radius * (i % 90 == 0 ? 0.95 : 0.925);
      
      final startX = center.dx + startRadius * math.sin(angle);
      final startY = center.dy - startRadius * math.cos(angle);
      final endX = center.dx + endRadius * math.sin(angle);
      final endY = center.dy - endRadius * math.cos(angle);

      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
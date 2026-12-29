import 'package:flutter/material.dart';

/// Lớp phủ hiệu ứng shimmer (vệt sáng chạy ngang) cho các khung xương.
///
/// Dùng [ShaderMask] với gradient dịch chuyển theo [progress] nên khung xương
/// "chạy" như đang tải thay vì đứng yên.
class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    required this.child,
    required this.progress,
    this.baseColor = const Color(0xFFE8EAF3),
    this.highlightColor = const Color(0xFFF7F7FA),
  });

  /// Nội dung cần phủ shimmer.
  final Widget child;

  /// Tiến trình animation (0 → 1), quyết định vị trí vệt sáng.
  final double progress;

  /// Màu nền của khung xương.
  final Color baseColor;

  /// Màu vệt sáng.
  final Color highlightColor;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (bounds) {
        // Vệt sáng rộng 40% chiều rộng, chạy từ -40% → 140%.
        final start = -0.4 + progress * 1.8;
        return LinearGradient(
          colors: [
            baseColor,
            highlightColor,
            baseColor,
          ],
          stops: const [0.0, 0.5, 1.0],
          begin: Alignment(start - 1, 0),
          end: Alignment(start + 1, 0),
        ).createShader(bounds);
      },
      child: child,
    );
  }
}

/// Lớp bọc [ShimmerBox] với vệt sáng chạy liên tục.
///
/// Tự quản lý [AnimationController] nên chỉ cần truyền nội dung cần phủ.
class AnimatedShimmer extends StatefulWidget {
  const AnimatedShimmer({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1400),
    this.baseColor = const Color(0xFFE8EAF3),
    this.highlightColor = const Color(0xFFF7F7FA),
  });

  /// Nội dung cần phủ shimmer.
  final Widget child;

  /// Thời gian chạy 1 vòng shimmer.
  final Duration duration;

  /// Màu nền của khung xương.
  final Color baseColor;

  /// Màu vệt sáng.
  final Color highlightColor;

  @override
  State<AnimatedShimmer> createState() => _AnimatedShimmerState();
}

class _AnimatedShimmerState extends State<AnimatedShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => ShimmerBox(
        progress: _controller.value,
        baseColor: widget.baseColor,
        highlightColor: widget.highlightColor,
        child: child!,
      ),
      child: widget.child,
    );
  }
}

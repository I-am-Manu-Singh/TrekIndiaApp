import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Displays a trek image from [primaryUrl] (typically Supabase Storage) and
/// automatically retries each non-empty URL in [fallbackUrls] if loading fails.
class TrekNetworkImage extends StatefulWidget {
  final String primaryUrl;
  final List<String> fallbackUrls;
  final BoxFit fit;
  final double? width;
  final double? height;
  final int? maxWidthDiskCache;
  final int? maxHeightDiskCache;
  final int? memCacheWidth;
  final int? memCacheHeight;
  final Widget Function(BuildContext context, String url)? placeholder;
  final Widget Function(BuildContext context)? errorBuilder;

  const TrekNetworkImage({
    super.key,
    required this.primaryUrl,
    this.fallbackUrls = const [],
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.maxWidthDiskCache,
    this.maxHeightDiskCache,
    this.memCacheWidth,
    this.memCacheHeight,
    this.placeholder,
    this.errorBuilder,
  });

  @override
  State<TrekNetworkImage> createState() => _TrekNetworkImageState();
}

class _TrekNetworkImageState extends State<TrekNetworkImage> {
  late List<String> _candidates;
  int _attemptIndex = 0;

  @override
  void initState() {
    super.initState();
    _buildCandidates();
  }

  @override
  void didUpdateWidget(covariant TrekNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.primaryUrl != widget.primaryUrl ||
        oldWidget.fallbackUrls != widget.fallbackUrls) {
      _buildCandidates();
    }
  }

  static bool _isKnownWebBlockedUrl(String url) {
    if (!kIsWeb) return false;
    final lower = url.toLowerCase();
    return lower.contains('lookaside.fbsbx.com') ||
        lower.contains('lookaside.instagram.com');
  }

  void _buildCandidates() {
    final seen = <String>{};
    final list = <String>[];
    for (final raw in [widget.primaryUrl, ...widget.fallbackUrls]) {
      final url = raw.trim();
      if (url.isNotEmpty && !_isKnownWebBlockedUrl(url) && seen.add(url)) {
        list.add(url);
      }
    }
    _candidates = list;
    _attemptIndex = 0;
  }

  void _retryNext() {
    if (!mounted) return;
    if (_attemptIndex + 1 < _candidates.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _attemptIndex + 1 < _candidates.length) {
          setState(() => _attemptIndex++);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_candidates.isEmpty || _attemptIndex >= _candidates.length) {
      return widget.errorBuilder?.call(context) ?? const SizedBox.shrink();
    }

    final currentUrl = _candidates[_attemptIndex];
    final hasNext = _attemptIndex + 1 < _candidates.length;

    return CachedNetworkImage(
      key: ValueKey(currentUrl),
      imageUrl: currentUrl,
      width: widget.width,
      height: widget.height,
      fit: widget.fit,
      maxWidthDiskCache: widget.maxWidthDiskCache,
      maxHeightDiskCache: widget.maxHeightDiskCache,
      memCacheWidth: widget.memCacheWidth,
      memCacheHeight: widget.memCacheHeight,
      fadeInDuration: const Duration(milliseconds: 120),
      fadeOutDuration: const Duration(milliseconds: 80),
      placeholder: widget.placeholder,
      errorWidget: (ctx, url, error) {
        if (hasNext) {
          _retryNext();
          return widget.placeholder?.call(ctx, url) ??
              Container(color: Colors.grey[200]);
        }
        return widget.errorBuilder?.call(ctx) ?? const SizedBox.shrink();
      },
    );
  }
}


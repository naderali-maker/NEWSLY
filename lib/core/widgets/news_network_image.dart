import 'package:flutter/material.dart';

/// Displays a network article image with graceful fallback for null, empty,
/// loading, or failed image URLs.
class NewsNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color placeholderColor;
  final Color iconColor;
  final double iconSize;
  final IconData fallbackIcon;

  const NewsNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    required this.placeholderColor,
    required this.iconColor,
    this.iconSize = 32,
    this.fallbackIcon = Icons.article_outlined,
  });

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      color: placeholderColor,
      alignment: Alignment.center,
      child: Icon(
        fallbackIcon,
        size: iconSize,
        color: iconColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? url = imageUrl?.trim();
    if (url == null ||
        url.isEmpty ||
        (!url.startsWith('http://') && !url.startsWith('https://'))) {
      return _buildFallback();
    }

    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (
        BuildContext context,
        Widget child,
        ImageChunkEvent? loadingProgress,
      ) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: placeholderColor,
          alignment: Alignment.center,
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: iconColor,
            ),
          ),
        );
      },
      errorBuilder: (
        BuildContext context,
        Object error,
        StackTrace? stackTrace,
      ) {
        return _buildFallback();
      },
    );
  }
}

/// Formats article timestamps into concise localized relative or date strings.
String formatArticleDate(DateTime? date, {required bool isArabic}) {
  if (date == null) return '';
  final DateTime local = date.toLocal();
  final Duration diff = DateTime.now().difference(local);

  if (diff.inMinutes >= 0 && diff.inMinutes < 60) {
    final int m = diff.inMinutes < 1 ? 1 : diff.inMinutes;
    return isArabic ? 'منذ $m د' : '${m}m ago';
  }
  if (diff.inHours >= 0 && diff.inHours < 24) {
    final int h = diff.inHours;
    return isArabic ? 'منذ $h س' : '${h}h ago';
  }
  if (diff.inDays >= 0 && diff.inDays < 7) {
    final int d = diff.inDays;
    return isArabic ? 'منذ $d ي' : '${d}d ago';
  }

  const List<String> monthsEn = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  const List<String> monthsAr = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  if (isArabic) {
    return '${local.day} ${monthsAr[local.month - 1]} ${local.year}';
  }
  return '${monthsEn[local.month - 1]} ${local.day}, ${local.year}';
}

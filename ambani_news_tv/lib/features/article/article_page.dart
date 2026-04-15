import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:marquee/marquee.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'package:ambani_news_tv/data/models/article_model.dart';
import 'package:ambani_news_tv/core/constants/app_colors.dart';

class ArticlePage extends StatefulWidget {
  final ArticleModel article;

  const ArticlePage({super.key, required this.article});

  @override
  State<ArticlePage> createState() => _ArticlePageState();
}

class _ArticlePageState extends State<ArticlePage> {
  final FlutterTts flutterTts = FlutterTts();
  bool _isPlaying = false;

  Future _speak(String text) async {
    await flutterTts.setLanguage("kn-IN"); // Kannada
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(text);
    setState(() => _isPlaying = true);
  }

  Future _stop() async {
    await flutterTts.stop();
    setState(() => _isPlaying = false);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Scaffold(
      backgroundColor: Colors.white,

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        title: SizedBox(
          height: 25,
          child: Marquee(
            text: article.title,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            scrollAxis: Axis.horizontal,
            blankSpace: 50.0,
            velocity: 40.0,
            pauseAfterRound: const Duration(seconds: 1),
            startPadding: 10.0,
            accelerationDuration: const Duration(seconds: 1),
            accelerationCurve: Curves.linear,
            decelerationDuration: const Duration(milliseconds: 500),
            decelerationCurve: Curves.easeOut,
          ),
        ),
        actions: [
          // TTS button
          IconButton(
            icon: Icon(
              _isPlaying ? Icons.stop_circle : Icons.volume_up,
              color: _isPlaying ? AppColors.primary : AppColors.textDark,
            ),
            onPressed: () {
              if (_isPlaying) {
                _stop();
              } else {
                _speak(article.body);
              }
            },
          ),
          // Bookmark
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: AppColors.textDark),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Article saved")),
              );
            },
          ),
          // Share
          IconButton(
            icon: const Icon(Icons.share, color: AppColors.textDark),
            onPressed: () {
              Share.share(
                "${article.title}\n\n${article.body}",
                subject: article.title,
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Image from Cloudinary ──
            CachedNetworkImage(
              imageUrl: article.imageUrl,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                height: 220,
                color: AppColors.divider,
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                    strokeWidth: 2,
                  ),
                ),
              ),
              errorWidget: (_, __, ___) => Container(
                height: 220,
                color: AppColors.divider,
                child: const Icon(Icons.image_not_supported,
                    color: AppColors.textGray, size: 40),
              ),
            ),

            const SizedBox(height: 16),

            // ── Category tag ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  article.category.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Title ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                article.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Author card ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // Logo as avatar
                  ClipOval(
                    child: Image.asset(
                      'assets/logo.jpg',
                      width: 36,
                      height: 36,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.author,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppColors.textDark,
                        ),
                      ),
                      Text(
                        timeago.format(article.publishedAt),
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textGray,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Language badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      article.language,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),
            const Divider(thickness: 1),
            const SizedBox(height: 8),

            // ── Body ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                article.body,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.7,
                  color: AppColors.textDark,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── Play video button (if video exists) ──
            if (article.videoUrl != null && article.videoUrl!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Navigate to video page
                    },
                    icon: const Icon(Icons.play_circle_fill),
                    label: const Text('Play Video'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
import 'package:ambani_news_tv/features/home/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../data/models/article_model.dart';
import '../article/article_page.dart';
import '../../widgets/news_card.dart';

// ── Categories ──
const List<String> kCategories = [
  'ಎಲ್ಲಾ ಸುದ್ದಿ',
  'ಟಾಪ್ ನ್ಯೂಸ್',
  'ರಾಜಕೀಯ',
  'ಕ್ರೀಡೆ',
  'ವಿನೋದ',
  'ವ್ಯಾಪಾರ',
  'ತಂತ್ರಜ್ಞಾನ',
  'Photos',
  'Videos',
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: kCategories.length, vsync: this);
    _pageController.addListener(() {
      int next = _pageController.page!.round();
      if (_currentPage != next) setState(() => _currentPage = next);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _openYouTube() async {
    final Uri url = Uri.parse("https://youtube.com/@ambaninewstv");
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  // ─────────────────────────────────────
  // 🔥 TOP SLIDER
  // ─────────────────────────────────────
  Widget _buildTopSlider(List<ArticleModel> breaking) {
    if (breaking.isEmpty) return const SizedBox();
    return Column(
      children: [
        SizedBox(
          height: 210,
          child: PageView.builder(
            controller: _pageController,
            itemCount: breaking.length,
            itemBuilder: (context, index) {
              final item = breaking[index];
              return GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ArticlePage(article: item))),
                child: Container(
                  margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: item.imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(color: AppColors.divider),
                          errorWidget: (_, __, ___) => Container(
                            color: AppColors.divider,
                            child: const Icon(Icons.image_not_supported, color: AppColors.textGray),
                          ),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, Color(0xDD000000)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0.3, 1.0],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10, left: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: const Text('BREAKING',
                              style: TextStyle(color: Colors.white, fontSize: 9,
                                  fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                          ),
                        ),
                        Positioned(
                          bottom: 12, left: 12, right: 12,
                          child: Text(item.title,
                            maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white,
                                fontSize: 15, fontWeight: FontWeight.w700, height: 1.3)),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(breaking.length, (index) {
              bool isActive = _currentPage == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                height: 6, width: isActive ? 18 : 6,
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primary : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────
  // 📰 CATEGORY SECTION
  // ─────────────────────────────────────
  Widget _buildCategorySection(String category, List<ArticleModel> data) {
    if (data.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 16, 12, 10),
          child: Row(
            children: [
              Container(width: 4, height: 18,
                decoration: BoxDecoration(color: AppColors.primary,
                    borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 8),
              Text(category,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800,
                    color: AppColors.textDark, letterSpacing: 0.3)),
              const Spacer(),
              const Text('See all',
                style: TextStyle(fontSize: 12, color: AppColors.primary,
                    fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => ArticlePage(article: data[0]))),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            height: 190,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: data[0].imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: AppColors.divider),
                    errorWidget: (_, __, ___) => Container(color: AppColors.divider,
                      child: const Icon(Icons.image_not_supported, color: AppColors.textGray)),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Color(0xCC000000)],
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        stops: [0.3, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12, left: 12, right: 12,
                    child: Text(data[0].title,
                      maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white,
                          fontSize: 14, fontWeight: FontWeight.w700, height: 1.3)),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        ListView.builder(
          itemCount: data.length - 1,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) => NewsCard(article: data[index + 1]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Divider(color: Colors.grey.shade200, thickness: 1),
        ),
      ],
    );
  }

  // ─────────────────────────────────────
  // 🏠 HOME CONTENT
  // ─────────────────────────────────────
  Widget _buildHomeContent() {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textGray,
            indicatorColor: AppColors.primary,
            indicatorWeight: 2.5,
            labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
            tabs: kCategories.map((cat) => Tab(text: cat)).toList(),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: kCategories.map((cat) {
              if (cat == 'ಎಲ್ಲಾ ಸುದ್ದಿ') return _buildAllCategories();
              return _buildSingleCategory(cat);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildAllCategories() {
    return Consumer<HomeProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primary));
        }
        return Container(
          color: AppColors.background,
          child: ListView(
            children: [
              _buildTopSlider(provider.breaking),
              ...kCategories.where((c) => c != 'ಎಲ್ಲಾ ಸುದ್ದಿ').map((cat) {
                final filtered =
                    provider.articles.where((a) => a.category == cat).toList();
                return _buildCategorySection(cat, filtered);
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSingleCategory(String category) {
    return Consumer<HomeProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primary));
        }
        final filtered =
            provider.articles.where((a) => a.category == category).toList();
        if (filtered.isEmpty) {
          return const Center(
              child: Text('No News', style: TextStyle(color: AppColors.textGray)));
        }
        return Container(
          color: AppColors.background,
          child: ListView(children: [_buildCategorySection(category, filtered)]),
        );
      },
    );
  }

  // ─────────────────────────────────────
  // 🔻 BOTTOM NAV ITEM
  // ─────────────────────────────────────
  Widget _navItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
              color: isSelected ? AppColors.primary : Colors.grey.shade400, size: 22),
            const SizedBox(height: 2),
            Text(label,
              style: TextStyle(fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                color: isSelected ? AppColors.primary : Colors.grey.shade400)),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────
  // BUILD
  // ─────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.textDark),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Row(
          children: [
            ClipOval(
              child: Image.asset('assets/logo.jpg',
                  height: 32, width: 32, fit: BoxFit.cover),
            ),
            const SizedBox(width: 8),
            const Text('AmbaniTV',
              style: TextStyle(color: AppColors.textDark,
                  fontWeight: FontWeight.w800, fontSize: 17, letterSpacing: 0.3)),
            const SizedBox(width: 6),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textDark),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AppColors.textDark),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: Image.asset('assets/youtube.png', height: 22),
              onPressed: _openYouTube,
            ),
          ),
        ],
      ),
      body: _buildHomeContent(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16), topRight: Radius.circular(16)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.07),
                blurRadius: 16, offset: const Offset(0, -2))
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            height: 62,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _navItem(Icons.home_rounded, "Home", 0),
                    _navItem(Icons.photo_library_rounded, "Photos", 1),
                    const SizedBox(width: 56),
                    _navItem(Icons.video_library_rounded, "Videos", 2),
                    _navItem(Icons.sports_cricket_rounded, "Sports", 3),
                  ],
                ),
                Positioned(
                  top: 0,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 50, width: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, color: AppColors.primary,
                        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 14, offset: const Offset(0, 4))],
                      ),
                      child: const Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 30),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
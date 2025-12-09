import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/tab1_content.dart';
import '../widgets/tab2_content.dart';
import '../widgets/tab3_content.dart';
import 'package:confetti/confetti.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late ConfettiController _confettiController;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _pageController = PageController();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 1));

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _animationController.forward(from: 0.0);
        _confettiController.play();
        _pageController.animateToPage(
          _tabController.index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _animationController.dispose();
    _confettiController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToTab(int tabIndex) {
    _tabController.animateTo(tabIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          AppConstants.tabLightColors[_tabController.index].withOpacity(0.3),
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Row(
            key: ValueKey<int>(_tabController.index),
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppConstants.tabColors[_tabController.index]
                      .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  AppConstants.tabIcons[_tabController.index],
                  color: AppConstants.tabColors[_tabController.index],
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppConstants.tabTitles[_tabController.index],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppConstants.tabColors[_tabController.index],
                    ),
                  ),
                  Text(
                    AppConstants.tabSubtitles[_tabController.index],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                padding: const EdgeInsets.all(5),
                indicator: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppConstants.tabColors[_tabController.index],
                      AppConstants.tabColors[_tabController.index]
                          .withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppConstants.tabColors[_tabController.index]
                          .withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey[600],
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                tabs: List.generate(3, (index) {
                  return Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          AppConstants.tabIcons[index],
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(AppConstants.tabTitles[index]),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
      body: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                _tabController.animateTo(index);
              },
              children: [
                Tab1Content(
                  onNavigate: () => _navigateToTab(1),
                  color: AppConstants.tabColors[0],
                  lightColor: AppConstants.tabLightColors[0],
                ),
                Tab2Content(
                  onNavigate: () => _navigateToTab(2),
                  color: AppConstants.tabColors[1],
                  lightColor: AppConstants.tabLightColors[1],
                ),
                Tab3Content(
                  onNavigate: () => _navigateToTab(0),
                  color: AppConstants.tabColors[2],
                  lightColor: AppConstants.tabLightColors[2],
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 20, right: 20),
        child: FloatingActionButton.extended(
          onPressed: () {
            final nextIndex = (_tabController.index + 1) % 3;
            _navigateToTab(nextIndex);
            _confettiController.play();
          },
          backgroundColor: AppConstants.tabColors[_tabController.index],
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          icon: Icon(
            _tabController.index == 2 ? Icons.refresh : Icons.arrow_forward,
            color: Colors.white,
          ),
          label: Text(
            _tabController.index == 2
                ? 'Restart Cycle'
                : 'Next: ${AppConstants.tabTitles[(_tabController.index + 1) % 3]}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

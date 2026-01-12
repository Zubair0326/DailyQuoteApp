import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quoteapp/widgets/favourite_tab.dart';
import '../controllers/quote_controller.dart';
import '../widgets/quote_card.dart';
import '../widgets/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final QuoteController controller = Get.find();

    return Scaffold(
      body: Obx(() {
        return IndexedStack(
          index: controller.selectedIndex.value,
          children: const [
            QuoteTab(),
            FavoritesTab(),
          ],
        );
      }),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}

class QuoteTab extends StatelessWidget {
  const QuoteTab({super.key});

  @override
  Widget build(BuildContext context) {
    final QuoteController controller = Get.find();
    
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF6C63FF).withOpacity(0.05),
            const Color(0xFFFF6584).withOpacity(0.05),
          ],
        ),
      ),
      child: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await controller.fetchRandomQuote();
          },
          color: const Color(0xFF6C63FF),
          backgroundColor: Colors.white,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'InspireMe',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                'Pull down to refresh',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(
                                Icons.arrow_downward,
                                size: 14,
                                color: Colors.grey[600],
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C63FF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Color(0xFF6C63FF),
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Quote Card
              SliverFillRemaining(
                hasScrollBody: false,
                child: Obx(() {
                  if (controller.isLoading.value && controller.currentQuote.value == null) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.currentQuote.value == null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No quote available',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Pull down to try again',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: QuoteCard(quote: controller.currentQuote.value!),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
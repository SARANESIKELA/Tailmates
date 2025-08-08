import 'package:flutter/material.dart';
import 'package:tailmates/app/views/pet_detail_screen.dart';

import 'package:tailmates/app/constants/app_theme.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  int? selectedCategoryIndex;

  List<Map<String, dynamic>> categories = [
    {
      'label': 'Grooming',
      'services': [
        {
          'label': 'Hair Trim',
          'price': 25,
          'type': 'Grooming',
          'image': 'assets/petservice/pet_2.png',
          'rating': 4.5,
          'availability': 'Open',
          'petTypes': ['Dog', 'Cat'],
        },
        {
          'label': 'Full Groom',
          'price': 50,
          'type': 'Grooming',
          'image': 'assets/petservice/pet_3.png',
          'rating': 4.7,
          'availability': 'Closed',
          'petTypes': ['Dog'],
        },
      ],
    },
    {
      'label': 'Boarding',
      'services': [
        {
          'label': 'Day Care',
          'price': 30,
          'type': 'Boarding',
          'image': 'assets/petservice/pet_1.png',
          'rating': 4.8,
          'availability': 'Open',
          'petTypes': ['Dog', 'Cat', 'Rabbit'],
        },
        {
          'label': 'Overnight Stay',
          'price': 60,
          'type': 'Boarding',
          'image': 'assets/petservice/pet_4.png',
          'rating': 4.6,
          'availability': 'Open',
          'petTypes': ['Dog'],
        },
      ],
    },
    {
      'label': 'Vet',
      'services': [
        {
          'label': 'Consultation',
          'price': 40,
          'type': 'Vet',
          'image': 'assets/petservice/pet_5.png',
          'rating': 4.9,
          'availability': 'Closed',
          'petTypes': ['Dog', 'Cat'],
        },
        {
          'label': 'Vaccination',
          'price': 35,
          'type': 'Vet',
          'image': 'assets/petservice/pet_6.png',
          'rating': 4.6,
          'availability': 'Open',
          'petTypes': ['Dog'],
        },
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    List<Map<String, dynamic>> services = selectedCategoryIndex == null
        ? categories
              .expand(
                (cat) =>
                    (cat['services'] as List<Map<String, dynamic>>).take(3),
              )
              .toList()
        : (categories[selectedCategoryIndex!]['services']
                  as List<Map<String, dynamic>>)
              .take(3)
              .toList();

    return Scaffold(
      backgroundColor: AppTheme.nearlyWhite,
      appBar: AppBar(
        backgroundColor: AppTheme.nearlyWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        title: const Text(
          'Services',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 22,
            letterSpacing: 0.27,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: screenHeight * 0.02),
            Row(
              children: List.generate(
                categories.length,
                (index) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index < categories.length - 1
                          ? screenWidth * 0.02
                          : 0,
                    ),
                    child: buildCategory(
                      categories[index]['label'],
                      selectedCategoryIndex == index,
                      getColor(index),
                      screenWidth,
                      screenHeight,
                      index,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            Wrap(
              spacing: screenWidth * 0.04,
              runSpacing: screenHeight * 0.02,
              children: List.generate(services.length, (index) {
                final item = services[index];
                final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
                  CurvedAnimation(
                    parent: animationController,
                    curve: Interval(
                      (1 / services.length) * index,
                      1.0,
                      curve: Curves.fastOutSlowIn,
                    ),
                  ),
                );

                return AnimatedBuilder(
                  animation: animationController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: animation,
                      child: Transform(
                        transform: Matrix4.translationValues(
                          0.0,
                          50 * (1.0 - animation.value),
                          0.0,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PetDetailScreen(),
                              ),
                            );
                          },
                          child: buildPricingCard(
                            item,
                            screenWidth,
                            screenHeight,
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget buildPricingCard(
    Map<String, dynamic> service,
    double screenWidth,
    double screenHeight,
  ) {
    final cardWidth = (screenWidth - screenWidth * 0.04 * 3) / 2;
    final cardHeight = screenHeight * 0.28;

    return Container(
      width: cardWidth,
      height: cardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              service['image'],
              width: cardWidth,
              height: cardHeight,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: cardWidth,
            height: cardHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.black.withOpacity(0.1),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(screenWidth * 0.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service['label'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                  service['type'],
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
                SizedBox(height: screenHeight * 0.005),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: AppTheme.buildLightTheme().primaryColor,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${service['rating']}",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: service['availability'] == 'Open'
                        ? Colors.green
                        : Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    service['availability'],
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                SizedBox(height: screenHeight * 0.008),
                Wrap(
                  spacing: 4,
                  children: List<Widget>.from(
                    service['petTypes'].map<Widget>(
                      (type) => Chip(
                        label: Text(type, style: const TextStyle(fontSize: 10)),
                        backgroundColor: AppTheme.buildLightTheme().primaryColor
                            .withOpacity(0.5),
                        labelStyle: const TextStyle(color: Colors.black),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategory(
    String label,
    bool selected,
    Color color,
    double screenWidth,
    double screenHeight,
    int index,
  ) {
    Gradient? gradientBackground;
    Color textColor = Colors.white;

    if (selected) {
      switch (label) {
        case 'Grooming':
          gradientBackground = const LinearGradient(
            colors: [Color(0xFF818CF8), Color(0xFFE879F9)],
            begin: Alignment.topLeft,
            end: Alignment.topRight,
          );
          break;
        case 'Boarding':
          gradientBackground = const LinearGradient(
            colors: [Color(0xFFF472B6), Color(0xFFFB923C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );
          break;
        case 'Vet':
          gradientBackground = const LinearGradient(
            colors: [Color(0xFF2DD4BF), Color(0xFF2DD4BF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );
          break;
        default:
          gradientBackground = LinearGradient(
            colors: [color.withOpacity(0.7), color],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );
      }
      textColor = Colors.white;
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategoryIndex = selectedCategoryIndex == index ? null : index;
        });

        // Trigger animation when filter changes
        animationController.reset();
        animationController.forward();
      },
      child: Container(
        height: screenHeight * 0.052,
        decoration: BoxDecoration(
          gradient: selected ? gradientBackground : null,
          color: selected ? null : AppTheme.buildLightTheme().primaryColor,
          borderRadius: BorderRadius.circular(screenHeight * 0.008),
          border: Border.all(
            color: selected ? Colors.transparent : const Color(0xFFE5E5E5),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              letterSpacing: 0.0,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  Color getColor(int index) {
    switch (index) {
      case 0:
        return const Color(0xFF8B5CF6);
      case 1:
        return const Color(0xFF10B981);
      case 2:
        return const Color(0xFFF43F5E);
      default:
        return Colors.grey;
    }
  }
}

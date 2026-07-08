import 'package:flutter/material.dart';

class GreenPointHomePage extends StatefulWidget {
  const GreenPointHomePage({super.key});

  @override
  State<GreenPointHomePage> createState() => _GreenPointHomePageState();
}

class _GreenPointHomePageState extends State<GreenPointHomePage> {
  // Theme Color System (based on CSS values)
  static const Color green900 = Color(0xFF0F3D2E);
  static const Color green700 = Color(0xFF1C6B4A);
  static const Color green600 = Color(0xFF237A52);
  static const Color green500 = Color(0xFF2C9463);
  static const Color green100 = Color(0xFFE7F3EC);
  static const Color green50 = Color(0xFFF3F9F6);
  static const Color ink = Color(0xFF1B2420);
  static const Color inkSoft = Color(0xFF5C6B63);
  static const Color line = Color(0xFFE6EDE8);
  static const Color gold = Color(0xFFF2A93B);
  static const Color white = Colors.white;

  // Interactive States
  int _activeCategoryIndex = 0;
  int _activeTabIndex = 0;
  int _activeNavIndex = 1; // "Partner Store" is active by default
  String _searchQuery = "";

  final List<Map<String, dynamic>> _categories = [
    {'name': 'ทั้งหมด', 'icon': Icons.grid_view_rounded},
    {'name': 'คาเฟ่', 'icon': Icons.coffee_rounded},
    {'name': 'ร้านอาหาร', 'icon': Icons.restaurant_rounded},
    {'name': 'ช้อปปิ้ง', 'icon': Icons.shopping_bag_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            // Main Content Area
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search Bar
                    _buildSearchBox(),
                    // Category Horizontal list
                    _buildCategoryChips(),
                    // Tabs
                    _buildTabs(),
                    // Tab Content
                    _activeTabIndex == 0 ? _buildStoreTabContent() : _buildMapTabContent(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            // Bottom Navigation Bar
            _buildBottomNavBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo & Name
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [green500, green700],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: green900.withOpacity(0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.eco,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'GreenPoint',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w800,
                  fontSize: 22,
                  color: green700,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          // Notification Bell
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ไม่มีการแจ้งเตือนใหม่')),
                  );
                },
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: green50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    color: green700,
                    size: 22,
                  ),
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE54848),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Center(
                    child: Text(
                      '1',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: green50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: line),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          children: [
            const Icon(
              Icons.search_rounded,
              color: Color(0xFF9AA79F),
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
                style: const TextStyle(fontSize: 14.5, color: ink),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'ค้นหาร้านค้า, ประเภท, สถานที่...',
                  hintStyle: TextStyle(color: Color(0xFF9AA79F)),
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('เปิดตัวกรองข้อมูล')),
                );
              },
              child: const Icon(
                Icons.tune_rounded,
                color: green600,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return Container(
      height: 70,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isActive = _activeCategoryIndex == index;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _activeCategoryIndex = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? green700 : white,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: isActive ? green700 : line,
                    width: 1.5,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: green700.withOpacity(0.28),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          )
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    Icon(
                      category['icon'] as IconData,
                      color: isActive ? white : inkSoft,
                      size: 16,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      category['name'] as String,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isActive ? white : inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: line, width: 1),
          ),
        ),
        child: Row(
          children: [
            _buildTabItem(0, 'รายชื่อร้าน'),
            _buildTabItem(1, 'แผนที่'),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(int index, String title) {
    final isActive = _activeTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeTabIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.only(bottom: 14, right: 28),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isActive ? green700 : const Color(0xFFA7B3AC),
              ),
            ),
            if (isActive)
              Positioned(
                bottom: 0,
                child: Container(
                  height: 3,
                  width: 50,
                  decoration: BoxDecoration(
                    color: green700,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreTabContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        _buildFeaturedCard(),
        const SizedBox(height: 20),
        // Section Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Row(
                  children: [
                    Text(
                      '👥 ',
                      style: TextStyle(fontSize: 16),
                    ),
                    Expanded(
                      child: Text(
                        'ร้านค้าที่ร่วมโครงการ GreenPoint',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.bold,
                          color: green700,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('เปลี่ยนตัวเลือกเรียงลำดับ')),
                  );
                },
                child: const Row(
                  children: [
                    Text(
                      'เรียงตาม: ใกล้สุด',
                      style: TextStyle(fontSize: 13, color: inkSoft),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: inkSoft,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _buildStoreList(),
      ],
    );
  }

  Widget _buildFeaturedCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [green100, Color(0xFFEAF5EE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: green900.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    '🍃 ร้านที่คุณสนับสนุนมากที่สุด',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: green700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Text(
                            'G1',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w800,
                              fontSize: 26,
                              color: ink,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.check_circle,
                            color: green600,
                            size: 20,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: gold,
                            size: 16,
                          ),
                          Text(
                            ' 4.8  |  คาเฟ่  |  116.4 km',
                            style: TextStyle(
                              fontSize: 14,
                              color: inkSoft,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'แต้มสะสมจากร้านนี้',
                                    style: TextStyle(fontSize: 12.5, color: inkSoft),
                                  ),
                                  const SizedBox(height: 3),
                                  RichText(
                                    text: const TextSpan(
                                      text: '0 GP',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: ink,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: ' จาก 8 รายการ',
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w500,
                                            color: inkSoft,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: Color(0xFFC3CCC6),
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1600952841320-db92ec4047ca?w=300&q=80',
                        width: 112,
                        height: 112,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 112,
                          height: 112,
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image),
                        ),
                      ),
                    ),
                    Positioned(
                      top: -8,
                      right: -8,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.favorite_rounded,
                          color: Color(0xFFE2574C),
                          size: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('กำลังไปหน้ารายละเอียดร้าน G1')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: green700,
                  foregroundColor: white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'ดูรายละเอียด',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreList() {
    // Standard mock list based on HTML elements
    final stores = [
      {
        'name': 'G1',
        'avatar': 'https://images.unsplash.com/photo-1597848212624-a19eb35e2651?w=200&q=80',
        'rating': '4.3',
        'reviews': '99',
        'category': 'คาเฟ่',
        'distance': '116.5 km',
        'tags': ['รักษ์โลก', 'Eco-Friendly', 'แก้วพกพา'],
        'points': '0 GP',
        'locked': false,
      },
      {
        'name': 'Light up cafe x Nimman',
        'avatar': '',
        'rating': '4.2',
        'reviews': '22',
        'category': 'คาเฟ่',
        'distance': '115.5 km',
        'tags': ['รักษ์โลก', 'Eco-Friendly'],
        'points': '0 GP',
        'locked': true,
      },
      {
        'name': 'Baan Suan Coffee',
        'avatar': 'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=200&q=80',
        'rating': '4.6',
        'reviews': '58',
        'category': 'คาเฟ่',
        'distance': '118.2 km',
        'tags': ['รักษ์โลก', 'ลดพลาสติก'],
        'points': '0 GP',
        'locked': false,
      },
    ];

    // Simple search filter
    final filteredStores = stores.where((store) {
      final nameMatches = store['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      final tagMatches = (store['tags'] as List<String>).any((t) => t.toLowerCase().contains(_searchQuery.toLowerCase()));
      return nameMatches || tagMatches;
    }).toList();

    if (filteredStores.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Center(
          child: Text(
            'ไม่พบร้านค้าที่ตรงกับการค้นหา',
            style: TextStyle(color: inkSoft, fontSize: 14.5),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: filteredStores.length,
      itemBuilder: (context, index) {
        final store = filteredStores[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Container(
            decoration: BoxDecoration(
              color: white,
              border: Border.all(color: line),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: store['locked'] as bool
                      ? Container(
                          width: 64,
                          height: 64,
                          color: const Color(0xFFEEF2EF),
                          child: const Icon(
                            Icons.lock_outline_rounded,
                            color: Color(0xFFC7CEC9),
                            size: 24,
                          ),
                        )
                      : Image.network(
                          store['avatar'] as String,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 64,
                            height: 64,
                            color: Colors.grey[200],
                            child: const Icon(Icons.broken_image),
                          ),
                        ),
                ),
                const SizedBox(width: 14),
                // Main Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              store['name'] as String,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.bold,
                                color: ink,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.check_circle,
                            color: green600,
                            size: 14,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, color: gold, size: 14),
                          Expanded(
                            child: Text(
                              ' ${store['rating']} (${store['reviews']} รีวิว) | ${store['category']} | ${store['distance']}',
                              style: const TextStyle(fontSize: 13, color: inkSoft),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: (store['tags'] as List<String>).map((tag) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: green50,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              tag,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: green700,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                // Side Points & Button
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'แต้มจากร้านนี้',
                      style: TextStyle(fontSize: 10.5, color: inkSoft),
                    ),
                    Text(
                      store['points'] as String,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('เปิดรายละเอียดร้าน ${store['name']}')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: white,
                        foregroundColor: green700,
                        elevation: 0,
                        side: const BorderSide(color: green600, width: 1.5),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        'ดูรายละเอียด',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMapTabContent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        height: 300,
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: line),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.map_rounded,
                size: 60,
                color: green500,
              ),
              SizedBox(height: 10),
              Text(
                'แผนที่แสดงร้านค้าพันธมิตร',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: ink,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'กำลังโหลดข้อมูลพิกัดทางภูมิศาสตร์...',
                style: TextStyle(
                  fontSize: 13,
                  color: inkSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: white,
        border: Border(
          top: BorderSide(color: line, width: 1),
        ),
      ),
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Row(
        children: [
          _buildNavItem(0, Icons.home_outlined, Icons.home, 'Home'),
          _buildNavItem(1, Icons.storefront_outlined, Icons.storefront, 'Partner Store'),
          _buildNavItem(2, Icons.qr_code_scanner_outlined, Icons.qr_code_scanner, 'Scan'),
          _buildNavItem(3, Icons.person_outline, Icons.person, 'Profile'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData outlineIcon, IconData filledIcon, String label) {
    final isActive = _activeNavIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _activeNavIndex = index;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('สลับไปเมนู $label')),
          );
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? filledIcon : outlineIcon,
              color: isActive ? green700 : const Color(0xFFA7B3AC),
              size: 22,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: isActive ? green700 : const Color(0xFFA7B3AC),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// APP COLORS

class AppColors {
  static const Color primary = Color(0xFF33A1CC);
  static const Color yellow = Color(0xFFDCB223);
  static const Color green = Color(0xFF31CE95);
  static const Color teal = Color(0xFF0F8181);
  static const Color navy = Color(0xFF2C3D63);
  static const Color dark = Color(0xFF343434);
  static const Color blue = Color(0xFF234DDC);
  static const Color pink = Color(0xFFCE316A);
  static const Color orange = Color(0xFFFE804E);

  static const Color white = Colors.white;
  static const Color lightBackground = Color(0xFFF9FAFC);
  static const Color lightText = Color(0xFF8D98AC);
  static const Color divider = Color(0xFFE9EDF3);
  static const Color shadow = Color(0x18000000);
}

/// HOME SCREEN

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    final media = MediaQuery.of(context);

    final size = media.size;
    final sw = size.width;
    final sh = size.height;

    final horizontalPadding = sw * 0.05;
    final radius = sw * 0.045;

    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Column(
          children: [
            // MAIN CONTENT
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: sh * 0.018),

                      // TOP BAR
                      _buildTopBar(sw),

                      SizedBox(height: sh * 0.025),

                      // WELCOME SECTION
                      _buildWelcomeSection(sw, sh),

                      SizedBox(height: sh * 0.025),

                      // ORDERS BANNER
                      _buildOrdersBanner(sw, sh, radius),

                      SizedBox(height: sh * 0.035),

                      // DATE + FILTER
                      _buildDateHeader(sw, sh),

                      SizedBox(height: sh * 0.025),

                      // WEEK DAYS
                      _buildWeekDays(sw),

                      SizedBox(height: sh * 0.035),

                      // ORDER TIMELINE CARD
                      _buildTimelineCard(sw, sh, radius),

                      SizedBox(height: sh * 0.025),
                    ],
                  ),
                ),
              ),
            ),

            // BOTTOM NAVIGATION
            _buildBottomNavigation(sw, sh),
          ],
        ),
      ),
    );
  }

  // TOP BAR

  Widget _buildTopBar(double sw) {
    return Row(
      children: [
        // MENU
        _circleButton(size: sw * 0.09, icon: Icons.menu, iconSize: sw * 0.055),

        const Spacer(),

        // HEART
        _circleButton(
          size: sw * 0.09,
          icon: Icons.favorite_border,
          iconSize: sw * 0.05,
        ),

        SizedBox(width: sw * 0.035),

        // NOTIFICATION
        Stack(
          clipBehavior: Clip.none,
          children: [
            _circleButton(
              size: sw * 0.09,
              icon: Icons.notifications_none,
              iconSize: sw * 0.055,
            ),

            Positioned(
              right: -2,
              top: -3,
              child: Container(
                width: sw * 0.045,
                height: sw * 0.045,
                decoration: const BoxDecoration(
                  color: AppColors.orange,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: sw * 0.027,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(width: sw * 0.035),

        // PROFILE IMAGE PLACEHOLDER
        _profilePlaceholder(sw * 0.09),
      ],
    );
  }

  // WELCOME SECTION

  Widget _buildWelcomeSection(double sw, double sh) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, Mypcot !!',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: sw * 0.042,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Roboto',
                ),
              ),

              SizedBox(height: sh * 0.006),

              Text(
                'here is your dashboard....',
                style: TextStyle(
                  color: AppColors.lightText,
                  fontSize: sw * 0.032,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Roboto',
                ),
              ),
            ],
          ),
        ),

        // SEARCH BUTTON
        Container(
          width: sw * 0.145,
          height: sw * 0.145,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(Icons.search, color: AppColors.navy, size: sw * 0.075),
        ),
      ],
    );
  }

  // ORDERS BANNER

  Widget _buildOrdersBanner(double sw, double sh, double radius) {
    return Container(
      width: double.infinity,
      height: sw * 0.60,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Stack(
        children: [
          // -----------------------------------------------------
          // MAIN IMAGE PLACEHOLDER
          // -----------------------------------------------------
          Positioned(
            left: sw * 0.045,
            top: sw * 0.085,
            child: _imagePlaceholder(
              width: sw * 0.36,
              height: sw * 0.36,
              radius: sw * 0.18,
            ),
          ),

          // -----------------------------------------------------
          // ORDERS BUTTON
          // -----------------------------------------------------
          Positioned(
            left: sw * 0.075,
            bottom: sw * 0.055,
            child: Container(
              width: sw * 0.28,
              height: sw * 0.085,
              decoration: BoxDecoration(
                color: AppColors.orange,
                borderRadius: BorderRadius.circular(sw * 0.05),
              ),
              child: Center(
                child: Text(
                  'Orders',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: sw * 0.035,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ),
          ),

          // -----------------------------------------------------
          // ACTIVE ORDERS CARD
          // -----------------------------------------------------
          Positioned(
            right: sw * 0.10,
            top: sw * 0.015,
            child: _activeOrdersCard(sw),
          ),

          // -----------------------------------------------------
          // PENDING ORDERS CARD
          // -----------------------------------------------------
          Positioned(
            right: sw * 0.10,
            bottom: sw * 0.095,
            child: _pendingOrdersCard(sw),
          ),
        ],
      ),
    );
  }

  // ACTIVE ORDERS

  Widget _activeOrdersCard(double sw) {
    return Container(
      width: sw * 0.34,
      padding: EdgeInsets.symmetric(
        horizontal: sw * 0.025,
        vertical: sw * 0.035,
      ),
      decoration: BoxDecoration(
        color: AppColors.orange,
        borderRadius: BorderRadius.circular(sw * 0.045),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 8,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'You have 3 active',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: sw * 0.032,
              fontWeight: FontWeight.w400,
            ),
          ),

          Text(
            'orders from',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: sw * 0.032),
          ),

          SizedBox(height: sw * 0.015),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [_smallAvatar(sw), _smallAvatar(sw), _smallAvatar(sw)],
          ),
        ],
      ),
    );
  }

  // PENDING ORDERS

  Widget _pendingOrdersCard(double sw) {
    return Container(
      width: sw * 0.29,
      padding: EdgeInsets.symmetric(
        horizontal: sw * 0.02,
        vertical: sw * 0.025,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(sw * 0.04),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '02',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: sw * 0.065,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(width: sw * 0.015),

              Padding(
                padding: EdgeInsets.only(bottom: sw * 0.01),
                child: Text(
                  'Pending\nOrders from',
                  style: TextStyle(
                    color: AppColors.lightText,
                    fontSize: sw * 0.027,
                    height: 1.1,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: sw * 0.015),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [_smallAvatar(sw), _smallAvatar(sw)],
          ),
        ],
      ),
    );
  }

  // DATE HEADER

  Widget _buildDateHeader(double sw, double sh) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'January, 23 2021',
                style: TextStyle(
                  color: AppColors.lightText,
                  fontSize: sw * 0.029,
                ),
              ),

              SizedBox(height: sh * 0.002),

              Text(
                'Today',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: sw * 0.045,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),

        // TIMELINE DROPDOWN
        _filterButton(sw, icon: Icons.keyboard_arrow_down, text: 'TIMELINE'),

        SizedBox(width: sw * 0.025),

        // DATE BUTTON
        _filterButton(
          sw,
          icon: Icons.calendar_month_outlined,
          text: 'JAN, 2021',
        ),
      ],
    );
  }

  // FILTER BUTTON

  Widget _filterButton(
    double sw, {
    required IconData icon,
    required String text,
  }) {
    return Container(
      height: sw * 0.105,
      padding: EdgeInsets.symmetric(horizontal: sw * 0.035),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(sw * 0.06),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyle(
              color: AppColors.navy,
              fontSize: sw * 0.028,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(width: sw * 0.02),

          Icon(icon, color: AppColors.navy, size: sw * 0.045),
        ],
      ),
    );
  }

  // WEEK DAYS

  Widget _buildWeekDays(double sw) {
    final days = [
      ['MON', '20'],
      ['TUE', '21'],
      ['WED', '22'],
      ['THU', '23'],
      ['FRI', '24'],
      ['SAT', '25'],
      ['SUN', '26'],
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(days.length, (index) {
        final isSelected = index == 3;

        return Column(
          children: [
            Text(
              days[index][0],
              style: TextStyle(
                color: isSelected ? AppColors.teal : const Color(0xFFD9E0EE),
                fontSize: sw * 0.030,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),

            SizedBox(height: sw * 0.012),

            Text(
              days[index][1],
              style: TextStyle(
                color: isSelected ? AppColors.navy : AppColors.navy,
                fontSize: sw * 0.035,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: sw * 0.012),

            if (isSelected)
              Container(
                width: sw * 0.018,
                height: sw * 0.018,
                decoration: const BoxDecoration(
                  color: AppColors.teal,
                  shape: BoxShape.circle,
                ),
              )
            else
              SizedBox(height: sw * 0.018),
          ],
        );
      }),
    );
  }

  // TIMELINE CARD

  Widget _buildTimelineCard(double sw, double sh, double radius) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: sw * 0.08,
        vertical: sw * 0.055,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 20,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          // -----------------------------------------------------
          // TEXT
          // -----------------------------------------------------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'New order created',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: sw * 0.040,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: sw * 0.025),

                Text(
                  'New Order created with Order',
                  style: TextStyle(color: AppColors.dark, fontSize: sw * 0.030),
                ),

                SizedBox(height: sw * 0.045),

                Text(
                  '09:00 AM',
                  style: TextStyle(
                    color: AppColors.orange,
                    fontSize: sw * 0.028,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: sw * 0.015),

                Icon(
                  Icons.arrow_forward,
                  color: AppColors.orange,
                  size: sw * 0.055,
                ),
              ],
            ),
          ),

          // -----------------------------------------------------
          // ORDER IMAGE
          // -----------------------------------------------------
          _orderImagePlaceholder(sw),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION

  Widget _buildBottomNavigation(double sw, double sh) {
    final items = [
      [Icons.home_rounded, 'Home'],
      [Icons.people_outline, 'Customers'],
      [Icons.menu_book_outlined, 'Khata'],
      [Icons.receipt_long_outlined, 'Orders'],
    ];

    return Container(
      height: sh * 0.08,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // -----------------------------------------------------
          // NAV ITEMS
          // -----------------------------------------------------
          Row(
            children: List.generate(items.length, (index) {
              final isSelected = selectedIndex == index;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        items[index][0] as IconData,
                        size: sw * 0.06,
                        color: isSelected
                            ? AppColors.navy
                            : AppColors.lightText,
                      ),

                      SizedBox(height: sw * 0.008),

                      Text(
                        items[index][1] as String,
                        style: TextStyle(
                          color: isSelected
                              ? AppColors.navy
                              : AppColors.lightText,
                          fontSize: sw * 0.029,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),

          // -----------------------------------------------------
          // CENTER PLUS BUTTON
          // -----------------------------------------------------
          Positioned(
            left: (sw / 2) - (sw * 0.075),
            top: -sw * 0.075,
            child: Container(
              width: sw * 0.15,
              height: sw * 0.15,
              decoration: BoxDecoration(
                color: AppColors.navy,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.20),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(Icons.add, color: Colors.white, size: sw * 0.075),
            ),
          ),
        ],
      ),
    );
  }

  // CIRCLE BUTTON

  Widget _circleButton({
    required double size,
    required IconData icon,
    required double iconSize,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.navy, size: iconSize),
    );
  }

  // PROFILE PLACEHOLDER
  // Replace with your actual image later

  Widget _profilePlaceholder(double size) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.yellow,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.person, color: Colors.white, size: size * 0.55),
    );
  }

  // SMALL AVATAR
  // Replace with actual image later

  Widget _smallAvatar(double sw) {
    return Container(
      width: sw * 0.075,
      height: sw * 0.075,
      margin: EdgeInsets.only(right: sw * 0.008),
      decoration: BoxDecoration(
        color: AppColors.navy,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.orange, width: 2),
      ),
      child: Icon(Icons.person, color: Colors.white, size: sw * 0.045),
    );
  }

  // MAIN IMAGE PLACEHOLDER
  // Replace this widget with Image.asset / CachedNetworkImage

  Widget _imagePlaceholder({
    required double width,
    required double height,
    required double radius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: SvgPicture.asset('assets/icons/orders-illustration-image.svg')
    );
  }

  // ORDER IMAGE PLACEHOLDER

  Widget _orderImagePlaceholder(double sw) {
    return Container(
      width: sw * 0.2,
      height: sw * 0.2,
      decoration: const BoxDecoration(
        color: AppColors.orange,
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SvgPicture.asset(
          'assets/icons/Group900.svg',
          color: Colors.white,
          height: sw * 0.06,
          width: sw * 0.06,
        ),
      ),
    );
  }
}

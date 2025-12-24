import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/components/patient/booking/view/tooth_pain_screen.dart';
import 'package:teethi/constants/colors.dart';


import '../controller/appointment_controller.dart';
import 'advance_payment_screen.dart';
import 'appointment_screen.dart';

class AppointmentFlowPage extends StatefulWidget {
  @override
  _AppointmentFlowPageState createState() => _AppointmentFlowPageState();
}

class _AppointmentFlowPageState extends State<AppointmentFlowPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    // Register the AppointmentController
    Get.put(AppointmentController());
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: _getPageTitle(_currentPage),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (i) => setState(() => _currentPage = i),
              children: [
                ToothPainScreen(onNext: _nextPage),
                AppointmentScreen(onNext: _nextPage),
                AdvancePaymentScreen(onNext: _nextPage),
              ],
            ),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (i) => Container(
              margin: EdgeInsets.symmetric(horizontal: 4),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentPage == i ? AppColors.primary : Colors.grey[300],
              ),
            )),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  String _getPageTitle(int pageIndex) {
    switch (pageIndex) {
      case 0:
        return 'Choose Procedures';
      case 1:
        return 'Appointment';
      case 2:
        return 'Advance Payment';
      default:
        return '';
    }
  }
}
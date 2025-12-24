import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:remixicon/remixicon.dart';
import 'package:teethi/components/auth/view/login_view.dart';
import 'package:teethi/components/doctor/dashboard/view/doctor_dashboard_screen.dart';
import 'package:teethi/components/doctor/patients_list/view/patient_list_screen.dart';
import 'package:teethi/components/patient/booking/view/appointment_screen.dart';
import 'package:teethi/components/patient/dashboard/view/doctor_List.dart';
import 'package:teethi/components/patient/dashboard/view/home.dart';
import 'package:teethi/components/patient/profile/view/profile.dart';
import 'package:teethi/constants/colors.dart';
import 'package:teethi/widgets/cust_text.dart';

import '../../constants/app_images.dart';
import '../../utils/size_config.dart';
import '../../utils/api_client.dart';
import '../doctor/appointments/view/new_appointments_screen.dart';
import '../doctor/doctor_profile/doctor_profile_screen.dart';
import '../patient/booking/view/appointment_flow_page.dart';

class DrawerController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final RxBool isDoctor = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize isDoctor from storage
    isDoctor.value = ApiClient.box.read<bool>('userType') ?? false;
  }

  void updateSelectedIndex(int index) {
    selectedIndex.value = index;
  }

  void updateSelectedIndexBasedOnRoute(String route) {
    if (isDoctor.value) {
      if (route.contains('DoctorProfileScreen')) selectedIndex.value = 1;
      else if (route.contains('DoctorDashboardScreen')) selectedIndex.value = 0;
      else if (route.contains('NewAppointmentsScreen')) selectedIndex.value = 2;
      else if (route.contains('PatientListScreen')) selectedIndex.value = 3;
    } else {
      if (route.contains('Profile')) selectedIndex.value = 1;
      else if (route.contains('ProceduresScreen')) selectedIndex.value = 0;
      else if (route.contains('AppointmentFlowPage')) selectedIndex.value = 2;
      else if (route.contains('DoctorListScreen')) selectedIndex.value = 3;
    }
  }

  @override
  void onClose() {
    // Don't delete the controller since it's permanent
    super.onClose();
  }
}

class DrawerScreen extends StatefulWidget {
  final Widget child;

  const DrawerScreen({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  DrawerScreenState createState() => DrawerScreenState();
}

class DrawerScreenState extends State<DrawerScreen> {
  final _advancedDrawerController = AdvancedDrawerController();
  final _drawerController = Get.put(DrawerController());
  bool _isDrawerOpen = false;

  AdvancedDrawerController get drawerController => _advancedDrawerController;

  @override
  void initState() {
    super.initState();
    _advancedDrawerController.addListener(_handleDrawerChange);
    _updateSelectedIndexBasedOnChild(widget.child);
  }

  void _handleDrawerChange() {
    setState(() {
      _isDrawerOpen = _advancedDrawerController.value.visible;
      if (_isDrawerOpen) {
        _drawerController.updateSelectedIndexBasedOnRoute(Get.currentRoute);
      }
    });
  }

  void _updateSelectedIndexBasedOnChild(Widget child) {
    if (_drawerController.isDoctor.value) {
      if (child is DoctorDashboardScreen) _drawerController.updateSelectedIndex(0);
      else if (child is DoctorProfileScreen) _drawerController.updateSelectedIndex(1);
      else if (child is NewAppointmentsScreen) _drawerController.updateSelectedIndex(2);
      else if (child is PatientListScreen) _drawerController.updateSelectedIndex(3);
    } else {
      if (child is ProceduresScreen) _drawerController.updateSelectedIndex(0);
      else if (child is Profile) _drawerController.updateSelectedIndex(1);
      else if (child is AppointmentFlowPage) _drawerController.updateSelectedIndex(2);
      else if (child is DoctorListScreen) _drawerController.updateSelectedIndex(3);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> drawerItems = _drawerController.isDoctor.value ?
      [
        {'icon': TablerIcons.brand_speedtest, 'title': 'Home', 'index': 0, 'screen': DoctorDashboardScreen(), 'route': '/doctor-dashboard'},
        {'icon': RemixIcons.user_line, 'title': 'Profile', 'index': 1, 'screen': DoctorProfileScreen(), 'route': '/doctor-profile'},
        {'icon': RemixIcons.calendar_check_line, 'title': 'Appointments', 'index': 2, 'screen': NewAppointmentsScreen(), 'route': '/appointments'},
        {'icon': RemixIcons.file_list_line, 'title': 'Patients', 'index': 3, 'screen': PatientListScreen(), 'route': '/patients'},
        {'icon': RemixIcons.notification_line, 'title': 'Notification', 'index': 4, 'screen': DoctorDashboardScreen(), 'route': '/notifications'},
        {'icon': RemixIcons.logout_circle_line, 'title': 'Logout', 'index': 5, 'screen': LoginView(), 'route': '/login'},
      ] :
      [
        {'icon': TablerIcons.brand_speedtest, 'title': 'Home', 'index': 0, 'screen': ProceduresScreen(), 'route': '/procedures'},
        {'icon': RemixIcons.user_line, 'title': 'Profile', 'index': 1, 'screen': Profile(), 'route': '/profile'},
        {'icon': RemixIcons.calendar_check_line, 'title': 'Appointments', 'index': 2, 'screen': AppointmentFlowPage(), 'route': '/appointments'},
        {'icon': RemixIcons.file_list_line, 'title': 'Doctor List', 'index': 3, 'screen': DoctorListScreen(), 'route': '/doctors'},
        {'icon': RemixIcons.notification_line, 'title': 'Notification', 'index': 4, 'screen': ProceduresScreen(), 'route': '/notifications'},
        {'icon': RemixIcons.logout_circle_line, 'title': 'Logout', 'index': 5, 'screen': LoginView(), 'route': '/login'},
      ];

    return WillPopScope(
      onWillPop: () async {
        if (_isDrawerOpen) {
          _advancedDrawerController.hideDrawer();
          return false;
        }
        if (Get.currentRoute != '/') {
          Get.back();
          return false;
        }
        return true;
      },
      child: AdvancedDrawer(
        backdropColor: AppColors.bgColor,
        controller: _advancedDrawerController,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        animateChildDecoration: true,
        rtlOpening: false,
        openScale: 0.8,
        openRatio: 0.7,
        childDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Color(0x40C7C7C7),
              blurRadius: 25.0,
              offset: Offset(0, 0),
            ),
          ],
        ),
        drawer: SafeArea(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                    child: Row(
                      children: [
                        Container(
                          width: 8*SizeConfig.heightMultiplier,
                          height:8*SizeConfig.heightMultiplier,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x40000000),
                                blurRadius: 15,
                                offset: Offset(0, 4),
                              ),
                            ],
                            image: DecorationImage(
                              image: AssetImage(AppAssets.profile2),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        CustText(
                         name: "Amir Shaikh",
                          size: 1.6,
                          color: AppColors.textColor,
                          fontWeightName: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),

                  const Divider(color: Colors.white24),

                  ...drawerItems.map((item) {
                    return _buildDrawerItem(
                      item['icon'],
                      item['title'],
                      item['index'],
                      item['screen'],
                    );
                  }).toList(),
                ],
              ),
              Positioned(
                top: 20,
                right: 0,
                child: GestureDetector(
                  onTap: () => _advancedDrawerController.hideDrawer(),
                  child:Icon(TablerIcons.arrow_left, color: AppColors.blue, size: 24)
                ),
              ),
            ],
          ),
        ),
        child: Stack(
          children: [
            widget.child,
            if (_isDrawerOpen)
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: GradientBoxBorder(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xCCFFFFFF),
                            Color(0x66C1E3FD),
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                        width: 2.0,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, int index, Widget destinationScreen) {
    final isSelected = index == 0; // Only home (index 0) is selected
    return ListTile(
      leading: Container(
        width: 6 * SizeConfig.heightMultiplier,
        height: 6 * SizeConfig.heightMultiplier,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: isSelected ? LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [
              Color(0x80FFFFFF),
              Color(0xff6EB0FE)
            ],
            transform: GradientRotation(335.89 * (3.14159 / 180)),
          ) : null,
          border: GradientBoxBorder(
            gradient: LinearGradient(
              colors: [
                Color(0xCCFFFFFF),
                Color(0x66C1E3FD),
              ],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
            width: 2.0,
          ),
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : AppColors.textColorLight,
          size: 22,
        )),
      title: CustText(
        name: title,
        size: 1.8,
        color: isSelected ? AppColors.primary : AppColors.textColor4,
        fontWeightName: FontWeight.w500,
      ),
      onTap: () {
        _advancedDrawerController.hideDrawer();
        print("is doctor==${_drawerController.isDoctor.value}");
        switch (index) {
          case 0: // Home
            if (_drawerController.isDoctor.value) {
              Get.to(() => DoctorDashboardScreen());
            } else {
              Get.to(() => ProceduresScreen());
            }
            break;
          case 1: // Profile
            if (_drawerController.isDoctor.value) {
              Get.to(() => DoctorProfileScreen());
            } else {
              Get.to(() => Profile());
            }
            break;
          case 2: // Appointments
            if (_drawerController.isDoctor.value) {
              Get.to(() => NewAppointmentsScreen());
            } else {
              Get.to(() => AppointmentFlowPage());
            }
            break;
          case 3: // Patients/Doctor List
            if (_drawerController.isDoctor.value) {
              Get.to(() => PatientListScreen());
            } else {
              Get.to(() => DoctorListScreen());
            }
            break;
          case 4: // Notifications
            // TODO: Implement notifications screen
            break;
          case 5: // Logout
            Get.dialog(
              AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                title: CustText(
                  name: "Logout",
                  size: 2.0,
                  color: AppColors.textColor,
                  fontWeightName: FontWeight.w600,
                ),
                content: CustText(
                  name: "Are you sure you want to logout?",
                  size: 1.6,
                  color: AppColors.textColor,
                  fontWeightName: FontWeight.w500,
                ),
                actions: [
                  TextButton(
                    onPressed: () => Get.back(),
                    child: CustText(
                      name: "Cancel",
                      size: 1.6,
                      color: AppColors.textColor,
                      fontWeightName: FontWeight.w500,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.back(); // Close dialog
                      Get.offAll(() => LoginView()); // Navigate to login
                    },
                    child: CustText(
                      name: "Logout",
                      size: 1.6,
                      color: AppColors.primary,
                      fontWeightName: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
            break;
        }
      },
    );
  }
}
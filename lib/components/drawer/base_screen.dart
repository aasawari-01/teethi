import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:teethi/components/drawer/drawer_screen.dart';
import 'package:teethi/widgets/custom_app_bar.dart';
import 'package:teethi/utils/size_config.dart';

import '../../constants/colors.dart';

class BaseScreen extends StatefulWidget {
  final String title;
  final Widget body;
  final VoidCallback? onBackPressed;
  final bool showDrawer;

  const BaseScreen({
    Key? key,
    required this.title,
    required this.body,
    this.onBackPressed,
    this.showDrawer = false, // Default to false, only enable for dashboard screens
  }) : super(key: key);

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  late DrawerScreenState? _drawerState;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        _drawerState = widget.showDrawer ? context.findAncestorStateOfType<DrawerScreenState>() : null;
        return SafeArea(
          child: Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(kToolbarHeight),
              child: CustomAppBar(
              showDrawer: widget.showDrawer,
              title: widget.title,
                onLeadingPressed: widget.onBackPressed,
                drawerController: widget.showDrawer ? _drawerState?.drawerController : null,
              ),
            ),
            body: widget.showDrawer && _drawerState != null
                ? ValueListenableBuilder<AdvancedDrawerValue>(
                    valueListenable: _drawerState!.drawerController,
                    builder: (context, value, child) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        decoration: BoxDecoration(
                          color: AppColors.bgColor,
                          boxShadow: value.visible
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        child: widget.body,
                      );
                    },
                  )
                : widget.body,
          ),
        );
      },
    );
  }
} 
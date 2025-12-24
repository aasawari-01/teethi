import 'package:flutter/material.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import '../../../../widgets/cust_text.dart';
import '../../../../widgets/cust_textfield.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/custom_app_bar.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

import '../../../constants/app_images.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({Key? key}) : super(key: key);

  @override
  _DoctorProfileScreenState createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  int _selectedSegment = 0; // 0: Personal, 1: Professional, 2: Bank

  // TextEditingControllers for form fields
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _healthAuthorityController = TextEditingController();
  final TextEditingController _specializationController = TextEditingController();

  // TODO: Add controllers for Professional Details and Bank Details fields

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _healthAuthorityController.dispose();
    _specializationController.dispose();
    // TODO: Dispose controllers for other segments
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
     title: 'My Profile',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 6 * SizeConfig.heightMultiplier), // Space for the profile picture above the card
            Stack(
              clipBehavior: Clip.none, // Allows positioning widgets outside the stack bounds
              children: [
                // Main Profile Details Card
                Container(
                  width: 90 * SizeConfig.widthMultiplier, // Adjust width
                  margin: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier), // Center the card
                  padding: EdgeInsets.symmetric(vertical: 2 * SizeConfig.heightMultiplier, horizontal: 4 * SizeConfig.widthMultiplier), // Padding inside the card
                  decoration: BoxDecoration(
                    color: AppColors.bgColor, // White background for the card
                    borderRadius: BorderRadius.circular(32), // Rounded corners
                    boxShadow: [ // Box shadow
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2), // Adjust shadow color and properties
                        spreadRadius: 1,
                        blurRadius: 25,
                        offset: Offset(0, 0),
                      ),
                    ],
                    // TODO: Add subtle gradient background if needed
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 6 * SizeConfig.heightMultiplier), // Space for profile picture inside card
                      // Segmented Control
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildSegmentButton(0, 'Personal details'),
                          _buildSegmentButton(1, 'Professional Details'),
                          _buildSegmentButton(2, 'Bank Details'),
                        ],
                      ),
                      SizedBox(height: 3 * SizeConfig.heightMultiplier), // Space below segment control
                      
                      // --- Form Fields (Conditional based on selected segment) ---
                      _buildFormFields(_selectedSegment),

                      SizedBox(height: 2 * SizeConfig.heightMultiplier), // Space at the bottom of the card
                    ],
                  ),
                ),

                // Profile Picture
                Positioned(
                  top: - (10 * SizeConfig.heightMultiplier / 2), // Position above the card, half of its height
                  left:  SizeConfig.widthMultiplier / 2,
                  right: SizeConfig.widthMultiplier / 2,
                  child: Container(
                    width: 10 * SizeConfig.heightMultiplier, // Size of the profile circle
                    height: 10 * SizeConfig.heightMultiplier,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.bgColor, // Background color for the circle
                      border: Border.all(color: AppColors.bgColor, width: 3), // White border
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x40000000),
                          blurRadius: 15,
                          offset: Offset(0, 4),
                        ),
                      ],
                      image: DecorationImage(
                        image: AssetImage(AppAssets.profile2),
                      ),
                    ),
                  ),
                ),

                // Edit Icon
                Positioned(
                  top: 2 * SizeConfig.heightMultiplier, // Adjust vertical position
                  right: 8 * SizeConfig.widthMultiplier, // Adjust horizontal position relative to the card
                  child: GestureDetector(
                    onTap: () {
                      // TODO: Implement edit functionality
                    },
                    child: Icon(
                      TablerIcons.edit,
                      color: AppColors.blue, // Icon color
                      size: 3 * SizeConfig.heightMultiplier, // Icon size
                    ),
                  ),
                ),
              ],
            ),
            // Add any other widgets below the main card if needed
            SizedBox(height: 20), // Space at the very bottom
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentButton(int segmentIndex, String text) {
    final bool isSelected = _selectedSegment == segmentIndex;
    return GestureDetector(
      onTap: () => setState(() => _selectedSegment = segmentIndex),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), // Adjust padding
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent, // Highlight when selected
          borderRadius: BorderRadius.circular(35), // Rounded corners
          boxShadow: isSelected ? [ // Shadow for selected segment
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3), // Adjust shadow
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ] : null,
        ),
        child: CustText(
          name: text,
          size: 1.3, // Adjust size
          color: isSelected ? AppColors.bgColor : AppColors.textColorLight, // Text color
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 0.8 * SizeConfig.heightMultiplier), // Adjust padding
      child: CustText(
        name: text,
        size: 1.6, // Adjust size
        color: AppColors.textColor, // Use appropriate color
      ),
    );
  }

  Widget _buildFormFields(int segmentIndex) {
    switch (segmentIndex) {
      case 0:
        return _buildPersonalDetailsFields();
      case 1:
        return _buildProfessionalDetailsFields();
      case 2:
        return _buildBankDetailsFields();
      default:
        return Container();
    }
  }

  Widget _buildPersonalDetailsFields() {
    // TODO: Use TextEditingControllers and populate with actual data
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel("First Name"),
        CustomTextField(
          controller: _firstNameController,
          hintText: "Enter Name",
        ),
        SizedBox(height: 2 * SizeConfig.heightMultiplier),
        _buildLabel("Last Name"),
        CustomTextField(
          controller: _lastNameController,
          hintText: "Enter Last Name",
        ),
        SizedBox(height: 2 * SizeConfig.heightMultiplier),
        _buildLabel("Mobile No."),
        CustomTextField(
          controller: _mobileController,
          hintText: "Enter Mobile No.",
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: 2 * SizeConfig.heightMultiplier),
        _buildLabel("Email ID"),
        CustomTextField(
          controller: _emailController,
          hintText: "Enter Email ID",
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 2 * SizeConfig.heightMultiplier),
        _buildLabel("Password"),
        CustomTextField(
          controller: _passwordController,
          hintText: "Enter Password",
          obscureText: true,
        ),
         SizedBox(height: 2 * SizeConfig.heightMultiplier),
        _buildLabel("Health Authority Registration No."),
        CustomTextField(
          controller: _healthAuthorityController,
          hintText: "#121212121212", // Example hint
        ),
         SizedBox(height: 2 * SizeConfig.heightMultiplier),
        _buildLabel("Select Specialization"),
        CustomTextField(
          controller: _specializationController,
          hintText: "Orthodontist", // Example hint
           readOnly: true, // Make it read-only as it's a selection
           suffixIcon: Icon(Icons.arrow_drop_down), // Add a dropdown icon
        ),
      ],
    );
  }

  Widget _buildProfessionalDetailsFields() {
    // TODO: Implement professional details form fields
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: []
    );
  }

  Widget _buildBankDetailsFields() {
    // TODO: Implement bank details form fields
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      ],
    );
  }
} 
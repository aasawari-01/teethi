import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:teethi/components/drawer/base_screen.dart';
import 'package:teethi/widgets/cust_text.dart';
import 'package:teethi/widgets/cust_textfield.dart';

import '../../../../constants/app_images.dart';
import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';

class MyProfileScreen extends StatefulWidget {
  @override
  _MyProfileScreenState createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  int _selectedSegment = 0; // 0 for Personal Details, 1 for Medical Details

  // Example controllers for the text fields (you'll need one for each field)
  final TextEditingController _firstNameController = TextEditingController(text: 'Amir');
  final TextEditingController _lastNameController = TextEditingController(text: 'Shaikh');
  final TextEditingController _dobController = TextEditingController(text: '10/05/1980');
  final TextEditingController _ageController = TextEditingController(text: '44');
  final TextEditingController _genderController = TextEditingController(text: 'Male');
  final TextEditingController _bloodGroupController = TextEditingController(text: 'A+');
  final TextEditingController _emailController = TextEditingController(text: 'amir@gmail.com');
  final TextEditingController _passwordController = TextEditingController(text: '********');
  final TextEditingController _mobileController = TextEditingController(text: '+971 58 654 7891');

  @override
  void dispose() {
    // Dispose controllers when the widget is removed
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dobController.dispose();
    _ageController.dispose();
    _genderController.dispose();
    _bloodGroupController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 0.8 * SizeConfig.heightMultiplier),
      child: CustText(
          name: text,
          size: 1.6,
          color: AppColors.textColor, // Use appropriate color
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BaseScreen(
        title: 'My Profile',
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 6 * SizeConfig.heightMultiplier),
              Stack( // Use Stack to position the edit icon over the card
                clipBehavior: Clip.none, // Allows positioned widgets outside the stack bounds
                children: [
                  Container( // The main card container
                    width: 90 * SizeConfig.widthMultiplier, // Adjust width
                    margin: EdgeInsets.symmetric(
                      horizontal: 5 * SizeConfig.widthMultiplier, // Center the card
                    ),
                    padding: EdgeInsets.symmetric(vertical: 2 * SizeConfig.heightMultiplier, horizontal: 4 * SizeConfig.widthMultiplier), // Padding inside the card
                    decoration: BoxDecoration(
                      color: AppColors.bgColor, // White background for the card
                      borderRadius: BorderRadius.circular(32), // Rounded corners
                      boxShadow: [ // Box shadow similar to other cards
                        BoxShadow(
                          color: Color(0x40C7C7C7), // Adjust shadow color and properties
                          blurRadius: 25,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 6 * SizeConfig.heightMultiplier),
                        Row(
                          mainAxisSize: MainAxisSize.min, // Make the row take minimum space
                          children: [
                            // Personal Details Segment
                            GestureDetector(
                              onTap: () => setState(() => _selectedSegment = 0),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: _selectedSegment == 0 ? AppColors.primary : Colors.transparent, // Highlight when selected
                                  borderRadius: BorderRadius.circular(35), // Rounded corners for segment
                                  boxShadow: _selectedSegment == 0 ? [ // Shadow for selected segment
                                    BoxShadow(
                                      color: AppColors.primary.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: Offset(0, 4),
                                    ),
                                  ] : null,
                                ),
                                child: CustText(
                                  name: 'Personal details',
                                  size: 1.4,
                                  color: _selectedSegment == 0 ? AppColors.bgColor : AppColors.textColorLight, // Text color
                                ),
                              ),
                            ),
                            SizedBox(width: 8), // Space between segments
                            // Medical Details Segment
                            GestureDetector(
                              onTap: () => setState(() => _selectedSegment = 1),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: _selectedSegment == 1 ? AppColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(35),
                                  boxShadow: _selectedSegment == 1 ? [
                                    BoxShadow(
                                      color: AppColors.primary.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: Offset(0, 4),
                                    ),
                                  ] : null,
                                ),
                                child: CustText(
                                  name: 'Medical Details',
                                  size: 1.4,
                                  color: _selectedSegment == 1 ? AppColors.bgColor : AppColors.textColorLight,
                                ),
                              ),
                            ),
                          ],
                        ),
            
                        SizedBox(height: 3 * SizeConfig.heightMultiplier), // Space below segment control
            
                        // --- Form Fields (Conditional based on selected segment) ---
                        _selectedSegment == 0 ?
                        // Personal Details Form Fields
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start, // Align labels and fields to the start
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
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildLabel("DOB"),
                                      CustomTextField(
                                        controller: _dobController,
                                        hintText: "Select Date",
                                        // TODO: Implement date picker
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 2 * SizeConfig.widthMultiplier),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildLabel("Age"),
                                      CustomTextField(
                                        controller: _ageController,
                                        hintText: "Enter Age",
                                        keyboardType: TextInputType.number,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 2 * SizeConfig.heightMultiplier),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildLabel("Gender"),
                                      CustomTextField(
                                        controller: _genderController,
                                        hintText: "Select Gender",
                                        // TODO: Implement dropdown or selection
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 2 * SizeConfig.widthMultiplier),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildLabel("Blood Group"),
                                      CustomTextField(
                                        controller: _bloodGroupController,
                                        hintText: "Select Blood Group",
                                        // TODO: Implement dropdown or selection
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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
                            _buildLabel("Mobile No."),
                            CustomTextField(
                              controller: _mobileController,
                              hintText: "Enter Mobile No.",
                              keyboardType: TextInputType.phone,
                            ),
                            // Add more fields as needed based on Personal Details
                          ],
                        )
                            :
                        // Medical Details Form Fields (Placeholder)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel("Medical History"),
                            CustomTextField(
                              controller: TextEditingController(), // Use a dedicated controller
                              hintText: "Enter Medical History",
                              maxLines: 3,
                            ),
                            SizedBox(height: 2 * SizeConfig.heightMultiplier),
                            _buildLabel("Allergies"),
                            CustomTextField(
                              controller: TextEditingController(), // Use a dedicated controller
                              hintText: "Enter Allergies",
                              maxLines: 3,
                            ),
                            // Add more medical fields
                          ],
                        ),
                        SizedBox(height: 2 * SizeConfig.heightMultiplier), // Space at the bottom of the card
                      ],
                    ),
                  ),
            
                  // Profile Picture (Positioned above the card)
                  Positioned(
                    top: - (10 * SizeConfig.heightMultiplier / 2),
                    left:  SizeConfig.widthMultiplier / 2,
                    right: SizeConfig.widthMultiplier / 2,
                    child: Container(
                      width: 10 * SizeConfig.heightMultiplier, // Size of the profile circle
                      height: 10 * SizeConfig.heightMultiplier,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.bgColor, // Background color for the circle
                        border: Border.all(color: AppColors.bgColor, width: 3), // White border around the image
                        boxShadow: [ // Shadow for the profile picture circle
                          BoxShadow(
                            color: Color(0x40000000), // Adjust shadow color and properties
                            blurRadius: 15,
                            offset: Offset(0, 4),
                          ),
                        ],
                        image: DecorationImage(
                          image: AssetImage(AppAssets.profile2), // Your profile image asset
                          // fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
            
                  // Edit Icon (Positioned next to the card)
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
                        size: 3* SizeConfig.heightMultiplier, // Icon size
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
      ),
    );
  }
}
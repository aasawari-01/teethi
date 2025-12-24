import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/cust_border.dart';
import '../../../../widgets/cust_button.dart';
import '../../../../widgets/cust_text.dart';



class TeethSelectionDialog extends StatefulWidget {
  final Set<String> initialSelectedTeeth;
  final Function(Set<String>) onTeethSelected;

  const TeethSelectionDialog({
    Key? key,
    required this.initialSelectedTeeth,
    required this.onTeethSelected,
  }) : super(key: key);

  @override
  State<TeethSelectionDialog> createState() => _TeethSelectionDialogState();
}

class _TeethSelectionDialogState extends State<TeethSelectionDialog> {
  late Set<String> selectedTeeth;

  @override
  void initState() {
    super.initState();
    selectedTeeth = Set.from(widget.initialSelectedTeeth);
  }

  Widget _buildTeethSection(String title, bool isUpper) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustText(
          name: title,
          size: 1.6,
          fontWeightName: FontWeight.w500,
        ),
        SizedBox(height: 1.2 * SizeConfig.heightMultiplier),
        CustBorder(
          child: SizedBox(
            width: double.infinity,
            height: 30 * SizeConfig.heightMultiplier,
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(3 * SizeConfig.widthMultiplier),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 1 * SizeConfig.heightMultiplier,
                crossAxisSpacing: 4 * SizeConfig.widthMultiplier,
                mainAxisExtent: 6 * SizeConfig.heightMultiplier,
              ),
              itemCount: 16,
              itemBuilder: (context, index) {
                final toothNumber = index + 1;
                final toothId = '${isUpper ? 'Upper' : 'Lower'} $toothNumber';
                final isSelected = selectedTeeth.contains(toothId);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        selectedTeeth.remove(toothId);
                      } else {
                        selectedTeeth.add(toothId);
                      }
                    });
                  },
                  child: CustBorder(
                    borderRadius: 12,
                    color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/images/tooth_images/${isUpper ? 'U' : 'L'}_$toothNumber.svg',
                          height: 6*SizeConfig.imageSizeMultiplier,
                          colorFilter: isSelected
                              ? ColorFilter.mode(AppColors.primary, BlendMode.srcIn)
                              : null,
                        ),
                        SizedBox(height: 0.2 * SizeConfig.heightMultiplier),
                        CustText(
                          name: toothNumber.toString(),
                          size: 1.4,
                          color: isSelected ? AppColors.primary : AppColors.textColor,
                          fontWeightName: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(35),
      ),
      child: CustBorder(
        horizontalPadding: 4,
        verticalPadding: 2,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustText(
              name: 'Select Teeth',
              size: 2.0,
              fontWeightName: FontWeight.w600,
            ),
            SizedBox(height: 1 * SizeConfig.heightMultiplier),
            _buildTeethSection('Upper', true),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
            _buildTeethSection('Lower', false),
            SizedBox(height: 1 * SizeConfig.heightMultiplier),
            Row(
              children: [
                if (selectedTeeth.isNotEmpty)
                  Expanded(
                    child: CustButton(
                      name: 'Clear All',
                      size: double.infinity,
                      onSelected: (_) {
                        setState(() {
                          selectedTeeth.clear();
                        });
                      },
                    ),
                  ),
                if (selectedTeeth.isNotEmpty) SizedBox(width: 8),
                Expanded(
                  child: CustButton(
                    name: 'Confirm',
                    size: double.infinity,
                    onSelected: (_) {
                      widget.onTeethSelected(selectedTeeth);
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
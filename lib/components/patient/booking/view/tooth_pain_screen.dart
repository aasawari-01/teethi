import 'package:flutter/material.dart';
import 'package:teethi/components/patient/booking/view/teeth_selection_dialogue.dart';
import 'package:teethi/constants/app_images.dart';

import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/cust_border.dart';
import '../../../../widgets/cust_button.dart';
import '../../../../widgets/cust_text.dart';
import '../../../../widgets/cust_textfield.dart';
import 'tooth_diagram.dart';

class ToothPainScreen extends StatefulWidget {
  final VoidCallback onNext;
  const ToothPainScreen({required this.onNext});

  @override
  State<ToothPainScreen> createState() => _ToothPainScreenState();
}

class _ToothPainScreenState extends State<ToothPainScreen> {
  Set<String> selectedTeeth = {};
  String? selectedProblem;
  final TextEditingController descriptionController = TextEditingController();

  void _showTeethSelectionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return TeethSelectionDialog(
          initialSelectedTeeth: selectedTeeth,
          onTeethSelected: (Set<String> teeth) {
            setState(() {
              selectedTeeth = teeth;
            });
          },
        );
      },
    );
  }

  String _formatSelectedTeeth() {
    if (selectedTeeth.isEmpty) return '';

    List<String> upperTeeth = [];
    List<String> lowerTeeth = [];

    for (String tooth in selectedTeeth) {
      if (tooth.startsWith('Upper')) {
        upperTeeth.add(tooth.split(' ')[1]);
      } else {
        lowerTeeth.add(tooth.split(' ')[1]);
      }
    }

    String result = '';
    if (upperTeeth.isNotEmpty) {
      result += 'Upper: ${upperTeeth.join(", ")}';
    }
    if (lowerTeeth.isNotEmpty) {
      if (result.isNotEmpty) result += '\n';
      result += 'Lower: ${lowerTeeth.join(", ")}';
    }
    return result;
  }

  Set<String> _parseFormattedTeeth(String formattedTeeth) {
    Set<String> selectedTeeth = {};

    if (formattedTeeth.isEmpty) return selectedTeeth;

    List<String> lines = formattedTeeth.split('\n');

    for (String line in lines) {
      if (line.startsWith('Upper:')) {
        String teeth = line.replaceFirst('Upper: ', '');
        selectedTeeth.addAll(
          teeth.split(', ').map((t) => 'Upper $t'),
        );
      } else if (line.startsWith('Lower:')) {
        String teeth = line.replaceFirst('Lower: ', '');
        selectedTeeth.addAll(
          teeth.split(', ').map((t) => 'Lower $t'),
        );
      }
    }

    return selectedTeeth;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
            ToothDiagramWithMarkers(
              selectedTeeth:_parseFormattedTeeth(_formatSelectedTeeth()),
              imageProvider: AssetImage(AppAssets.tooth_diagram),
                onTap: () => _showTeethSelectionDialog()
            ),
            // Stack(
            //   children: [
            //     Container(
            //       decoration: BoxDecoration(
            //         color: AppColors.bgColor,
            //         borderRadius: BorderRadius.circular(32),
            //         boxShadow: [
            //           BoxShadow(
            //             color: Color(0x40C7C7C7),
            //             blurRadius: 25,
            //             offset: Offset(0, 0),
            //           ),
            //         ],
            //       ),
            //       padding: EdgeInsets.all(16),
            //       child: Image.asset(
            //         'assets/images/tooth_diagram.png',
            //         width: double.infinity,
            //       ),
            //     ),
            //     Positioned.fill(
            //       child: Column(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         mainAxisSize:MainAxisSize.max,
            //           children: [
            //         CustText(name: "Upper", size: 1.8,fontWeightName: FontWeight.w500,),
            //             CustText(name: 'Selected Teeth: $_formatSelectedTeeth', size: 1.8,fontWeightName: FontWeight.w500,)
            //       ],),
            //     )
            //   ],
            // ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),

            CustButton(
              name: 'Select Teeth',
              size: double.infinity,
              onSelected: (_) => _showTeethSelectionDialog(),
            ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),

            if (selectedTeeth.isNotEmpty)
              CustBorder(
                horizontalPadding: 4,
                verticalPadding: 3,
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustText(
                        name: 'Selected Teeth:',
                        size: 1.6,
                        fontWeightName: FontWeight.w600,
                      ),
                      SizedBox(height: 8),
                      CustText(
                        name: _formatSelectedTeeth(),
                        size: 1.4,
                        fontWeightName: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ),

            SizedBox(height: 2 * SizeConfig.heightMultiplier),

            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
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
                              name: 'Select Problem',
                              size: 2.0,
                              fontWeightName: FontWeight.w600,
                            ),
                            SizedBox(height: 2 * SizeConfig.heightMultiplier),
                            ...['Cavity', 'Pain', 'Broken'].map((problem) =>
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedProblem = problem;
                                    });
                                    Navigator.pop(context);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 1.5 * SizeConfig.heightMultiplier,
                                      horizontal: 2 * SizeConfig.widthMultiplier,
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          selectedProblem == problem
                                              ? Icons.radio_button_checked
                                              : Icons.radio_button_unchecked,
                                          color: selectedProblem == problem
                                              ? AppColors.primary
                                              : AppColors.textColorLight4,
                                          size: 20,
                                        ),
                                        SizedBox(width: 2 * SizeConfig.widthMultiplier),
                                        CustText(
                                          name: problem,
                                          size: 1.6,
                                          color: selectedProblem == problem
                                              ? AppColors.primary
                                              : AppColors.textColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ).toList(),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              child: AbsorbPointer(
                child: CustomTextField(
                  controller: TextEditingController(text: selectedProblem),
                  labelText: 'Select the problem',
                  hintText: 'Choose problem type',
                  suffixIcon: Icon(Icons.arrow_drop_down),
                  readOnly: true,
                ),
              ),
            ),
            SizedBox(height: 1 * SizeConfig.heightMultiplier),
            CustomTextField(
              controller: descriptionController,
              labelText: 'Description',
              hintText: 'Enter description',
              maxLines: 1,
            ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
            CustButton(
              name: 'Choose an Appointment',
              size: double.infinity,
              onSelected: (_) => widget.onNext(),
            ),
            SizedBox(height: 2 * SizeConfig.heightMultiplier),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    descriptionController.dispose();
    super.dispose();
  }
}

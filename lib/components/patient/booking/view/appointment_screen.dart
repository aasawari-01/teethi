import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';


import '../../../../constants/colors.dart';
import '../../../../utils/size_config.dart';
import '../../../../widgets/cust_border.dart';
import '../../../../widgets/cust_button.dart';
import '../../../../widgets/cust_text.dart';
import '../controller/appointment_controller.dart';

class AppointmentScreen extends GetView<AppointmentController> {
  final VoidCallback onNext;

  const AppointmentScreen({Key? key, required this.onNext}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final appointment = controller.appointment;
      
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5 * SizeConfig.widthMultiplier, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustBorder(
                horizontalPadding: 4,
                verticalPadding: 1.5,
                child: TableCalendar(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: appointment.selectedDate,
                  currentDay: appointment.selectedDate,
                  calendarFormat: CalendarFormat.week,
                  headerStyle: HeaderStyle(
                    titleCentered: true,
                    formatButtonVisible: false,
                    leftChevronVisible: false,
                    rightChevronVisible: false,
                    titleTextFormatter: (date, locale) =>
                        DateFormat('MMMM yyyy').format(date),
                    titleTextStyle: GoogleFonts.notoSans(
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 1.8 * SizeConfig.textMultiplier,
                    ),
                  ),
                  daysOfWeekHeight: 0,
                  rowHeight: 70,
                  selectedDayPredicate: (day) => isSameDay(appointment.selectedDate, day),
                  onDaySelected: (selected, focused) {
                    controller.selectDate(selected);
                  },
                  calendarBuilders: CalendarBuilders(
                    defaultBuilder: (context, day, focusedDay) {
                      return _DayCell(day: day, selected: false);
                    },
                    selectedBuilder: (context, day, focusedDay) {
                      return _DayCell(day: day, selected: true);
                    },
                    todayBuilder: (context, day, focusedDay) {
                      return _DayCell(day: day, selected: false);
                    },
                  ),
                ),
              ),
              SizedBox(height: 2 * SizeConfig.heightMultiplier),
              CustBorder(
                horizontalPadding: 6,
                verticalPadding: 3,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: ['Morning', 'Afternoon', 'Evening'].map((period) {
                        return GestureDetector(
                          onTap: () => controller.selectPeriod(period),
                          child: _TimeSlot(
                            label: period,
                            selected: appointment.selectedPeriod == period,
                          ),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 1 * SizeConfig.heightMultiplier),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.timeSlots[appointment.selectedPeriod]!.length,
                      padding: EdgeInsets.symmetric(
                        vertical: 2 * SizeConfig.heightMultiplier,
                        horizontal: 3 * SizeConfig.widthMultiplier,
                      ),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 5 * SizeConfig.heightMultiplier,
                        crossAxisSpacing: 6 * SizeConfig.widthMultiplier,
                        mainAxisSpacing: 3 * SizeConfig.heightMultiplier,
                      ),
                      itemBuilder: (context, index) {
                        final time = controller.timeSlots[appointment.selectedPeriod]![index];
                        return GestureDetector(
                          onTap: () => controller.selectTime(time),
                          child: _TimeButton(
                            time: time,
                            selected: appointment.selectedTime == time,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6 * SizeConfig.heightMultiplier),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustText(
                    name: 'Upload Reports',
                    size: 1.6,
                    fontWeightName: FontWeight.w500,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8 * SizeConfig.widthMultiplier,
                      vertical: 1 * SizeConfig.heightMultiplier,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.bgColor,
                      border: GradientBoxBorder(
                        gradient: LinearGradient(
                          colors: [
                            Color(0x70BCBCBC),
                            Color(0x4DFFFFFF),
                          ],
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                        ),
                        width: 1.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x33ADADAD),
                          blurRadius: 15.0,
                          offset: Offset(0, 0),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: CustText(
                        name: "Browse",
                        size: 1.6,
                        fontWeightName: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              if (controller.error != null)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    controller.error!,
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              SizedBox(height: 3 * SizeConfig.heightMultiplier),
              CustButton(
                name: 'Book an Appointment',
                size: double.infinity,
                onSelected: (_) async {
                  if (await controller.bookAppointment()) {
                    Get.snackbar(
                      'Success',
                      'Appointment booked successfully',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                    onNext(); // Navigate to next page
                  }
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  String _getToothNumberAsset(int toothNumber, bool isUpper) {
    return isUpper ? 'U$toothNumber' : 'L$toothNumber';
  }

  Widget _buildToothNumber(int toothNumber, bool isUpper) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/teeth/${_getToothNumberAsset(toothNumber, isUpper)}.png'),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  final DateTime day;
  final bool selected;

  const _DayCell({required this.day, required this.selected});

  @override
  Widget build(BuildContext context) {
    // Get the weekday abbreviation (e.g., "MO")
    final dayText = DateFormat.E().format(day).substring(0, 2).toUpperCase();
    // Get the date (e.g., "19")
    final dateText = DateFormat.d().format(day);
    print("day===$dayText :: $dateText");
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: selected
          ? BoxDecoration(
        gradient: LinearGradient(
          colors: [ Color(0xFF62E1F3),Color(0xFF6EB0FE),],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: GradientBoxBorder(
          gradient: LinearGradient(
            colors: [Color(0xCC26AFCE), Color(0x66C1E3FD)],
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
          ),
          width: 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x40C7C7C7),
            blurRadius: 25,
            offset: Offset(0, 0),
          ),
        ],
        borderRadius: BorderRadius.circular(16),
      ) : BoxDecoration(
        color: selected ? Colors.blue : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustText(
            name: dayText,
            color: selected ? AppColors.bgColor : AppColors.textColorLight4,
            size: 1.2,
            fontWeightName: FontWeight.w500,
          ),
          SizedBox(height: 1*SizeConfig.heightMultiplier),
          CustText(
            name: dateText,
            color: selected ? AppColors.bgColor : AppColors.textColorLight4,
            size: 1.2,
            fontWeightName: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}

class _TimeSlot extends StatelessWidget {
  final String label;
  final bool selected;
  const _TimeSlot({required this.label, this.selected = false});
  @override
  Widget build(BuildContext context) {
    return CustText(
      name: label,
      size: 1.6,
      color: selected ?AppColors.textButtonColor : AppColors.hintTextColor,
      fontWeightName: FontWeight.w400,
    );
  }
}

class _TimeButton extends StatelessWidget {
  final String time;
  final bool selected;
  const _TimeButton({required this.time, this.selected = false});

  @override
  Widget build(BuildContext context) {
    final unselectedBorderGradient = LinearGradient(
      colors: [
        Color(0xCCFFFFFF),
        Color(0x66C1E3FD),
      ],
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
    );
    final selectedBackgroundGradient = LinearGradient(
      colors: [ Color(0xFF62E1F3),Color(0xFF6EB0FE),],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.bgColor,
        gradient: selected ? selectedBackgroundGradient : null,
        border: selected
            ? Border.all(color: Colors.transparent, width: 2.0) // Use transparent border instead of null
            : GradientBoxBorder(
          gradient: unselectedBorderGradient,
          width: 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x33ADADAD),
            blurRadius: 10.0,
            offset: Offset(0, 5),
          ),
        ],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: CustText(
          name: time,
          size: 1.6,
          color: selected ? AppColors.bgColor : AppColors.textColor2,
          fontWeightName: FontWeight.w400,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../core/colors/app_const.dart';
import '../core/widgets/countries_model.dart';

class CustomPhoneField extends StatelessWidget {
  late final Color fillColor; // Updated to allow non-constant values
  final bool readOnly;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final CustomPhoneController customPhoneController =
      Get.put(CustomPhoneController());
  final String? num;

  CustomPhoneField({
    Key? key,
    this.validator,
    required this.controller,
    this.readOnly = false,
    Color? fillColor,
    this.num,
  }) : fillColor = fillColor ?? AppConst.inactiveInd.withOpacity(0.62);

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) {
        // int maxLength = Get.find<CustomPhoneController>().getMaxDigitLength();

        return TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          // inputFormatters: [LengthLimitingTextInputFormatter(maxLength)],
          // maxLength: maxLength,
          readOnly: readOnly,
          cursorColor: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : AppConst.text,
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : AppConst.text,
            fontSize: 13.sp,
          ),
          validator: validator,
          controller: controller,
          keyboardType: TextInputType.phone,
          // onChanged: (value) {
          //   // Remove leading '0' if it's the first character
          //   if (value.length == 1 && value.startsWith('0')) {
          //     controller.text = ''; // Clear the text
          //   }
          // },
          decoration: InputDecoration(
            errorStyle: TextStyle(
              color: Theme.of(context).brightness == Brightness.light
                  ? Colors.red
                  : Colors.orange,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.red
                    : Colors.orange,
              ),
              borderRadius: BorderRadius.circular(31.0),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(31.0),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(31.0),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: fillColor,
            errorMaxLines: 2,
            prefixIcon: GestureDetector(
              onTap: () {
                _showCountryBottomSheet(context);
              },
              child: Container(
                padding: EdgeInsets.only(
                    left: 30.h, top: 10.w, bottom: 10.w, right: 10.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() => SvgPicture.asset(
                          customPhoneController.selectedCountry.value.flagUrl,
                          height: 25.h,
                          width: 25.w,
                        )),
                    SizedBox(width: 8.w),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),
            hintText: num,
            hintStyle: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 13.sp,
              color: Theme.of(context).brightness == Brightness.light
                  ? AppConst.text
                  : Colors.white,
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          ),
        );
      },
    );
  }

  void _showCountryBottomSheet(BuildContext context) {
    final CustomPhoneController customPhoneController =
        Get.find<CustomPhoneController>();

    List<Countries> filteredCountries = List.from(countries);

    showModalBottomSheet(
      backgroundColor: Theme.of(context).colorScheme.background,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25.r),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return ClipRect(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintStyle:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 14.sp,
                                ),
                        hintText: "",
                        prefixIcon: const Icon(Icons.search),
                        border: InputBorder
                            .none, // Remove the line under the TextField
                      ),
                      onChanged: (value) {
                        setState(() {
                          filteredCountries = countries
                              .where((country) => country.name
                                  .toLowerCase()
                                  .contains(value.toLowerCase()))
                              .toList();
                        });
                      },
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      child: ListView.separated(
                        itemCount: filteredCountries.length,
                        separatorBuilder: (BuildContext context, int index) =>
                            Divider(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppConst.slidebtnright
                              : AppConst.text,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return ListTile(
                            leading: SvgPicture.asset(
                              filteredCountries[index].flagUrl,
                              height: 25.h,
                              width: 25.w,
                            ),
                            title: Row(
                              children: [
                                Text(
                                  filteredCountries[index].name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                Text(
                                  "(${filteredCountries[index].countryCode})",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                ),
                              ],
                            ),
                            onTap: () {
                              customPhoneController.updateSelectedCountry(
                                  filteredCountries[index]);
                              Navigator.pop(context); // Close the bottom sheet
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

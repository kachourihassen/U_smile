import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_bloc.dart';
import 'package:usmile/bloc/bloc_products/repo_product.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/echange/echange_widget.dart';
import 'package:usmile/pages/echange/product/echange_product.dart';

void Bottom_Sheet(BuildContext context) {
  final TranslationController _translationController = Get.find();
  showModalBottomSheet(
    backgroundColor: Theme.of(context).colorScheme.background,
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25.r),
      ),
    ),
    builder: (context) {
      return ClipRect(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 5.h),
              Container(
                height: 5.h,
                width: 80.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: const Color(0xFF787E89)),
              ),
              ListTile(
                leading: SvgPicture.asset(
                  Theme.of(context).brightness == Brightness.light
                      ? "assets/images/money_light.svg"
                      : "assets/images/money_dark.svg",
                ),
                title: Text(
                  _translationController.translations["pages"]["exchange"]
                      ["bank_transfer"],
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 14.sp,
                      ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EchangeWidget()),
                  );
                },
              ),
              Divider(
                color: const Color(0xFF707070).withOpacity(0.31),
                endIndent: 0.8,
              ),
              ListTile(
                enabled: false,
                leading: SvgPicture.asset(
                  Theme.of(context).brightness == Brightness.light
                      ? "assets/images/product_light.svg"
                      : "assets/images/product_dark.svg",
                ),
                title: Text(
                   _translationController.translations["pages"]["dashboard"]
                      ["product_exchangee"],
                  style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  // style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  //       fontSize: 14.sp,
                  //     ),
                ),
                onTap: () {
                  // add the product here
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          MultiBlocProvider(
                        providers: [
                          BlocProvider(
                            create: (context) =>
                                BlocProductBloc((ActivityFieldApiService())),
                          ),
                        ],
                        child: const exchange_product(),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
 
//  showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//     builder: (context) {
//       return GestureDetector(
//         onTap: () => Navigator.of(context).pop(),
//         child: Container(
//           color: Color.fromRGBO(0, 0, 0, 0.001),
//           child: GestureDetector(
//             onTap: () {},
//             child: DraggableScrollableSheet(
//               initialChildSize: 0.4,
//               minChildSize: 0.2,
//               maxChildSize: 0.75,
//               builder: (_, controller) {
//                 return Container(
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(25.0),
//                       topRight: Radius.circular(25.0),
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       Icon(
//                         Icons.remove,
//                         color: Colors.grey[600],
//                       ),
//                       Expanded(
//                         child: Column(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => EchangeWidget()),
//                                 );
//                               },
//                               child: Container(
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.max,
//                                   children: [
//                                     Image.asset("assets/images/Fly.png"),
//                                     Text(
//                                       "EchangeWidget",
//                                       style: TextStyle(
//                                           fontSize: 18.h, color: Colors.black),
//                                     ),
//                                     Icon(
//                                       Icons.account_balance,
//                                       size: 30.0,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             Divider(
//                               height: 12.h,
//                               color: Colors.black,
//                             ),
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.of(context).push(
//                                   PageRouteBuilder(
//                                     pageBuilder: (context, animation,
//                                             secondaryAnimation) =>
//                                         MultiBlocProvider(
//                                       providers: [
//                                         BlocProvider(
//                                           create: (context) => BlocProductBloc(
//                                               (ActivityFieldApiService())),
//                                         ),
//                                       ],
//                                       child: exchange_product(),
//                                     ),
//                                   ),
//                                 );
//                               },
//                               child: Container(
//                                 child: Row(
//                                   children: [
//                                     Image.asset("assets/images/Fly.png"),
//                                     Text(
//                                       "exchange_product",
//                                       style: TextStyle(
//                                           fontSize: 18.h, color: Colors.black),
//                                     ),
//                                     const Icon(
//                                       Icons.account_balance,
//                                       size: 30.0,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       );
//     },
//   );
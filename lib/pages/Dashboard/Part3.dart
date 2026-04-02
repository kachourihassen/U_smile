import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_state.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/widgets/filleuls_shimmer_loading.dart';

class Part3 extends StatefulWidget {
  const Part3({super.key});

  @override
  State<Part3> createState() => _Part3State();
}

DashRepo dashRepoService = DashRepo();

class _Part3State extends State<Part3> {
  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<DashbordBloc, DashbordState>(
          builder: (context, state) {
            if (state is DashbordInitial || state is DashbordLoading) {
              return Column(
                children: [
                  const TransactionShimmerLoading(),
                  SizedBox(height: 8.h),
                ],
              );
            } else if (state is DashbordSuccess) {
              return state.transactions!.length != 0
                  ? ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 8.h);
                      },
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: 1,
                      itemBuilder: (BuildContext context, int index) {
                        final transaction = state.transactions![index];
                        final partner =
                            transaction.ucoinsProductExchange?.product?.partner;
                        final id = transaction.id;

                        return GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (BuildContext context) {
                                return Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .background,
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(20),
                                      ),
                                    ),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Container(
                                            height: 8.h,
                                            width: 80.w,
                                            decoration: BoxDecoration(
                                                color: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? Colors.white
                                                        .withOpacity(0.5)
                                                    : Colors.grey,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        30.r)),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 20.h,
                                                horizontal: 15.w),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  width: 1,
                                                  color: Theme.of(context)
                                                              .brightness ==
                                                          Brightness.dark
                                                      ? const Color(0xFFE3E3E3)
                                                          .withOpacity(0.2)
                                                      : const Color(0xff511DE3)
                                                          .withOpacity(0.12),
                                                ),
                                                color: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? const Color(0xFF4E4E4E)
                                                        .withOpacity(0.2)
                                                    : const Color(0xff511DE3)
                                                        .withOpacity(0.12),
                                                borderRadius:
                                                    BorderRadius.circular(31.r),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 5.w,
                                                    vertical: 5.h),
                                                child: Column(
                                                  children: [
                                                    ListTile(
                                                      leading: Container(
                                                        height: 50.h,
                                                        width: 50.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.r),
                                                          border: Border.all(
                                                            width: 2,
                                                            color: Theme.of(context)
                                                                        .brightness ==
                                                                    Brightness
                                                                        .dark
                                                                ? const Color(
                                                                        0xFFE3E3E3)
                                                                    .withOpacity(
                                                                        0.2)
                                                                : AppConst.text
                                                                    .withOpacity(
                                                                        0.2),
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(4.0),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10.r),
                                                          child: Image.network(
                                                            partner?.image ??
                                                                "https://u-smile.be/my_content/uploads/2022/11/LOGO-POUR-APP_Plan-de-travail-1.png",
                                                            fit: BoxFit
                                                                .contain, // Resize the image automatically
                                                          ),
                                                        ),
                                                      ),
                                                      title: Obx(() => Text(
                                                            transaction.transactionNature
                                                                        .toString() ==
                                                                    "bank_transfer"
                                                                ? _translationController
                                                                            .translations["pages"]
                                                                        ["exchange"]
                                                                    [
                                                                    'bank_transfer']
                                                                : (transaction
                                                                            .transactionNature
                                                                            .toString() ==
                                                                        "inverse_bank_transaction"
                                                                    ? _translationController
                                                                            .translations["pages"]["exchange"]
                                                                        [
                                                                        'inverse_bank_transaction']
                                                                    : (transaction.transactionNature.toString() ==
                                                                            "usmile_service"
                                                                        ? _translationController.translations["pages"]["exchange"]
                                                                            [
                                                                            'usmile_service']
                                                                        : (transaction.transactionNature.toString() == "inverse_service_transaction"
                                                                            ? _translationController.translations["pages"]["exchange"]['inverse_service_transaction']
                                                                            : (transaction.transactionNature.toString() == "sponsorship"
                                                                                ? _translationController.translations["pages"]["exchange"]['sponsorship']
                                                                                : transaction.transactionNature.toString() == "survey"
                                                                                    ? _translationController.translations["pages"]["exchange"]['survey']
                                                                                    : transaction.transactionNature.toString())))),
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .bodyLarge
                                                                ?.copyWith(
                                                                  fontSize:
                                                                      14.sp,
                                                                ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            maxLines: 1,
                                                          )),
                                                      subtitle: Obx(() => Text(
                                                          transaction.transactionType
                                                                      .toString() ==
                                                                  'TransactionType.DEBIT'
                                                              ? _translationController
                                                                          .translations["pages"]
                                                                      ["exchange"]
                                                                  ['debit']
                                                              : _translationController
                                                                              .translations[
                                                                          "pages"]
                                                                      ["exchange"]
                                                                  ['credit'],
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        14.sp,
                                                                  ))),
                                                      trailing: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        children: [
                                                          Text(
                                                            '${transaction.transactionType.toString() == 'TransactionType.DEBIT' ? '-' : '+'}${transaction.transactionAmount!.toStringAsFixed(2)} €',
                                                            style: TextStyle(
                                                              fontSize: 14.sp,
                                                              color: transaction
                                                                          .transactionType
                                                                          .toString() ==
                                                                      'TransactionType.DEBIT'
                                                                  ? Colors
                                                                      .redAccent
                                                                  : AppConst
                                                                      .green,
                                                            ),
                                                          ),
                                                          Text(
                                                            DateFormat(
                                                                    'dd/MM/yyyy')
                                                                .format(transaction
                                                                        .createdAt
                                                                    as DateTime),
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displaySmall
                                                                ?.copyWith(
                                                                  fontSize:
                                                                      9.sp,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 10.h),
                                          Column(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 12.w),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      _translationController
                                                                  .translations[
                                                              "pages"]["exchange"]
                                                          ['reference'],
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodySmall
                                                          ?.copyWith(
                                                            fontSize: 12.sp,
                                                          ),
                                                    ),
                                                    Text(
                                                      "#${id.toString()}",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge
                                                          ?.copyWith(
                                                            fontSize: 14.sp,
                                                          ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 10.h),
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 12.w),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                        _translationController
                                                                    .translations[
                                                                "pages"]["exchange"]
                                                            ['exchange'],
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall
                                                            ?.copyWith(
                                                              fontSize: 12.sp,
                                                            )),
                                                    Text(
                                                      transaction
                                                          .transactionAmount!
                                                          .toStringAsFixed(2),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge
                                                          ?.copyWith(
                                                            fontSize: 14.sp,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 10.h),
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 12.w),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                        _translationController
                                                                    .translations[
                                                                "pages"][
                                                            "exchange"]['fees'],
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall
                                                            ?.copyWith(
                                                              fontSize: 12.sp,
                                                            )),
                                                    Text(
                                                      "00.00",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge
                                                          ?.copyWith(
                                                            fontSize: 14.sp,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(height: 10.h),
                                              Align(
                                                alignment:
                                                    Alignment.bottomRight,
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 12.w),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                          _translationController
                                                                          .translations[
                                                                      "pages"]
                                                                  ["exchange"]
                                                              ['total'],
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .green[400],
                                                              fontSize: 12.sp)),
                                                      SizedBox(height: 5.h),
                                                      Text(
                                                        "${transaction.transactionAmount!.toStringAsFixed(2)} U-Coin",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodyLarge
                                                            ?.copyWith(
                                                              fontSize: 20.sp,
                                                            ),
                                                      ),
                                                      SizedBox(height: 35.h)
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          if (transaction.ucoinsProductExchange
                                                      ?.status ==
                                                  'pending' ||
                                              transaction.ucoinsWireExchange
                                                      ?.status ==
                                                  'pending')
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 20.w,
                                                  vertical: 20.h),
                                              child: ElevatedButton(
                                                onPressed: () async {
                                                  bool success =
                                                      await dashRepoService
                                                          .cancelTransaction(
                                                              id.toString());

                                                  if (success) {
                                                    Navigator.pop(context);

                                                    print(
                                                        'Success: transaction cancelled');
                                                  } else {
                                                    print(
                                                        'Error: Failed to cancel transaction.');
                                                  }
                                                },
                                                style: ButtonStyle(
                                                  fixedSize:
                                                      MaterialStateProperty.all(
                                                          Size(300.w, 50.h)),
                                                  backgroundColor:
                                                      MaterialStateProperty.all(
                                                    Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? Colors.orange
                                                        : Colors.green,
                                                  ),
                                                  shape:
                                                      MaterialStateProperty.all(
                                                    RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10), // Replace with your desired border radius
                                                    ),
                                                  ),
                                                ),
                                                child: Text(
                                                  _translationController
                                                                  .translations[
                                                              "pages"]
                                                          ["create_profile"]
                                                      ['cancel'],
                                                  style: TextStyle(
                                                      fontFamily: "Montserrat",
                                                      fontSize: 14.sp,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ));
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? const Color(0xFFE3E3E3).withOpacity(0.2)
                                    : Colors.transparent,
                              ),
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.2)
                                  : const Color(0xff0E0867).withOpacity(0.10),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5.w, vertical: 5.h),
                              child: Column(
                                children: [
                                  ListTile(
                                    leading: Container(
                                      height: 50.h,
                                      width: 50.w,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(12.r),
                                        border: Border.all(
                                          width: 2,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? const Color(0xFFE3E3E3)
                                                  .withOpacity(0.2)
                                              : AppConst.text.withOpacity(0.2),
                                        ),
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                        child: Image.network(
                                          partner?.image ??
                                              "https://u-smile.be/my_content/uploads/2022/11/LOGO-POUR-APP_Plan-de-travail-1.png",
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    title: Obx(() => Text(
                                          transaction.transactionNature.toString() ==
                                                  "bank_transfer"
                                              ? _translationController.translations["pages"]
                                                  ["exchange"]['bank_transfer']
                                              : (transaction.transactionNature.toString() ==
                                                      "inverse_bank_transaction"
                                                  ? _translationController.translations["pages"]
                                                          ["exchange"][
                                                      'inverse_bank_transaction']
                                                  : (transaction.transactionNature
                                                              .toString() ==
                                                          "usmile_service"
                                                      ? _translationController.translations["pages"]
                                                              ["exchange"]
                                                          ['usmile_service']
                                                      : (transaction.transactionNature
                                                                  .toString() ==
                                                              "inverse_service_transaction"
                                                          ? _translationController
                                                                  .translations["pages"]["exchange"]
                                                              ['inverse_service_transaction']
                                                          : (transaction.transactionNature.toString() == "sponsorship"
                                                              ? _translationController.translations["pages"]["exchange"]['sponsorship']
                                                              : transaction.transactionNature.toString() == "survey"
                                                                  ? _translationController.translations["pages"]["exchange"]['survey']
                                                                  : transaction.transactionNature.toString())))),
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                fontSize: 14.sp,
                                              ),
                                          overflow: TextOverflow
                                              .ellipsis, // Set overflow behavior to ellipsis
                                          maxLines:
                                              1, // Limit the text to a single line
                                        )),
                                    subtitle: Obx(() => Text(
                                        transaction.transactionType
                                                    .toString() ==
                                                'TransactionType.DEBIT'
                                            ? _translationController
                                                    .translations["pages"]
                                                ["exchange"]['debit']
                                            : _translationController
                                                    .translations["pages"]
                                                ["exchange"]['credit'],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 14.sp,
                                            ))),
                                    trailing: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                          '${transaction.transactionType.toString() == 'TransactionType.DEBIT' ? '-' : '+'}${transaction.transactionAmount!.toStringAsFixed(2)} €',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            color: transaction.transactionType
                                                        .toString() ==
                                                    'TransactionType.DEBIT'
                                                ? Colors.redAccent
                                                : AppConst.green,
                                          ),
                                        ),
                                        Text(
                                          DateFormat('dd/MM/yyyy').format(
                                              transaction.createdAt
                                                  as DateTime),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                fontSize: 9.sp,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : Center(
                      child: Text(
                        _translationController.translations["pages"]
                                ["dashboard"]['empty_transaction_list'] ??
                            "Vous n'avez aucun transaction pour l'instant",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 14.sp,
                            ),
                      ),
                    );
            } else if (state is DashbordError) {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return FailureDialog(
                    failureMessage: state.msgError.toString(),
                  );
                },
              );
            }

            return Container();
          },
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_state.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/models/transaction_history_model.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/widgets/filleuls_shimmer_loading.dart';

import '../../internationalization/translation_controller.dart';

class Mytransation extends StatefulWidget {
  const Mytransation({super.key});

  @override
  State<Mytransation> createState() => _MytransationState();
}

TextEditingController search = TextEditingController();

class _MytransationState extends State<Mytransation> {
  TextEditingController search = TextEditingController();
  List<TransactionHistoryModel>? _filteredTransactions;
  DashbordBloc? _dashbordBloc;
  DashRepo dashRepoService = DashRepo();
  final TranslationController translationController =
      Get.put(TranslationController());
  @override
  void initState() {
    super.initState();
    _dashbordBloc = BlocProvider.of<DashbordBloc>(context);
    _dashbordBloc!.add(DoFetchdashEvent());
  }

  @override
  void dispose() {
    super.dispose();
    _dashbordBloc!.close();
  }

  @override
  Widget build(BuildContext context) {
    // final TranslationController _translationController = Get.find();
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(
          translationController.translations["pages"]["dashboard"]
              ['my_transactions'],
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 16.sp,
              ),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          // Padding(
          //   padding: EdgeInsets.only(right: 10.w),
          //   child: GestureDetector(
          //     onTap: () {
          //       // showFilter(context);
          //     },
          //     child: SvgPicture.asset(
          //       Theme.of(context).brightness == Brightness.dark
          //           ? "assets/images/filter_dark.svg"
          //           : "assets/images/filter.svg",
          //     ),
          //   ),
          // ),
        ],
        backgroundColor:
            Theme.of(context).colorScheme.background.withOpacity(1),
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Padding(
            padding: EdgeInsets.only(left: 7.w),
            child: SvgPicture.asset(
              Theme.of(context).brightness == Brightness.dark
                  ? "assets/images/backbtn_dark.svg"
                  : "assets/images/backbtn.svg",
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 30.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.w),
            child: TextField(
              controller: search,
              onChanged: (text) {
                print("Search text: $text");
                onSearchTextChanged(text);
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.transparent,
                hintText: 'Rechercher',
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.all(10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(31.r),
                  borderSide: const BorderSide(
                    color: Color(0xff511DE3),
                    width: 2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(31.r),
                  borderSide: const BorderSide(
                    color: Color(0xff511DE3),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 50.h),
          Expanded(
              child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: BlocBuilder<DashbordBloc, DashbordState>(
                builder: (context, state) {
                  if (state is DashbordInitial || state is DashbordLoading) {
                    return _buildLoadingShimmer();
                  } else if (state is DashbordSuccess) {
                    return _buildTransactionList(
                        _filteredTransactions ?? state.transactions);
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
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10.0),
            child: Column(
              children: [
                const TransactionShimmerLoading(),
                SizedBox(height: 8.h),
                const TransactionShimmerLoading(),
                SizedBox(height: 8.h),
                const TransactionShimmerLoading(),
                SizedBox(height: 8.h),
                const TransactionShimmerLoading(),
                SizedBox(height: 8.h),
                const TransactionShimmerLoading(),
                SizedBox(height: 8.h),
                const TransactionShimmerLoading(),
                SizedBox(height: 8.h),
                const TransactionShimmerLoading(),
                SizedBox(height: 8.h),
                const TransactionShimmerLoading(),
              ],
            ),
          ),
          // ... (repeat the shimmer loading widget)
        ],
      ),
    );
  }

  Widget _buildTransactionList(List<TransactionHistoryModel>? transactions) {
    if (transactions != null) {
      for (TransactionHistoryModel transaction in transactions) {
        print("Transaction ID: ${transaction.id}");
        print("Transaction Nature: ${transaction.transactionNature}");
        // Print other transaction details as needed
      }
    }
    return (transactions != null && transactions.isNotEmpty)
        ? ListView.separated(
            separatorBuilder: (context, index) => SizedBox(
              height: 10.h,
            ),
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: transactions.length,
            itemBuilder: (BuildContext context, int index) {
              final transaction = transactions[index];
              return _buildTransactionListItem(transaction);
            },
          )
        : _buildEmptyState();
  }

  Widget _buildTransactionListItem(TransactionHistoryModel transaction) {
    final TranslationController _translationController = Get.find();

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (BuildContext context) {
                return Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.background,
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
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white.withOpacity(0.5)
                                    : Colors.grey,
                                borderRadius: BorderRadius.circular(30.r)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 20.h, horizontal: 15.w),
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1,
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? const Color(0xFFE3E3E3).withOpacity(0.2)
                                      : const Color(0xff511DE3)
                                          .withOpacity(0.12),
                                ),
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? const Color(0xFF4E4E4E).withOpacity(0.2)
                                    : const Color(0xff511DE3).withOpacity(0.12),
                                borderRadius: BorderRadius.circular(31.r),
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
                                            color:
                                                Theme.of(context).brightness ==
                                                        Brightness.dark
                                                    ? const Color(0xFFE3E3E3)
                                                        .withOpacity(0.2)
                                                    : AppConst.text
                                                        .withOpacity(0.2),
                                          ),
                                        ),
                                        padding: const EdgeInsets.all(4.0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                          child: Image.network(
                                            transaction.ucoinsProductExchange
                                                    ?.product?.partner?.image ??
                                                "https://u-smile.be/my_content/uploads/2022/11/LOGO-POUR-APP_Plan-de-travail-1.png",
                                            fit: BoxFit
                                                .contain, // Resize the image automatically
                                          ),
                                        ),
                                      ),
                                      title: Obx(() => Text(
                                            transaction.transactionNature.toString() ==
                                                    "bank_transfer"
                                                ? _translationController.translations["pages"]
                                                        ["exchange"]
                                                    ['bank_transfer']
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
                                                        : (transaction.transactionNature.toString() ==
                                                                "inverse_service_transaction"
                                                            ? _translationController
                                                                        .translations["pages"]
                                                                    ["exchange"]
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
                          ),
                          SizedBox(height: 10.h),
                          Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _translationController
                                              .translations["pages"]["exchange"]
                                          ['reference'],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontSize: 12.sp,
                                          ),
                                    ),
                                    Text(
                                      "#${transaction.id.toString()}",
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
                                padding: EdgeInsets.symmetric(horizontal: 12.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        _translationController
                                                .translations["pages"]
                                            ["exchange"]['exchange'],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              fontSize: 12.sp,
                                            )),
                                    Text(
                                      transaction.transactionAmount!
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
                                padding: EdgeInsets.symmetric(horizontal: 12.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                        _translationController
                                                .translations["pages"]
                                            ["exchange"]['fees'],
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
                                alignment: Alignment.bottomRight,
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 12.w),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                          _translationController
                                                  .translations["pages"]
                                              ["exchange"]['total'],
                                          style: TextStyle(
                                              color: Colors.green[400],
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
                          if (transaction.ucoinsProductExchange?.status ==
                                  'pending' ||
                              transaction.ucoinsWireExchange?.status ==
                                  'pending')
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 20.h),
                              child: ElevatedButton(
                                onPressed: () async {
                                  bool success =
                                      await dashRepoService.cancelTransaction(
                                          transaction.id.toString());

                                  if (success) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MultiBlocProvider(
                                          providers: [
                                            BlocProvider(
                                              create: (context) =>
                                                  DashbordBloc((DashRepo())),
                                            ),
                                            BlocProvider(
                                              create: (context) =>
                                                  BalenceDashbordBloc(
                                                      (DashRepo())),
                                            ),
                                            BlocProvider(
                                              create: (context) =>
                                                  LeadfieulleBloc((DashRepo())),
                                            ),
                                            BlocProvider(
                                              create: (context) =>
                                                  UserBloc((UserService())),
                                            ),
                                          ],
                                          child: const Dashbord(),
                                        ),
                                      ),
                                    );

                                    print('Success: transaction cancelled');
                                  } else {
                                    // There was an error during transaction cancellation
                                    print(
                                        'Error: Failed to cancel transaction.');
                                  }
                                },
                                style: ButtonStyle(
                                  fixedSize: MaterialStateProperty.all(
                                      Size(300.w, 50.h)),
                                  backgroundColor: MaterialStateProperty.all(
                                    Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.orange
                                        : Colors.green,
                                  ),
                                  shape: MaterialStateProperty.all(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          10), // Replace with your desired border radius
                                    ),
                                  ),
                                ),
                                child: Text(
                                  _translationController.translations["pages"]
                                      ["create_profile"]['cancel'],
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
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFFE3E3E3).withOpacity(0.2)
                      : const Color(0xff511DE3).withOpacity(0.12),
                ),
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF4E4E4E).withOpacity(0.2)
                    : const Color(0xff511DE3).withOpacity(0.12),
                borderRadius: BorderRadius.circular(31.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        height: 50.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            width: 2,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? const Color(0xFFE3E3E3).withOpacity(0.2)
                                    : AppConst.text.withOpacity(0.2),
                          ),
                        ),
                        padding: const EdgeInsets.all(4.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: Image.network(
                            transaction.ucoinsProductExchange?.product?.partner
                                    ?.image ??
                                "https://u-smile.be/my_content/uploads/2022/11/LOGO-POUR-APP_Plan-de-travail-1.png",
                            fit: BoxFit
                                .contain, // Resize the image automatically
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
                                        ["exchange"]['inverse_bank_transaction']
                                    : (transaction.transactionNature.toString() ==
                                            "usmile_service"
                                        ? _translationController.translations["pages"]
                                            ["exchange"]['usmile_service']
                                        : (transaction.transactionNature.toString() ==
                                                "inverse_service_transaction"
                                            ? _translationController.translations["pages"]["exchange"]
                                                ['inverse_service_transaction']
                                            : (transaction.transactionNature.toString() ==
                                                    "sponsorship"
                                                ? _translationController.translations["pages"]
                                                    ["exchange"]['sponsorship']
                                                : transaction.transactionNature.toString() ==
                                                        "survey"
                                                    ? _translationController.translations["pages"]
                                                        ["exchange"]['survey']
                                                    : transaction.transactionNature
                                                        .toString())))),
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                            overflow: TextOverflow
                                .ellipsis, // Set overflow behavior to ellipsis
                            maxLines: 1, // Limit the text to a single line
                          )),
                      subtitle: Obx(() => Text(
                          transaction.transactionType.toString() ==
                                  'TransactionType.DEBIT'
                              ? _translationController.translations["pages"]
                                  ["exchange"]['debit']
                              : _translationController.translations["pages"]
                                  ["exchange"]['credit'],
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontSize: 14.sp,
                                  ))),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            '${transaction.transactionType.toString() == 'TransactionType.DEBIT' ? '-' : '+'}${transaction.transactionAmount!.toStringAsFixed(2)} €',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: transaction.transactionType.toString() ==
                                      'TransactionType.DEBIT'
                                  ? Colors.redAccent
                                  : AppConst.green,
                            ),
                          ),
                          Text(
                            DateFormat('dd/MM/yyyy')
                                .format(transaction.createdAt as DateTime),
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
          ),
        )
      ],
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.all(88.0),
      child: Column(
        children: [
          Lottie.asset('assets/images/emptybox.json'),
        ],
      ),
    );
  }

  void onSearchTextChanged(String text) {
    print("Search text changed: $text");
    setState(() {
      _filteredTransactions = _filterTransactions(text);
    });
  }

  List<TransactionHistoryModel>? _filterTransactions(String query) {
    final TranslationController _translationController = Get.find();

    print("Filtering transactions with query: $query");

    if (_dashbordBloc?.state is DashbordSuccess) {
      final successState = _dashbordBloc!.state as DashbordSuccess;
      print("Full Transaction Data: ${successState.transactions}");

      final filteredTransactions =
          successState.transactions?.where((transaction) {
        final translatedValue = _getTranslatedValue(
            transaction.transactionNature.toString(), _translationController);

        final queryLowerCase = query.toLowerCase();
        final translatedValueLowerCase = translatedValue.toLowerCase();

        return translatedValueLowerCase.contains(queryLowerCase);
      }).toList();

      print("Filtered Transactions: $filteredTransactions");

      return filteredTransactions!.isNotEmpty ? filteredTransactions : null;
    } else {
      return null;
    }
  }

  String _getTranslatedValue(
      String transactionNature, TranslationController _translationController) {
    // Map your transactionNature to the appropriate translated value
    switch (transactionNature) {
      case "bank_transfer":
        return _translationController.translations["pages"]["exchange"]
            ['bank_transfer'];
      case "inverse_bank_transaction":
        return _translationController.translations["pages"]["exchange"]
            ['inverse_bank_transaction'];
      case "usmile_service":
        return _translationController.translations["pages"]["exchange"]
            ['usmile_service'];
      case "inverse_service_transaction":
        return _translationController.translations["pages"]["exchange"]
            ['inverse_service_transaction'];
      case "sponsorship":
        return _translationController.translations["pages"]["exchange"]
            ['sponsorship'];
      default:
        return transactionNature;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_state.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/models/status.dart';
import 'package:usmile/widgets/filleuls_shimmer_loading.dart';
import '../../internationalization/translation_controller.dart';

class MesFilleuls extends StatefulWidget {
  const MesFilleuls({Key? key}) : super(key: key);

  @override
  State<MesFilleuls> createState() => _MesFilleulsState();
}

class _MesFilleulsState extends State<MesFilleuls> {
  int _selectedButton = 0;

  TextEditingController search = TextEditingController();
  int switcherIndex4 = 0;
  LeadfieulleBloc? _leadBloc;
  List<Datastat>? _filteredLeads;
  final TranslationController translationController =
      Get.put(TranslationController());

  @override
  void initState() {
    super.initState();
    _leadBloc = BlocProvider.of<LeadfieulleBloc>(context);
    _leadBloc!.add(DoLeadfieulleEvent());
  }

  @override
  void dispose() {
    super.dispose();
    _leadBloc!.close();
  }

  @override
  Widget build(BuildContext context) {
    print("Building MesFilleuls widget");
    return DefaultTabController(
      length: 3,
      child: new WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          backgroundColor: Theme.of(context).colorScheme.background,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.w),
            child: Column(
              children: [
                SizedBox(height: 15.h),
                TextField(
                  controller: search,
                  onChanged: (text) {
                    print("Search text: $text");
                    onSearchTextChanged(text);
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.transparent,
                    hintText: translationController.translations["pages"]
                        ["referral"]['search'],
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
                SizedBox(height: 30.h),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.background,
                      borderRadius: BorderRadius.circular(35.r),
                      border: Border.all(
                        color: const Color(0xff511DE3),
                        width: 2,
                      ),
                    ),
                    child: BlocBuilder<LeadfieulleBloc, DashbordState>(
                      builder: (context, state) {
                        if (state is LeadfieulleInitial) {
                          return _buildLoadingShimmer();
                        } else if (state is LeadfieulleSuccess) {
                          return _buildLeadList(_filteredLeads ?? state.datum);
                        } else if (state is LeadfieulleError) {
                          _showErrorDialog(state.msgError.toString());
                        }

                        return Container();
                      },
                    ),
                  ),
                ),
                SizedBox(height: 15.h)
              ],
            ),
          ),
        ),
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
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
                FilleulsShimmerLoading(),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeadList(List<Datastat>? leads) {
    print("Building lead list with leads: $leads");
    return (leads != null && leads.isNotEmpty)
        ? ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: leads.length,
            itemBuilder: (BuildContext context, int index) {
              final lead = leads[index];
              return _buildLeadListItem(lead);
            },
          )
        : _buildEmptyState();
  }

  Widget _buildLeadListItem(lead) {
    // final status = lead.account?.validated;
    final leadname = lead.account?.profile?.firstName;
    final leadlast = lead.account?.profile?.lastName;
    final leadimage = lead.account?.profile?.image;
    final leaddate = lead.createdAt;
    final invitationStatus = lead.invitationStatus;
    final leadStatus = lead.leadStatus;
    final isAppUser = lead.isAppUser;

    return Column(
      children: [
        ListTile(
          leading: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xff758ED5),
                width: 2,
              ),
            ),
            child: leadimage != null
                ? Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: CircleAvatar(
                      radius: 25.r,
                      backgroundColor: Colors.transparent,
                      backgroundImage: NetworkImage(leadimage),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Container(
                      width: 50.r,
                      height: 50.r,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xff758ED5),
                      ),
                      child: Center(
                        child: Text(
                          leadname![0].toUpperCase(),
                          style: TextStyle(
                            fontFamily: "Montserrat",
                            color: Colors.white,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
          title: Row(
            children: [
              if (isAppUser == true)
                SvgPicture.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? "assets/images/phone_dark.svg"
                      : "assets/images/phone_light.svg",
                  height: 20.h,
                  width: 2.w,
                ),
              if (isAppUser == true) SizedBox(width: 7.w),
              Text(
                "${leadname![0].toUpperCase()}${leadname.substring(1)} ${leadlast![0].toUpperCase()}${leadlast.substring(1)}",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 12.sp,
                    ),
              ),
            ],
          ),
          subtitle: Text(
            invitationStatus == "pending"
                ? translationController.translations["pages"]["referral"]
                        ['lead_new'] ??
                    "Doit donner son accord"
                : invitationStatus == "rejected"
                    ? translationController.translations["pages"]["referral"]
                            ['lead_refused'] ??
                        "a refusé"
                    : invitationStatus == "accepted" && leadStatus == "new"
                        ? translationController.translations["pages"]
                                ["referral"]['lead_pending'] ??
                            "En cours de traitement"
                        : invitationStatus == "accepted" &&
                                leadStatus == "in_progress"
                            ? translationController.translations["pages"]
                                    ["referral"]['lead_encours'] ??
                                "Contact en cours"
                            : invitationStatus == "accepted" &&
                                    leadStatus == "spam"
                                ? translationController.translations["pages"]
                                        ["referral"]['spam'] ??
                                    "SPAM"
                                : invitationStatus == "accepted" &&
                                        leadStatus == "dna"
                                    ? translationController.translations["pages"]
                                            ["referral"]['lead_dna'] ??
                                        "Ne répond pas"
                                    : invitationStatus == "accepted" &&
                                            leadStatus == "completed"
                                        ? translationController.translations["pages"]["referral"]['lead_completed'] ?? "Validé"
                                        : "Unknown lead status",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 12.sp,
                color: invitationStatus == "pending"
                    ? Colors.orange
                    : invitationStatus == "rejected"
                        ? Colors.red
                        : invitationStatus == "accepted" && leadStatus == "new"
                            ? Colors.purple
                            : invitationStatus == "accepted" &&
                                    leadStatus == "in_progress"
                                ? Colors.blue
                                : invitationStatus == "accepted" &&
                                        leadStatus == "spam"
                                    ? Colors.grey
                                    : invitationStatus == "accepted" &&
                                            leadStatus == "dna"
                                        ? Colors.orange
                                        : invitationStatus == "accepted" &&
                                                leadStatus == "completed"
                                            ? Colors.green
                                            : Colors.blueGrey
                //  leadStatus == "new"
                //     ? Colors.purpleAccent
                //     : leadStatus == "in_progress"
                //         ? Colors.orange
                //         : leadStatus == "spam"
                //             ? Colors.red
                //             : leadStatus == "dna"
                //                 ? Colors.orange
                //                 : leadStatus == "completed"
                //                     ? Colors.green
                //                     : Colors.grey,
                ),
          ),
          trailing: Padding(
            padding: EdgeInsets.only(top: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  translationController.translations["pages"]["exchange"]
                      ['date'],
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 11.sp,
                      ),
                ),
                SizedBox(
                  height: 5.h,
                ),
                Text(
                  DateFormat('dd/MM/yyyy').format(DateTime.parse(leaddate!)),
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 11.sp,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 125.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Lottie.asset('assets/images/emptybox.json'),
          ),
        ],
      ),
    );
  }

  void onSearchTextChanged(String text) {
    print("Search text changed: $text");
    setState(() {
      _filteredLeads = _filterLeads(text);
    });
  }

  List<Datastat>? _filterLeads(String query) {
    print("Filtering leads with query: $query");
    if (_leadBloc?.state is LeadfieulleSuccess) {
      final successState = _leadBloc!.state as LeadfieulleSuccess;
      print("Full Lead Data: ${successState.datum}");

      final filteredLeads = successState.datum
          ?.where((lead) =>
              lead.account?.profile?.firstName
                      ?.toLowerCase()
                      .contains(query.toLowerCase()) ==
                  true ||
              lead.account?.profile?.lastName
                      ?.toLowerCase()
                      .contains(query.toLowerCase()) ==
                  true)
          .toList();

      print("Filtered Leads: $filteredLeads");

      return filteredLeads!.isNotEmpty ? filteredLeads : null;
    } else {
      return null;
    }
  }

  void _showErrorDialog(String errorMessage) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FailureDialog(
          failureMessage: errorMessage,
        );
      },
    );
  }

  Widget _buildAnimatedButton(
    int index,
    String text,
    void Function()? onTap,
  ) {
    Color selectedTextColor = AppConst.text;
    Color unselectedTextColor = Colors.white;
    Color selectedColor = Theme.of(context).brightness == Brightness.dark
        ? Color(0xFFE2DBFF)
        : Color(0xFFCDC1FF);
    Color unselectedColor = Theme.of(context).brightness == Brightness.dark
        ? Color(0xFF727272).withOpacity(0.23)
        : Color(0xFFD9C8F0);

    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      decoration: BoxDecoration(
        color: _selectedButton == index ? selectedColor : unselectedColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () {
          onTap?.call();
          setState(() {
            _selectedButton = index;
          });
        },
        child: Text(
          text,
          style: TextStyle(
            color: _selectedButton == index
                ? selectedTextColor
                : unselectedTextColor,
            fontSize: 12.sp,
          ),
        ),
      ),
    );
  }
}

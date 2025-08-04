import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_page/base_loading_widget.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/scroll_to_top_list.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_date_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_date_cell.dart';

class CommunityTabPage01 extends StatefulWidget {
  const CommunityTabPage01({super.key});

  @override
  State createState() => _CommunityTabPage01State();
}

class _CommunityTabPage01State extends State<CommunityTabPage01> {
  var communityDateList = <CommunityDateModel>[];
  var shouldShowDialog = false;
  var currentDateStr = '';
  var date = '';
  DateTime currentDate = DateTime.now();
  bool isLastPage = false;

  final scrollController = ScrollController();

  @override
  void initState() {
    getCurrentDateAbbreviation();
    super.initState();
    initListData(true);
  }

  Future<IndicatorResult> initListData(bool isRefresh) async {
    if (isRefresh) {
      shouldShowDialog = true;
      setState(() {
        communityDateList = [];
      });
    }
    var result = await Api.getDateDynamicList(
      queryDate: date,
    );

    var result2 = await Api.getDateDynamicList2(
      queryDate: date,
    );

    result ??= [];
    if (result.isEmpty) {
      getNextDay();
    } else {
      if (!isRefresh) {
        if (result.isEmpty) {
          if (!isToday(currentDate)) {
            currentDate = currentDate.add(const Duration(days: 1));
            int year = currentDate.year;
            int month = currentDate.month;
            int day = currentDate.day;
            int hour = currentDate.hour;
            int minute = currentDate.minute;
            int second = currentDate.second;
            date = '$year-$month-$day $hour:$minute:$second';
            setState(() {
              currentDateStr =
                  '$year年${month.toString().padLeft(2, '0')}月${day.toString().padLeft(2, '0')}日';
            });
          }
          isLastPage = true;
        }
      } else {
        result2 ??= [];
        if (result2.isNotEmpty) {
          result.insert(0, result2[0]);
        }
      }

      setState(() {
        communityDateList.addAll(result ?? []);
        shouldShowDialog = false;
      });
    }
    return IndicatorResult.success;
  }

  Future<IndicatorResult> _onRefresh() async {
    isLastPage = false;
    return initListData(true);
  }

  Future<IndicatorResult> _onLoad() async {
    if (!isLastPage) {
      currentDate = currentDate.subtract(const Duration(days: 1));
      int year = currentDate.year;
      int month = currentDate.month;
      int day = currentDate.day;
      int hour = currentDate.hour;
      int minute = currentDate.minute;
      int second = currentDate.second;
      date = '$year-$month-$day $hour:$minute:$second';
      setState(() {
        currentDateStr =
            '$year年${month.toString().padLeft(2, '0')}月${day.toString().padLeft(2, '0')}日';
      });
    }
    return initListData(false);
  }

  Future getCurrentDateAbbreviation() async {
    int year = currentDate.year;
    int month = currentDate.month;
    int day = currentDate.day;
    int hour = currentDate.hour;
    int minute = currentDate.minute;
    int second = currentDate.second;
    date = '$year-$month-$day $hour:$minute:$second';
    currentDateStr =
        '$year年${month.toString().padLeft(2, '0')}月${day.toString().padLeft(2, '0')}日';
  }

  Future getPreviousDay() async {
    currentDate = currentDate.subtract(const Duration(days: 1));
    int year = currentDate.year;
    int month = currentDate.month;
    int day = currentDate.day;
    int hour = currentDate.hour;
    int minute = currentDate.minute;
    int second = currentDate.second;
    date = '$year-$month-$day $hour:$minute:$second';
    setState(() {
      currentDateStr =
          '$year年${month.toString().padLeft(2, '0')}月${day.toString().padLeft(2, '0')}日';
    });
    _onRefresh();
  }

  Future getNextDay() async {
    if (!isToday(currentDate)) {
      currentDate = currentDate.add(const Duration(days: 1));
      int year = currentDate.year;
      int month = currentDate.month;
      int day = currentDate.day;
      int hour = currentDate.hour;
      int minute = currentDate.minute;
      int second = currentDate.second;
      date = '$year-$month-$day $hour:$minute:$second';
      setState(() {
        currentDateStr =
            '$year年${month.toString().padLeft(2, '0')}月${day.toString().padLeft(2, '0')}日';
      });
      _onRefresh();
    }
  }

  bool isToday(DateTime date) {
    DateTime now = DateTime.now();
    return now.year == date.year &&
        now.month == date.month &&
        now.day == date.day;
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: _onRefresh,
        onLoad: _onLoad,
        header: const MaterialHeader(),
        child: ScrollToTopList(
          scrollController: scrollController,
          child: CustomScrollView(
            controller: scrollController,
            slivers: <Widget>[
              SliverAppBar(
                backgroundColor: COLOR.themColor,
                shadowColor: COLOR.themColor,
                elevation: 0,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Image.asset(
                      AppImagePath.community_arrow_left,
                      width: 10.w,
                      height: 18.w,
                    ).paddingOnly(right: 20.w).onOpaqueTap(() {
                      if (!isLastPage) {
                        getPreviousDay();
                      }
                    }),
                    Text(
                      currentDateStr,
                      style: TextStyle(
                        color: COLOR.color_E7E7E7,
                        fontSize: 14.w,
                      ),
                    ),
                    Image.asset(
                      AppImagePath.community_arrow_right,
                      width: 10.w,
                      height: 18.w,
                    ).paddingOnly(left: 20.w).onOpaqueTap(() {
                      getNextDay();
                    }),
                  ],
                ),
                floating: true,
              ),
              Divider(
                color: COLOR.color_2D2D2D,
                thickness: 3.w,
                height: 3.w,
              ).marginOnly(bottom: 20.w).sliver,
              shouldShowDialog != true
                  ? SliverList(
                      delegate: SliverChildBuilderDelegate(
                          childCount: communityDateList.isNotEmpty
                              ? communityDateList.length
                              : 1, (context, index) {
                        if (communityDateList.isNotEmpty) {
                          return CommunityDateCell(
                            data: communityDateList[index],
                          );
                        } else {
                          return const NoData().marginOnly(top: 200.w);
                        }
                      }),
                    )
                  : const BaseLoadingWidget().marginOnly(top: 200.w).sliver,
            ],
          ),
        ),
      ),
    );
  }
}

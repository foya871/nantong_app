import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/scroll_to_top_list.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../../components/image_view.dart';
import '../../../../components/text_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/extension.dart';
import '../../../../zservices/user_service.dart';
import '../base/shi_pin_dark_web_cover_view.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_new_video_controller.dart';

class ShiPinTabNewVideoWidget extends ShiPinTabBaseWidget {
  const ShiPinTabNewVideoWidget({
    super.key,
    required super.controllerTag,
    this.isDarkWeb = false,
    this.isMovie = false,
  });

  final bool isDarkWeb;
  final bool isMovie;

  Widget _buildSliverVideos(ShiPinTabNewVideoController _) {
    return Obx(() {
      final models = _.getCurrentData<VideoBaseModel>();
      return SliverList.separated(
        itemBuilder: (context, index) {
          final model = models[index];
          return Column(
            children: [
              ImageView(
                src: model.hCover,
                height: 209.w,
                width: double.infinity,
                fit: BoxFit.fill,
                borderRadius: BorderRadius.circular(4.w),
              ),
              10.w.verticalSpaceFromWidth,
              Row(
                children: [
                  Expanded(
                    child: TextView(
                      text: model.title ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  24.w.horizontalSpace,
                  AppBgView(
                    backgroundColor: COLOR.color_393939.withValues(alpha: 0.8),
                    width: 54.w,
                    height: 18.w,
                    borderRadius: BorderRadius.circular(2.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AppImagePath.shi_pin_green_share,
                          width: 13.w,
                          height: 10.w,
                        ),
                        3.horizontalSpace,
                        Text('无限看', style: TextStyle(fontSize: 10.w)),
                      ],
                    ),
                    onTap: () {
                      Get.toShare();
                    },
                  ),
                ],
              ),
            ],
          ).onTap(() => Get.toPlayVideo(videoId: model.videoId ?? 0));
        },
        separatorBuilder: (context, index) {
          return 10.w.verticalSpaceFromWidth;
        },
        itemCount: models.length,
      );
    });
  }

  Widget _buildBody(ShiPinTabNewVideoController _) {
    return BaseRefreshShareTabWidget(
      _,
      child: ScrollToTopList(
        scrollController: _.scrollC,
        child: CustomScrollView(
          controller: _.scrollC,
          slivers: [
            const AdBanner.index().baseMarginHorizontal.sliver,
            14.verticalSpaceFromWidth.sliver,
            _buildSliverVideos(_).sliverPaddingHorizontal(14.w),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabNewVideoController>(tag: controllerTag);
    final canWatch = Get.find<UserService>().isVIP;
    if (isDarkWeb && !canWatch) {
      return const ShiPinDarkWebCoverView();
    }
    return _buildBody(_);
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:nantong_app/components/game_cell/game_cell.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/utils.dart';

import '../../../../model/adult_game_model/adult_game_model.dart';
import '../../../../model/adult_game_model/game_list_info_model.dart';
import 'game_type_list_controller.dart';

class GameTypeListPage extends StatelessWidget {
  const GameTypeListPage({super.key, required this.gameCollectionId});
  final int gameCollectionId;

  @override
  Widget build(BuildContext context) {
    final GameTypeListController controller = Get.put(
        GameTypeListController(gameCollectionId: gameCollectionId),
        tag: 'cid$gameCollectionId');
    return Container(
      child: RefreshIndicator(
        onRefresh: () async {
          controller.pagingController.refresh();
        },
        child: Column(
          children: [
            Obx(() {
              if (controller.bigGame.value.gameId != null) {
                return GameCell.big(
                  game: controller.bigGame.value,
                  isHot: true,
                ).marginOnly(top: 10.w);
              }
              return const SizedBox.shrink();
            }),
            Expanded(
              child: PagedMasonryGridView.count(
                  padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 14.w),
                  mainAxisSpacing: 10.w,
                  crossAxisSpacing: 8.w,
                  pagingController: controller.pagingController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  showNoMoreItemsIndicatorAsGridChild: false,
                  builderDelegate: PagedChildBuilderDelegate<GameListInfoModel>(
                      noMoreItemsIndicatorBuilder: (_) {
                    return const NoMore();
                  }, noItemsFoundIndicatorBuilder: (_) {
                    return const NoData();
                  }, itemBuilder: (context, value, index) {
                    return SizedBox(
                      width: 372.w,
                      height: 240.w,
                      child: GestureDetector(
                        onTap: () {
                          Get.toGameDetail(value.gameId ?? 0);
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                                child: ImageView(
                              src: value.coverPicture ?? '',
                              borderRadius: BorderRadius.circular(8.w),
                            )),
                            9.verticalSpace,
                            TextView(
                              text: value.gameName ?? '',
                              fontSize: 14.w,
                              color: COLOR.white,
                              fontWeight: FontWeight.w500,
                              overflow: TextOverflow.ellipsis,
                            ),
                            4.verticalSpace,
                            Row(
                              children: [
                                TextView(
                                  text:
                                      "${GameHostType.fromTitle(value.hostType).title} ",
                                  fontSize: 12.w,
                                  color: COLOR.color_B940FF,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                6.horizontalSpace,
                                TextView(
                                  text: "${Utils.numFmt(value.buyNum ?? 0)}收藏",
                                  fontSize: 12.w,
                                  color: COLOR.color_999999,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                  crossAxisCount: 1),
            )
          ],
        ),
      ),
    );
  }
}

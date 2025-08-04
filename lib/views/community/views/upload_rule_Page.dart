import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class UploadRulePage extends StatelessWidget {
  const UploadRulePage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      title: Text(
        '上传须知',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '1，【影片应当清晰无水印、无广告、无音频广告】有音频广告、水印、网址等联系方式的一律拒绝；（可有工作室＋产品水印）',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ),
        Text(
          '2．视频内容画面应达到清晰或高清方可收费，清晰度低与模糊的选择收费一律改为免费或下架该视频；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '3．上传影片应当标题与内容相符合，不符合管理员可视情况修改、拒绝如收费可改为免费；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '4．上传影片应当一视频一标题，大量重复影片标题将会被拒绝。连载标题可统一，要区分片段标号；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '5．上传视频质量、内容、时长应尽量考虑到性价比。视频内容不低于一分钟，视频画面清晰，内容精彩。大于5元的影片需是精品影片否则一律免费；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '6．付费视频上传与免费视频上传比例控制在6(免费)：4（收费）使用大量免费视频引流，少数精品收费的方式；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '7．虚高定价视频如画面模糊、时长过低视频收费的用户一律拒绝或改为免费，超过5次以上取消创作者身份；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '8．视频上传分类错误直接拒绝或下架该视频理由不符合平台要求；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '9．多次胡乱设置标题、标签、价格的视频，下架所有视频直接封号；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '10．恶意上传，多次上传同一部视频，直接封号；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '11．用户账号（包括昵称、头像、简介、公告、评论等）严禁带有广告等其他联系方式，发现直接封号处理；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '12. 上传影片需与专题内容符合，不符合管理员有权下架影片，超过5次以上取消创作者身份；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w),
        Text(
          '13. 发布系列内容，超过3部（上、中、下或1、2、3），视频下架处理，严重霸屏者（取消认证资格）封号处理；',
          style: TextStyle(
            color: COLOR.color_D2D2D2,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 20.w, bottom: 100.w),
      ],
    ).marginOnly(left: 14.w, right: 14.w);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: CustomScrollView(
        slivers: <Widget>[
          _buildContent().sliver,
        ],
      ),
    );
  }
}

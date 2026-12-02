import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mprog/constants.dart';
import 'package:dizon_mprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.isNew = false,
  });

  final String name;
  final String post;
  final String description;
  final bool isNew;

  IconData get _typeIcon {
    if (description.contains('liked')) return Icons.favorite;
    if (description.contains('commented')) return Icons.chat_bubble;
    if (description.contains('shared')) return Icons.share;
    return Icons.local_offer;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isNew ? fbCardColor : Colors.transparent,
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setSp(15),
        vertical: ScreenUtil().setSp(12),
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: fbSecondary,
                child: Text(
                  name[0],
                  style: const TextStyle(
                    color: fbLightPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: fbPrimary,
                    shape: BoxShape.circle,
                    border: Border.all(color: fbDarkPrimary, width: 2),
                  ),
                  child: Icon(_typeIcon, size: 11, color: fbTextColorWhite),
                ),
              ),
            ],
          ),
          SizedBox(width: ScreenUtil().setSp(14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(17),
                  color: fbTextColorWhite,
                  fontWeight: FontWeight.w700,
                ),
                const SizedBox(height: 2),
                CustomText(
                  text: 'Post: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: fbTextMuted,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: fbLightPrimary,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          if (isNew) ...[
            Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: fbLightPrimary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
          ],
          const Icon(Icons.more_horiz, color: fbTextMuted),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:dizon_mprog/constants.dart';

class NewsfeedCard extends StatefulWidget {
  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imageUrl,
    this.imageAssets = const [],
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final List<String> imageAssets;

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  bool _liked = false;

  String _formatLikes(int n) {
    if (n >= 1000) {
      final k = (n / 1000).toStringAsFixed(1);
      return '${k.replaceAll('.0', '')}K';
    }
    return '$n';
  }

  Widget _avatar() {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: [fbLightPrimary, fbPrimary]),
      ),
      child: CircleAvatar(
        radius: 20,
        backgroundColor: fbSecondary,
        child: Text(
          widget.userName[0],
          style: const TextStyle(
            color: fbLightPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 17,
          ),
        ),
      ),
    );
  }

  Widget _action(IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 19, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _postImage(ImageProvider<Object> image) {
    return Image(
      image: image,
      height: 210,
      width: double.infinity,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          height: 210,
          alignment: Alignment.center,
          color: fbSurface,
          child: const CircularProgressIndicator(color: fbLightPrimary),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 210,
          alignment: Alignment.center,
          color: fbSurface,
          child: const Icon(
            Icons.broken_image_outlined,
            size: 42,
            color: fbTextMuted,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final likes = widget.numOfLikes + (_liked ? 1 : 0);
    final images = <ImageProvider<Object>>[
      if (widget.imageUrl != null) NetworkImage(widget.imageUrl!),
      ...widget.imageAssets.map((path) => AssetImage(path)),
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: fbCardColor,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: fbBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
              child: Row(
                children: [
                  _avatar(),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.userName,
                          style: const TextStyle(
                            color: fbTextColorWhite,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              widget.date,
                              style: const TextStyle(
                                color: fbTextMuted,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.public,
                              size: 12,
                              color: fbTextMuted,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz, color: fbTextMuted),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
              child: Text(
                widget.postContent,
                style: const TextStyle(
                  color: fbTextColorWhite,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ),
            if (images.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    height: 210,
                    child: images.length == 1
                        ? _postImage(images.first)
                        : Row(
                            children: List.generate(
                              images.length,
                              (index) => Expanded(
                                flex: images.length == 2 && index == 0 ? 3 : 2,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: index < images.length - 1 ? 2 : 0,
                                  ),
                                  child: _postImage(images[index]),
                                ),
                              ),
                            ),
                          ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: fbPrimary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.thumb_up,
                      size: 10,
                      color: fbTextColorWhite,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _formatLikes(likes),
                    style: const TextStyle(color: fbTextMuted, fontSize: 13),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Divider(height: 1, color: fbBorder),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                children: [
                  _action(
                    _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    'Like',
                    _liked ? fbLightPrimary : fbTextMuted,
                    () {
                      setState(() {
                        _liked = !_liked;
                      });
                    },
                  ),
                  _action(
                    Icons.mode_comment_outlined,
                    'Comment',
                    fbTextMuted,
                    () {},
                  ),
                  _action(Icons.share_outlined, 'Share', fbTextMuted, () {}),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 15,
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: fbSurface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Write a comment...',
                        style: TextStyle(color: fbTextMuted, fontSize: 12.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(14, 10, 14, 14),
              child: Text(
                'View all comments',
                style: TextStyle(
                  color: fbLightPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

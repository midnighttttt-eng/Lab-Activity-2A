import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mprog/constants.dart';
import 'package:dizon_mprog/widgets/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = [
    {'name': 'Steve Rogers', 'post': 'Assemble', 'description': 'liked your post'},
    {'name': 'Tony Stark', 'post': 'Iron Man', 'description': 'commented on your post'},
    {'name': 'Natasha Romanoff', 'post': 'Briefing', 'description': 'shared your post'},
    {'name': 'Bruce Banner', 'post': 'Data models', 'description': 'liked your post'},
    {'name': 'Wanda Maximoff', 'post': 'Golden hour', 'description': 'commented on your post'},
    {'name': 'Thor Odinson', 'post': 'Feast', 'description': 'liked your post'},
    {'name': 'Clint Barton', 'post': 'Farm weekend', 'description': 'shared your post'},
    {'name': 'Sam Wilson', 'post': 'Flight practice', 'description': 'liked your post'},
    {'name': 'Peter Parker', 'post': 'Finals week', 'description': 'commented on your post'},
    {'name': 'Carol Danvers', 'post': 'Showcase', 'description': 'liked your post'},
    {'name': 'Nick Fury', 'post': 'Meeting', 'description': 'tagged you in a post'},
    {'name': 'Pepper Potts', 'post': 'Company event', 'description': 'liked your post'},
    {'name': 'James Rhodes', 'post': 'Training', 'description': 'commented on your post'},
    {'name': 'Scott Lang', 'post': 'Small things', 'description': 'liked your post'},
    {'name': 'Hope van Dyne', 'post': 'Lab visit', 'description': 'shared your post'},
    {'name': 'Stephen Strange', 'post': 'Portals', 'description': 'liked your post'},
    {'name': "T'Challa", 'post': 'Wakanda', 'description': 'commented on your post'},
    {'name': 'Shuri', 'post': 'New gadget', 'description': 'liked your post'},
    {'name': 'Vision', 'post': 'Sunrise', 'description': 'shared your post'},
    {'name': 'Sharon Carter', 'post': 'Road trip', 'description': 'tagged you in a post'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: fbDarkPrimary,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 6, bottom: 12),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return Column(
            children: [
              NotificationWidget(
                name: item['name']!,
                post: item['post']!,
                description: item['description']!,
                isNew: index < 5,
              ),
              const Divider(height: 1, indent: 82, color: fbBorder),
            ],
          );
        },
      ),
    );
  }
}
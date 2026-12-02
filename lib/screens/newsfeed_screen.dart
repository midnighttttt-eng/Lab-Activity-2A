import 'package:flutter/material.dart';
import 'package:dizon_mprog/constants.dart';
import 'package:dizon_mprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Steve Rogers',
      'postContent': 'I can do this all day! #AvengersAssemble',
      'date': '2 hours ago',
      'numOfLikes': 10,
      'imageUrl': null,
    },
    {
      'userName': 'Tony Stark',
      'postContent': 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
      'date': 'December 1, 2023',
      'numOfLikes': 3000,
      'imageUrl': null,
      'imageAssets': ['assets/images/post1.jpg', 'assets/images/post2.jpg'],
    },
    {
      'userName': 'Natasha Romanoff',
      'postContent': "Quiet evening review before tomorrow's briefing.",
      'date': 'November 28, 2026',
      'numOfLikes': 420,
      'imageUrl': null,
    },
    {
      'userName': 'Bruce Banner',
      'postContent': 'Testing new data visualization models for the team.',
      'date': 'November 27, 2026',
      'numOfLikes': 185,
      'imageUrl':
          'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1200&q=85',
    },
    {
      'userName': 'Wanda Maximoff',
      'postContent': 'Golden hour light hits different when the sky clears.',
      'date': 'November 26, 2026',
      'numOfLikes': 312,
      'imageUrl': null,
    },
    {
      'userName': 'Thor Odinson',
      'postContent': 'Back from Asgard. Anyone up for a feast?',
      'date': 'November 25, 2026',
      'numOfLikes': 980,
      'imageUrl':
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1200&q=85',
    },
    {
      'userName': 'Clint Barton',
      'postContent': 'Spent the weekend at the farm with the kids.',
      'date': 'November 24, 2026',
      'numOfLikes': 150,
      'imageUrl':
          'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=1200&q=85',
    },
    {
      'userName': 'Sam Wilson',
      'postContent': 'Morning flight practice done. Feeling good.',
      'date': 'November 22, 2026',
      'numOfLikes': 275,
      'imageUrl': null,
    },
    {
      'userName': 'Peter Parker',
      'postContent': 'Finals week is coming, please send help.',
      'date': 'November 20, 2026',
      'numOfLikes': 640,
      'imageUrl': null,
    },
    {
      'userName': 'Carol Danvers',
      'postContent': "Excited for this week's community showcase!",
      'date': 'November 18, 2026',
      'numOfLikes': 509,
      'imageUrl':
          'https://images.unsplash.com/photo-1511795409834-ef04bbd61622?auto=format&fit=crop&w=1200&q=85',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      itemCount: _posts.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const _Composer();
        }
        final post = _posts[index - 1];
        return NewsfeedCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          date: post['date'] as String,
          numOfLikes: post['numOfLikes'] as int,
          imageUrl: post['imageUrl'] as String?,
          imageAssets: (post['imageAssets'] as List<String>?) ?? const [],
        );
      },
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fbCardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: fbBorder),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage('assets/images/profile.jpg'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              decoration: BoxDecoration(
                color: fbSurface,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                "What's on your mind?",
                style: TextStyle(color: fbTextMuted, fontSize: 14),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.photo_library_outlined, color: fbLightPrimary),
        ],
      ),
    );
  }
}
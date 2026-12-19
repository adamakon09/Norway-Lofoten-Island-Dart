
import 'package:flutter/material.dart';

void main() => runApp(const NorwayLayoutApp());

class NorwayLayoutApp extends StatelessWidget {
  const NorwayLayoutApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Norway Flutter Layout Demo',
        theme: ThemeData(
          colorSchemeSeed: Colors.deepPurple,
          useMaterial3: true,
        ),
        home: const HomePage(),
      );
}

// Star and rating update together: 40 -> 41 -> 40.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLiked = false;
  int rating = 40;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      rating += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Flutter layout demo'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DestinationImage(
                imageUrl:
                    'https://images.unsplash.com/photo-1681027100965-60f2a88b1fce?auto=format&fit=crop&w=1200&q=85',
                label: 'Aerial fishing village in Lofoten, Norway',
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 16, 12),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Lofoten Islands Campground',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Lofoten, Norway',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: isLiked
                          ? 'Unlike destination'
                          : 'Like destination',
                      onPressed: toggleLike,
                      icon: Icon(
                        isLiked ? Icons.star : Icons.star_border,
                        color: isLiked ? Colors.red : Colors.grey,
                        size: 32,
                      ),
                    ),
                    Text(
                      '$rating',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  DestinationAction(
                    icon: Icons.call,
                    label: 'CALL',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CallPage(),
                      ),
                    ),
                  ),
                  DestinationAction(
                    icon: Icons.near_me,
                    label: 'ROUTE',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RoutePage(),
                      ),
                    ),
                  ),
                  DestinationAction(
                    icon: Icons.share,
                    label: 'SHARE',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SharePage(),
                      ),
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'The Lofoten Islands are located above the Arctic Circle '
                  'in northern Norway. They are known for dramatic mountains, '
                  'beautiful beaches, fishing villages and scenic camping '
                  'areas. Visitors can enjoy hiking, kayaking, photography '
                  'and the northern lights during the right season.',
                  style: TextStyle(fontSize: 14, height: 1.55),
                ),
              ),
            ],
          ),
        ),
      );
}

class DestinationImage extends StatelessWidget {
  final String imageUrl;
  final String label;

  const DestinationImage({
    super.key,
    required this.imageUrl,
    required this.label,
  });

  @override
  Widget build(BuildContext context) => Image.network(
        imageUrl,
        semanticLabel: label,
        width: double.infinity,
        height: 245,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          height: 245,
          color: Colors.blueGrey.shade100,
          child: const Center(
            child: Icon(Icons.image_not_supported, size: 48),
          ),
        ),
      );
}

class DestinationAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const DestinationAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Contact {
  final String name;
  final String country;
  final String phone;

  const Contact({
    required this.name,
    required this.country,
    required this.phone,
  });
}

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  static const contacts = <Contact>[
    Contact(
      name: 'Manager Support',
      country: 'Norway',
      phone: '+47 900 00 000 (sample)',
    ),
    Contact(
      name: 'Lofoten Tourist Information',
      country: 'Norway',
      phone: 'Contact number not provided',
    ),
    Contact(
      name: 'Visitor Support',
      country: 'Norway',
      phone: 'Contact number not provided',
    ),
    Contact(
      name: 'Emergency Services',
      country: 'Norway',
      phone: '112',
    ),
    Contact(
      name: 'Medical Emergency',
      country: 'Norway',
      phone: '113',
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Norway Contacts')),
        body: ListView(
          children: [
            const DestinationImage(
              imageUrl:
                  'https://images.unsplash.com/photo-1683797468338-5b6a0cf758f3?auto=format&fit=crop&w=1200&q=85',
              label: 'Fishing boat and village in Lofoten, Norway',
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                'Contact directory',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ...contacts.map(
              (contact) => Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text(contact.name),
                  subtitle: Text(
                    '${contact.country} • ${contact.phone}',
                  ),
                  trailing: const Icon(
                    Icons.phone,
                    color: Colors.green,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Route to Lofoten, Norway'),
        ),
        body: ListView(
          children: const [
            DestinationImage(
              imageUrl:
                  'https://images.unsplash.com/photo-1523480790568-0cc8ff425633?auto=format&fit=crop&w=1200&q=85',
              label: 'Mountain scenery in Lofoten, Norway',
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'How to get there',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'The Lofoten Islands are in Nordland County, northern '
                'Norway. Travellers can reach the area by air, ferry or '
                'road. Local travel options depend on the island and '
                'season. Check current transport schedules and weather '
                'before travelling.',
                style: TextStyle(fontSize: 15, height: 1.55),
              ),
            ),
            SizedBox(height: 18),
            ListTile(
              leading: Icon(
                Icons.location_on,
                color: Colors.red,
              ),
              title: Text('Destination'),
              subtitle: Text(
                'Lofoten Islands, Nordland, Norway',
              ),
            ),
          ],
        ),
      );
}

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Share Norway Destination'),
        ),
        body: ListView(
          children: const [
            DestinationImage(
              imageUrl:
                  'https://images.unsplash.com/photo-1516470801445-a2e8add1bd40?auto=format&fit=crop&w=1200&q=85',
              label: 'Snowy mountains and fjord in Lofoten, Norway',
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Discover the Lofoten Islands',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Explore the mountains, beaches and fishing villages of '
                'the Lofoten Islands in Norway. It is a wonderful '
                'destination for hiking, camping and enjoying nature. '
                'Share this destination idea with friends and family.',
                style: TextStyle(fontSize: 15, height: 1.55),
              ),
            ),
            SizedBox(height: 20),
            Icon(
              Icons.share,
              size: 55,
              color: Colors.deepPurple,
            ),
            SizedBox(height: 24),
          ],
        ),
      );
}

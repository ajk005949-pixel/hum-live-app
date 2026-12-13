import 'package:flutter/material.dart';

void main() => runApp(const HumLiveApp());

const brand = Color(0xFF7B35D5);
const dark = Color(0xFF171321);

class HumLiveApp extends StatelessWidget {
  const HumLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HUM LIVE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brand, brightness: Brightness.dark),
        scaffoldBackgroundColor: dark,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(backgroundColor: dark, foregroundColor: Colors.white),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;
  final pages = const [DiscoverPage(), LivePage(), WalletPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HUM LIVE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4)),
        actions: [IconButton(onPressed: () => _message(context, 'Notifications will be connected in the next setup.'), icon: const Icon(Icons.notifications_none))],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Discover'),
          NavigationDestination(icon: Icon(Icons.live_tv_outlined), selectedIcon: Icon(Icons.live_tv), label: 'Live'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), selectedIcon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('Discover live rooms', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Explore hosts and guests from around the world.'),
      const SizedBox(height: 18),
      const Row(children: [Chip(label: Text('Global')), Chip(label: Text('Following')), Chip(label: Text('New'))]),
      const SizedBox(height: 12),
      _roomCard(context, 'Welcome Lounge', 'Host: HUM LIVE', 'Live room preview'),
      _roomCard(context, 'Music & Friends', 'Host: Guest Creator', 'Live room preview'),
      _roomCard(context, 'Talk Around the World', 'Host: Community', 'Live room preview'),
      const SizedBox(height: 12),
      const Text('Demo screen: live video feeds will be enabled after connecting a streaming provider.', style: TextStyle(color: Colors.white60)),
    ],
  );
}

Widget _roomCard(BuildContext context, String title, String host, String subtitle) => Card(
  color: const Color(0xFF292238),
  margin: const EdgeInsets.only(bottom: 12),
  child: ListTile(
    leading: const CircleAvatar(backgroundColor: brand, child: Icon(Icons.play_arrow, color: Colors.white)),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    subtitle: Text('$host • $subtitle'),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GuestRoomPage())),
  ),
);

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  int capacity = 4;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('Start hosting', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('Choose the maximum number of people in your room, including the host.'),
      const SizedBox(height: 18),
      SegmentedButton<int>(
        segments: const [
          ButtonSegment(value: 4, label: Text('4 people'), icon: Icon(Icons.groups_2)),
          ButtonSegment(value: 6, label: Text('6 people'), icon: Icon(Icons.groups)),
        ],
        selected: {capacity},
        onSelectionChanged: (s) => setState(() => capacity = s.first),
      ),
      const SizedBox(height: 12),
      Card(
        color: const Color(0xFF292238),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Room capacity: $capacity total', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('1 host + ${capacity - 1} guest seats. Maximum allowed: 6 people.'),
            const SizedBox(height: 14),
            Wrap(spacing: 8, children: List.generate(capacity, (i) => CircleAvatar(
              backgroundColor: i == 0 ? brand : Colors.white12,
              child: Icon(i == 0 ? Icons.star : Icons.person, color: Colors.white),
            ))),
          ]),
        ),
      ),
      const SizedBox(height: 16),
      FilledButton.icon(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GuestRoomPage(capacity: capacity))),
        icon: const Icon(Icons.video_call),
        label: const Text('Preview my live room'),
      ),
      const SizedBox(height: 10),
      const Text('PK Battles are not included. Multi-guest hosting is limited to 4 or 6 people total.', style: TextStyle(color: Colors.white70)),
    ],
  );
}

class GuestRoomPage extends StatelessWidget {
  final int capacity;
  const GuestRoomPage({super.key, this.capacity = 4});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Multi-Guest Room')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        const Text('LIVE ROOM PREVIEW', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        const SizedBox(height: 16),
        Expanded(child: GridView.count(
          crossAxisCount: 2,
          children: List.generate(capacity, (i) => Card(
            color: const Color(0xFF302641),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              CircleAvatar(radius: 28, backgroundColor: i == 0 ? brand : Colors.white12, child: Icon(i == 0 ? Icons.star : Icons.person, size: 30)),
              const SizedBox(height: 8),
              Text(i == 0 ? 'Host' : 'Guest seat ${i}'),
              Text(i == 0 ? 'You' : 'Invite guest', style: const TextStyle(color: Colors.white60, fontSize: 12)),
            ]),
          )),
        )),
        const Text('Video, microphone, invitations and real-time chat require a streaming service connection.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 12),
        FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Close preview')),
      ]),
    ),
  );
}

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Wallet', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    Card(color: const Color(0xFF302641), child: const Padding(
      padding: EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Demo coin balance', style: TextStyle(color: Colors.white70)),
        SizedBox(height: 6),
        Text('0 coins', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
      ]),
    )),
    _actionTile(context, Icons.add_circle_outline, 'Buy coins', 'Payment provider setup required'),
    _actionTile(context, Icons.card_giftcard, 'Send gifts', 'Gifting catalogue setup required'),
    _actionTile(context, Icons.workspace_premium, 'VIP Premium', 'Membership products setup required'),
    _actionTile(context, Icons.payments_outlined, 'Withdraw earnings', 'Payout approval and provider integration required'),
    const Padding(padding: EdgeInsets.only(top: 12), child: Text('This starter app does not process real payments or hold real balances.', style: TextStyle(color: Colors.white60))),
  ]);
}

Widget _actionTile(BuildContext context, IconData icon, String title, String detail) => Card(
  color: const Color(0xFF292238),
  child: ListTile(leading: Icon(icon, color: Colors.amber), title: Text(title), subtitle: Text(detail),
    onTap: () => _message(context, '$title will be enabled after secure backend and payment integration.')),
);

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const CircleAvatar(radius: 42, backgroundColor: brand, child: Icon(Icons.person, size: 46)),
    const SizedBox(height: 12),
    const Center(child: Text('Your HUM LIVE profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
    const SizedBox(height: 20),
    _actionTile(context, Icons.language, 'Country and language', 'Global country list integration'),
    _actionTile(context, Icons.people_outline, 'Followers and following', 'Account system setup required'),
    _actionTile(context, Icons.settings_outlined, 'Settings and safety', 'Privacy, blocking and reporting'),
  ]);
}

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

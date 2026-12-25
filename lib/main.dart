import 'package:flutter/material.dart';

const gold = Color(0xFFC69A32);
const darkGold = Color(0xFF8C6818);
const cream = Color(0xFFFFFBF2);

void main() => runApp(const NaijaPeopleApp());

class NaijaPeopleApp extends StatelessWidget {
  const NaijaPeopleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '9JA PEOPLE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: gold, primary: gold, surface: Colors.white),
        scaffoldBackgroundColor: cream,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: darkGold, elevation: 0),
        inputDecorationTheme: InputDecorationTheme(
          filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: Padding(
      padding: const EdgeInsets.all(26),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 104, height: 104, decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(28)),
          child: const Center(child: Text('9JA', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)))),
        const SizedBox(height: 20),
        const Text('9JA PEOPLE', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: darkGold, letterSpacing: 1)),
        const Text('Connecting Nigerians Worldwide', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 36),
        SizedBox(width: double.infinity, child: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: gold, padding: const EdgeInsets.all(16)),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
          child: const Text('Create free account'))),
        TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen(isLogin: true))),
          child: const Text('I already have an account')),
        const SizedBox(height: 12),
        const Text('Prototype preview • Demo data only', style: TextStyle(fontSize: 12, color: Colors.black45)),
      ]),
    ))),
  );
}

class RegisterScreen extends StatefulWidget {
  final bool isLogin;
  const RegisterScreen({super.key, this.isLogin = false});
  @override State<RegisterScreen> createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {
  final name = TextEditingController(), email = TextEditingController(), password = TextEditingController();
  @override void dispose() { name.dispose(); email.dispose(); password.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.isLogin ? 'Welcome back' : 'Create your account')),
    body: ListView(padding: const EdgeInsets.all(22), children: [
      if (!widget.isLogin) ...[
        const Text('Your name'), const SizedBox(height: 8),
        TextField(controller: name, decoration: const InputDecoration(hintText: 'Full name')),
        const SizedBox(height: 16),
      ],
      const Text('Email address'), const SizedBox(height: 8),
      TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'you@example.com')),
      const SizedBox(height: 16), const Text('Password'), const SizedBox(height: 8),
      TextField(controller: password, obscureText: true, decoration: const InputDecoration(hintText: 'At least 8 characters')),
      const SizedBox(height: 18),
      const Text('You choose whether your profile and each social link are visible in the public directory.',
        style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 24),
      FilledButton(style: FilledButton.styleFrom(backgroundColor: gold, padding: const EdgeInsets.all(16)),
        onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainShell()), (_) => false),
        child: Text(widget.isLogin ? 'Sign in (demo)' : 'Register (demo)')),
      const SizedBox(height: 10),
      const Text('Demo only: authentication is not connected yet.', textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12, color: Colors.black45)),
    ]),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomePage(), DiscoverPage(), MessagesPage(), ProfilePage()];
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('9JA PEOPLE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
      actions: [IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumPage())),
        icon: const Icon(Icons.workspace_premium_outlined))]),
    body: pages[index],
    bottomNavigationBar: NavigationBar(selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.search), label: 'Discover'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Messages'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
      ]),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [gold, darkGold]),
      borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('WELCOME TO 9JA PEOPLE', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
      SizedBox(height: 8), Text('Meet Nigerians,\\nwherever they are.', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
      SizedBox(height: 8), Text('Discover people, creators and businesses around the world.', style: TextStyle(color: Colors.white)),
    ])),
    const SizedBox(height: 22), const SectionTitle('Explore the community'),
    Wrap(spacing: 9, runSpacing: 9, children: const [
      Chip(label: Text('🇳🇬 Nigeria')), Chip(label: Text('🌍 Worldwide')), Chip(label: Text('🎵 Creators')),
      Chip(label: Text('🏢 Businesses')), Chip(label: Text('💼 Professionals')),
    ]),
    const SizedBox(height: 16), const SectionTitle('Recently joined (sample)'),
    const MemberTile(name: 'Amina Bello', detail: 'Lagos, Nigeria • Creative', initials: 'AB'),
    const MemberTile(name: 'David Okafor', detail: 'London, United Kingdom • Business', initials: 'DO'),
    const MemberTile(name: 'Tunde Adeyemi', detail: 'Toronto, Canada • Music', initials: 'TA'),
  ]);
}

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});
  @override State<DiscoverPage> createState() => _DiscoverPageState();
}
class _DiscoverPageState extends State<DiscoverPage> {
  String query = '';
  final members = const [
    ('Amina Bello', 'Lagos, Nigeria • Creative', 'AB'),
    ('David Okafor', 'London, United Kingdom • Business', 'DO'),
    ('Tunde Adeyemi', 'Toronto, Canada • Music', 'TA'),
    ('Ngozi Eze', 'Accra, Ghana • Professional', 'NE'),
  ];
  @override Widget build(BuildContext context) {
    final filtered = members.where((m) => ('${m.$1} ${m.$2}').toLowerCase().contains(query.toLowerCase())).toList();
    return ListView(padding: const EdgeInsets.all(18), children: [
      const SectionTitle('Discover Nigerians worldwide'),
      TextField(onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search name, country or category')),
      const SizedBox(height: 14),
      ...filtered.map((m) => MemberTile(name: m.$1, detail: m.$2, initials: m.$3)),
      const SizedBox(height: 10),
      const Text('Sample profiles only. Real search will be connected to the database.', style: TextStyle(fontSize: 12, color: Colors.black45)),
    ]);
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const SectionTitle('Messages'),
    ListTile(leading: const CircleAvatar(backgroundColor: gold, child: Text('AB', style: TextStyle(color: Colors.white))),
      title: const Text('Amina Bello'), subtitle: const Text('Hello! Welcome to 9JA PEOPLE.'),
      trailing: const Text('Demo'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage()))),
    ListTile(leading: const CircleAvatar(backgroundColor: gold, child: Text('DO', style: TextStyle(color: Colors.white))),
      title: const Text('David Okafor'), subtitle: const Text('Nice to connect with you.'),
      trailing: const Text('Demo'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage()))),
    const SizedBox(height: 12),
    const Text('Messaging is a screen preview. Secure real-time messaging will be added with the backend.',
      style: TextStyle(fontSize: 12, color: Colors.black45)),
  ]);
}

class ChatPage extends StatefulWidget { const ChatPage({super.key}); @override State<ChatPage> createState() => _ChatPageState(); }
class _ChatPageState extends State<ChatPage> {
  final input = TextEditingController(); final sent = <String>[];
  @override void dispose() { input.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Demo conversation')),
    body: Column(children: [
      const Padding(padding: EdgeInsets.all(12), child: Text('Do not use this demo chat for private messages.')),
      Expanded(child: ListView(padding: const EdgeInsets.all(14), children: [
        const Align(alignment: Alignment.centerLeft, child: MessageBubble(text: 'Hello! Welcome to 9JA PEOPLE.', mine: false)),
        ...sent.map((s) => Align(alignment: Alignment.centerRight, child: MessageBubble(text: s, mine: true))),
      ])),
      SafeArea(child: Padding(padding: const EdgeInsets.all(10), child: Row(children: [
        Expanded(child: TextField(controller: input, decoration: const InputDecoration(hintText: 'Type a demo message'))),
        IconButton(icon: const Icon(Icons.send, color: darkGold), onPressed: () { if (input.text.trim().isNotEmpty) setState(() { sent.add(input.text.trim()); input.clear(); }); }),
      ]))),
    ]),
  );
}
class MessageBubble extends StatelessWidget {
  final String text; final bool mine;
  const MessageBubble({super.key, required this.text, required this.mine});
  @override Widget build(BuildContext context) => Container(margin: const EdgeInsets.symmetric(vertical: 5),
    padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: mine ? const Color(0xFFFFE8B0) : Colors.white, borderRadius: BorderRadius.circular(14)),
    child: Text(text));
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Center(child: CircleAvatar(radius: 42, backgroundColor: gold, child: Icon(Icons.person, size: 48, color: Colors.white))),
    const SizedBox(height: 12), const Center(child: Text('Your profile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22))),
    const Center(child: Text('Complete your profile to help others find you.')),
    const SizedBox(height: 22),
    ListTile(leading: const Icon(Icons.link, color: darkGold), title: const Text('Manage social links'), trailing: const Icon(Icons.chevron_right),
      onTap: () => showDialog(context: context, builder: (_) => const AddLinkDialog())),
    ListTile(leading: const Icon(Icons.edit, color: darkGold), title: const Text('Edit profile'), trailing: const Icon(Icons.chevron_right),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile editing will be connected to your account.')))),
    ListTile(leading: const Icon(Icons.workspace_premium, color: darkGold), title: const Text('Premium services'), trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumPage()))),
    const Text('You control your profile visibility and can remove your account.', style: TextStyle(fontSize: 12, color: Colors.black45)),
  ]);
}

class AddLinkDialog extends StatefulWidget { const AddLinkDialog({super.key}); @override State<AddLinkDialog> createState() => _AddLinkDialogState(); }
class _AddLinkDialogState extends State<AddLinkDialog> {
  String platform = 'Facebook'; final url = TextEditingController();
  @override void dispose() { url.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => AlertDialog(
    title: const Text('Add a social link'),
    content: Column(mainAxisSize: MainAxisSize.min, children: [
      DropdownButtonFormField<String>(value: platform, items: ['Facebook','TikTok','Instagram','YouTube','WhatsApp','X','LinkedIn']
        .map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(), onChanged: (v) => setState(() => platform = v!)),
      const SizedBox(height: 12), TextField(controller: url, decoration: const InputDecoration(hintText: 'Paste your profile URL')),
      const SizedBox(height: 8), const Text('Only add links you own or are authorised to share.', style: TextStyle(fontSize: 11)),
    ]),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      FilledButton(onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Demo: link not saved online yet.'))); },
        child: const Text('Save link'))],
  );
}

class PremiumPage extends StatelessWidget {
  const PremiumPage({super.key});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Premium services')),
    body: ListView(padding: const EdgeInsets.all(20), children: const [
      Text('Grow your visibility on 9JA PEOPLE', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: darkGold)),
      SizedBox(height: 16),
      PremiumCard(title: 'Featured profile', detail: 'Highlight your profile in discovery.'),
      PremiumCard(title: 'Business promotion', detail: 'Promote products and services to the community.'),
      PremiumCard(title: 'Sponsored listing', detail: 'Give your eligible listing additional visibility.'),
      PremiumCard(title: 'Business verification', detail: 'Request a review of your business information.'),
      SizedBox(height: 10),
      Text('Prices and payment processing will be configured before launch. Basic registration remains free.', style: TextStyle(color: Colors.black54)),
    ]));
}

class PremiumCard extends StatelessWidget {
  final String title, detail;
  const PremiumCard({super.key, required this.title, required this.detail});
  @override Widget build(BuildContext context) => Card(color: Colors.white, child: ListTile(leading: const Icon(Icons.stars, color: gold), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(detail)));
}
class SectionTitle extends StatelessWidget { final String text; const SectionTitle(this.text, {super.key}); @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(text, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: darkGold))); }
class MemberTile extends StatelessWidget {
  final String name, detail, initials;
  const MemberTile({super.key, required this.name, required this.detail, required this.initials});
  @override Widget build(BuildContext context) => Card(color: Colors.white, margin: const EdgeInsets.only(bottom: 9),
    child: ListTile(leading: CircleAvatar(backgroundColor: gold, child: Text(initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(detail),
      trailing: const Icon(Icons.chevron_right, color: darkGold)));
}

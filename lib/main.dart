import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';

const blue = Color(0xFF2563EB);
const teal = Color(0xFF14B8A6);
const amber = Color(0xFFF59E0B);
const bg = Color(0xFFF8FAFC);
const ink = Color(0xFF0F172A);
const muted = Color(0xFF64748B);

void main() => runApp(const PocketFixApp());

class StepData {
  final String title;
  final String description;
  final int? timerSeconds;
  const StepData(this.title, this.description, {this.timerSeconds});
}

class FixData {
  final String id;
  final String title;
  final String category;
  final String description;
  final String difficulty;
  final int minutes;
  final List<StepData> steps;
  final bool custom;
  const FixData({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.difficulty,
    required this.minutes,
    required this.steps,
    this.custom = false,
  });
}

class Store extends ChangeNotifier {
  bool welcome = true;
  int tab = 0;
  ThemeMode theme = ThemeMode.light;
  bool haptics = true;
  bool timerNotifications = false;
  final Set<String> saved = {};
  final Map<String, Set<int>> progress = {};
  final List<String> viewed = [];
  final List<String> finished = [];
  final List<FixData> customFixes = [];
  final List<FixData> fixes = makeFixes();
  List<FixData> get all => [...fixes, ...customFixes];
  int done(String id) => progress[id]?.length ?? 0;
  void enter() {
    welcome = false;
    notifyListeners();
  }

  void setTab(int value) {
    tab = value;
    notifyListeners();
  }

  void view(FixData fix) {
    viewed.remove(fix.id);
    viewed.insert(0, fix.id);
    if (viewed.length > 10) viewed.removeLast();
    notifyListeners();
  }

  void bookmark(FixData fix) {
    saved.contains(fix.id) ? saved.remove(fix.id) : saved.add(fix.id);
    notifyListeners();
  }

  void step(FixData fix, int index) {
    final set = progress.putIfAbsent(fix.id, () => {});
    set.contains(index) ? set.remove(index) : set.add(index);
    if (set.length == fix.steps.length && !finished.contains(fix.id))
      finished.insert(0, fix.id);
    if (set.length < fix.steps.length) finished.remove(fix.id);
    notifyListeners();
  }

  void addCustom(FixData fix) {
    customFixes.add(fix);
    notifyListeners();
  }

  void updateCustom(FixData fix) {
    final index = customFixes.indexWhere((item) => item.id == fix.id);
    if (index >= 0) customFixes[index] = fix;
    notifyListeners();
  }

  void removeCustom(FixData fix) {
    customFixes.removeWhere((item) => item.id == fix.id);
    saved.remove(fix.id);
    notifyListeners();
  }

  void clearHistory() {
    viewed.clear();
    finished.clear();
    notifyListeners();
  }

  void setTheme(ThemeMode value) {
    theme = value;
    notifyListeners();
  }

  void setHaptics(bool value) {
    haptics = value;
    notifyListeners();
  }

  void setTimerNotifications(bool value) {
    timerNotifications = value;
    notifyListeners();
  }

  void clearCustomFixes() {
    customFixes.clear();
    notifyListeners();
  }

  String exportJson() => const JsonEncoder.withIndent('  ').convert({
    'version': 1,
    'saved': saved.toList(),
    'viewed': viewed,
    'finished': finished,
  });
  void importJson(String input) {
    try {
      final data = jsonDecode(input) as Map<String, dynamic>;
      saved.addAll((data['saved'] as List? ?? []).cast<String>());
      viewed
        ..clear()
        ..addAll((data['viewed'] as List? ?? []).cast<String>());
      notifyListeners();
    } catch (_) {}
  }
}

class PocketFixApp extends StatefulWidget {
  const PocketFixApp({super.key});
  @override
  State<PocketFixApp> createState() => _PocketFixAppState();
}

class _PocketFixAppState extends State<PocketFixApp> {
  final store = Store();
  @override
  Widget build(BuildContext context) => AppStore(
    store: store,
    child: AnimatedBuilder(
      animation: store,
      builder: (_, __) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PocketFix',
        themeMode: store.theme,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: blue),
          scaffoldBackgroundColor: bg,
          fontFamily: 'Arial',
          cardTheme: const CardThemeData(
            color: Colors.white,
            elevation: 0,
            margin: EdgeInsets.zero,
          ),
          inputDecorationTheme: const InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
          ),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: blue,
            brightness: Brightness.dark,
          ),
        ),
        home: store.welcome ? const WelcomePage() : const Shell(),
      ),
    ),
  );
}

class AppStore extends InheritedNotifier<Store> {
  const AppStore({super.key, required Store store, required super.child})
    : super(notifier: store);
  static Store of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppStore>()!.notifier!;
}

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 48});
  @override
  Widget build(BuildContext context) => Semantics(
    label: 'PocketFix logo',
    image: true,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: blue,
        borderRadius: BorderRadius.circular(size * .26),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.build_rounded, color: Colors.white, size: size * .52),
          Positioned(
            right: size * .1,
            bottom: size * .1,
            child: Container(
              width: size * .28,
              height: size * .28,
              decoration: const BoxDecoration(
                color: teal,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 13),
            ),
          ),
        ],
      ),
    ),
  );
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const Logo(size: 92),
              const SizedBox(height: 24),
              const Text(
                'PocketFix',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: ink,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Fix Small Problems, One Step at a Time',
                style: TextStyle(
                  color: blue,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Solve everyday problems with simple, practical steps.',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  color: ink,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'A calm, offline-first companion for the small fixes that make life easier.',
                style: TextStyle(color: muted, fontSize: 16, height: 1.5),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: store.enter,
                  child: const Text('Get Started'),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: store.enter,
                  child: const Text('Skip for now'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Shell extends StatelessWidget {
  const Shell({super.key});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    const pages = [HomePage(), ExplorePage(), SavedPage(), ProfilePage()];
    return Scaffold(
      body: IndexedStack(index: store.tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: store.tab,
        onDestinationSelected: store.setTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class Frame extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? leading;
  const Frame({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.leading,
  });
  @override
  Widget build(BuildContext context) => SafeArea(
    child: CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: bg,
          surfaceTintColor: Colors.transparent,
          leading: leading,
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900, color: ink),
          ),
          actions: actions,
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          sliver: SliverToBoxAdapter(child: body),
        ),
      ],
    ),
  );
}

class Heading extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const Heading({super.key, required this.title, this.action, this.onAction});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w900,
          color: ink,
        ),
      ),
      const Spacer(),
      if (action != null) TextButton(onPressed: onAction, child: Text(action!)),
    ],
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    final popular = store.fixes.take(6).toList();
    return Frame(
      title: 'PocketFix',
      actions: [
        IconButton(
          tooltip: 'Help',
          onPressed: () => info(
            context,
            'You are all set',
            'PocketFix works offline. Timer reminders stay on this device.',
          ),
          icon: const Icon(Icons.notifications_none),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Logo(size: 46),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Good day', style: TextStyle(color: muted)),
                  const Text(
                    'What do you need to fix?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: ink,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          SearchBox(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchPage()),
            ),
          ),
          const SizedBox(height: 22),
          Heading(
            title: 'Quick categories',
            action: 'See all',
            onAction: () => store.setTab(1),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ActionChip(
                avatar: Icon(categoryIcons[categories[i]], size: 17),
                label: Text(categories[i]),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CategoryPage(category: categories[i]),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Heading(title: 'Popular fixes'),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: popular.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: .92,
            ),
            itemBuilder: (_, i) => FixTile(fix: popular[i]),
          ),
          const SizedBox(height: 24),
          if (store.viewed.isNotEmpty) ...[
            const Heading(title: 'Continue fixing'),
            const SizedBox(height: 10),
            ContinueTile(
              fix: store.all.firstWhere(
                (f) => f.id == store.viewed.first,
                orElse: () => store.fixes.first,
              ),
            ),
            const SizedBox(height: 24),
          ],
          const Heading(title: 'Daily fix'),
          const SizedBox(height: 10),
          DailyTile(fix: store.fixes[10]),
        ],
      ),
    );
  }
}

class SearchBox extends StatelessWidget {
  final VoidCallback onTap;
  const SearchBox({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: 'Search a problem',
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: const Padding(
          padding: EdgeInsets.all(17),
          child: Row(
            children: [
              Icon(Icons.search, color: blue),
              SizedBox(width: 12),
              Text(
                'Search a problem...',
                style: TextStyle(color: muted, fontSize: 16),
              ),
              Spacer(),
              Icon(Icons.tune, color: muted),
            ],
          ),
        ),
      ),
    ),
  );
}

class FixTile extends StatelessWidget {
  final FixData fix;
  const FixTile({super.key, required this.fix});
  @override
  Widget build(BuildContext context) => Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: InkWell(
      onTap: () => openFix(context, fix),
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: colorOf(fix.category).withValues(alpha: .12),
              child: Icon(iconOf(fix.category), color: colorOf(fix.category)),
            ),
            const Spacer(),
            Text(
              fix.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: ink,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              '${fix.minutes} min • ${fix.difficulty}',
              style: const TextStyle(fontSize: 12, color: muted),
            ),
            Text(
              '${fix.steps.length} steps',
              style: const TextStyle(fontSize: 12, color: muted),
            ),
          ],
        ),
      ),
    ),
  );
}

class ContinueTile extends StatelessWidget {
  final FixData fix;
  const ContinueTile({super.key, required this.fix});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    final done = store.done(fix.id);
    return Card(
      color: const Color(0xFFEFF6FF),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFFDCEAFE),
              child: Icon(Icons.play_arrow, color: blue),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Continue:',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                  Text(
                    fix.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 7),
                  LinearProgressIndicator(
                    value: done / fix.steps.length,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$done / ${fix.steps.length} steps',
                    style: const TextStyle(fontSize: 12, color: muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.tonal(
              onPressed: () => openFix(context, fix),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}

class DailyTile extends StatelessWidget {
  final FixData fix;
  const DailyTile({super.key, required this.fix});
  @override
  Widget build(BuildContext context) => Card(
    color: const Color(0xFFE8FFFB),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: ListTile(
      contentPadding: const EdgeInsets.all(14),
      leading: const Icon(Icons.wb_sunny, color: teal),
      title: const Text(
        'A little win for today',
        style: TextStyle(color: teal, fontWeight: FontWeight.w800),
      ),
      subtitle: Text(
        fix.title,
        style: const TextStyle(color: ink, fontWeight: FontWeight.w900),
      ),
      trailing: IconButton(
        tooltip: 'Open daily fix',
        onPressed: () => openFix(context, fix),
        icon: const Icon(Icons.arrow_forward, color: teal),
      ),
    ),
  );
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});
  @override
  Widget build(BuildContext context) => Frame(
    title: 'Explore',
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Browse practical solutions by category.',
          style: TextStyle(color: muted, fontSize: 16),
        ),
        const SizedBox(height: 20),
        ...categories.map((c) => CategoryRow(category: c)),
      ],
    ),
  );
}

class CategoryRow extends StatelessWidget {
  final String category;
  const CategoryRow({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    final count = store.all.where((f) => f.category == category).length;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CategoryPage(category: category)),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: colorOf(category).withValues(alpha: .12),
          child: Icon(iconOf(category), color: colorOf(category)),
        ),
        title: Text(
          category,
          style: const TextStyle(fontWeight: FontWeight.w900, color: ink),
        ),
        subtitle: Text('$count fixes • ${descriptionOf(category)}'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class CategoryPage extends StatelessWidget {
  final String category;
  const CategoryPage({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    final list = store.all.where((f) => f.category == category).toList();
    return Frame(
      title: category,
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
      ),
      body: Column(
        children: [
          Text(
            '${list.length} practical fixes to make ${category.toLowerCase()} easier.',
            style: const TextStyle(color: muted),
          ),
          const SizedBox(height: 16),
          ...list.map(
            (fix) => ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 5),
              leading: CircleAvatar(
                backgroundColor: colorOf(category).withValues(alpha: .12),
                child: Icon(iconOf(category), color: colorOf(category)),
              ),
              title: Text(
                fix.title,
                style: const TextStyle(fontWeight: FontWeight.w900, color: ink),
              ),
              subtitle: Text(
                '${fix.minutes} min • ${fix.difficulty} • ${fix.steps.length} steps',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => openFix(context, fix),
            ),
          ),
        ],
      ),
    );
  }
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final controller = TextEditingController();
  String query = '';
  String difficulty = 'All';
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    final results = store.all
        .where(
          (f) =>
              (query.isEmpty ||
                  '${f.title} ${f.category} ${f.description}'
                      .toLowerCase()
                      .contains(query.toLowerCase())) &&
              (difficulty == 'All' || f.difficulty == difficulty),
        )
        .toList();
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Search',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                onChanged: (v) => setState(() => query = v),
                decoration: const InputDecoration(
                  hintText: 'Search a problem...',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: Icon(Icons.mic_none),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('Easy'),
                    selected: difficulty == 'Easy',
                    onSelected: (_) => setState(
                      () => difficulty = difficulty == 'Easy' ? 'All' : 'Easy',
                    ),
                  ),
                  FilterChip(
                    label: const Text('Medium'),
                    selected: difficulty == 'Medium',
                    onSelected: (_) => setState(
                      () => difficulty = difficulty == 'Medium'
                          ? 'All'
                          : 'Medium',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (query.isEmpty)
                const Text(
                  'Recent searches  •  keyboard  •  coffee stain',
                  style: TextStyle(color: muted),
                ),
              const SizedBox(height: 8),
              Expanded(
                child: results.isEmpty
                    ? Empty(
                        icon: Icons.search_off,
                        message: "We couldn't find a fix for that yet.",
                        action: 'Browse Categories',
                        onTap: () {
                          Navigator.pop(context);
                          store.setTab(1);
                        },
                      )
                    : ListView.separated(
                        itemCount: results.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (_, i) {
                          final fix = results[i];
                          return ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 5,
                            ),
                            leading: CircleAvatar(
                              backgroundColor: colorOf(fix.category)
                                  .withValues(alpha: .12),
                              child: Icon(
                                iconOf(fix.category),
                                color: colorOf(fix.category),
                              ),
                            ),
                            title: Text(
                              fix.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                color: ink,
                              ),
                            ),
                            subtitle: Text(
                              '${fix.category} • ${fix.minutes} min • ${fix.difficulty}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => openFix(context, fix),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    final saved = store.all.where((f) => store.saved.contains(f.id)).toList();
    final done = store.finished
        .map(
          (id) => store.all.firstWhere(
            (f) => f.id == id,
            orElse: () => store.fixes.first,
          ),
        )
        .toList();
    final viewed = store.viewed
        .map(
          (id) => store.all.firstWhere(
            (f) => f.id == id,
            orElse: () => store.fixes.first,
          ),
        )
        .toList();
    return Frame(
      title: 'Saved',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your fixes, progress, and history in one place.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 20),
          SavedGroup(
            title: 'Favorites',
            fixes: saved,
            message: "You haven't saved any fixes yet.",
            action: 'Explore fixes',
            onAction: () => store.setTab(1),
          ),
          SavedGroup(
            title: 'Recently completed',
            fixes: done,
            message: 'Completed fixes will appear here.',
          ),
          SavedGroup(
            title: 'Recently viewed',
            fixes: viewed,
            message: 'Open a fix and it will appear here.',
          ),
        ],
      ),
    );
  }
}

class SavedGroup extends StatelessWidget {
  final String title;
  final List<FixData> fixes;
  final String message;
  final String? action;
  final VoidCallback? onAction;
  const SavedGroup({
    super.key,
    required this.title,
    required this.fixes,
    required this.message,
    this.action,
    this.onAction,
  });
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Heading(title: title),
      const SizedBox(height: 8),
      if (fixes.isEmpty)
        Card(
          child: ListTile(
            leading: const Icon(Icons.inbox_outlined, color: muted),
            title: Text(message, style: const TextStyle(color: muted)),
            trailing: action == null
                ? null
                : TextButton(onPressed: onAction, child: Text(action!)),
          ),
        )
      else
        ...fixes.map(
          (fix) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              onTap: () => openFix(context, fix),
              leading: Icon(iconOf(fix.category), color: colorOf(fix.category)),
              title: Text(
                fix.title,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
              subtitle: Text(
                '${fix.category} • ${fix.minutes} min • ${fix.difficulty}',
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
        ),
      const SizedBox(height: 18),
    ],
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    return Frame(
      title: 'Profile',
      actions: [
        IconButton(
          tooltip: 'Settings',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SettingsPage()),
          ),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 34,
                backgroundColor: Color(0xFFDCEAFE),
                child: Icon(Icons.person, size: 36, color: blue),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PocketFixer',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: ink,
                    ),
                  ),
                  const Text(
                    'Keeping small wins close',
                    style: TextStyle(color: muted),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Stat(value: '${store.finished.length}', label: 'Fixes completed'),
              Stat(value: '${store.saved.length}', label: 'Favorites'),
              const Stat(value: '3h 20m', label: 'Time saved'),
            ],
          ),
          const SizedBox(height: 28),
          const Heading(title: 'Your workspace'),
          const SizedBox(height: 10),
          ProfileAction(
            icon: Icons.add_task,
            title: 'Custom fixes',
            subtitle: '${store.customFixes.length} personal procedures',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CustomFixesPage()),
            ),
          ),
          ProfileAction(
            icon: Icons.import_export,
            title: 'Export / Import data',
            subtitle: 'Keep offline data portable',
            onTap: () => exportDialog(context),
          ),
          ProfileAction(
            icon: Icons.info_outline,
            title: 'About PocketFix',
            subtitle: 'Version 1.0.0 • Offline-first utility',
            onTap: () => info(
              context,
              'About PocketFix',
              'No account is required. User data stays local to this device.',
            ),
          ),
        ],
      ),
    );
  }
}

class Stat extends StatelessWidget {
  final String value;
  final String label;
  const Stat({super.key, required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 5),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: blue,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted, fontSize: 11),
            ),
          ],
        ),
      ),
    ),
  );
}

class ProfileAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const ProfileAction({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: blue.withValues(alpha: .1),
        child: Icon(icon, color: blue),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    return Frame(
      title: 'Settings',
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preferences',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: ink,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.brightness_6_outlined),
                  title: const Text('Theme'),
                  trailing: DropdownButton<ThemeMode>(
                    value: store.theme,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text('Light'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text('Dark'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text('System'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        store.setTheme(value);
                      }
                    },
                  ),
                ),
                SwitchListTile(
                  title: const Text('Haptic feedback'),
                  value: store.haptics,
                  onChanged: (v) {
                    store.setHaptics(v);
                  },
                ),
                SwitchListTile(
                  title: const Text('Timer notifications'),
                  value: store.timerNotifications,
                  onChanged: (v) {
                    store.setTimerNotifications(v);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Data',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: ink,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.file_upload_outlined),
                  title: const Text('Export data'),
                  onTap: () => exportDialog(context),
                ),
                ListTile(
                  leading: const Icon(Icons.file_download_outlined),
                  title: const Text('Import data'),
                  onTap: () => importDialog(context),
                ),
                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('Clear history'),
                  onTap: () => confirm(
                    context,
                    'Clear history?',
                    'Recently viewed and completed history will be removed.',
                    () {
                      store.clearHistory();
                      Navigator.pop(context);
                    },
                  ),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.delete_sweep_outlined,
                    color: Colors.red,
                  ),
                  title: const Text('Delete custom fixes'),
                  onTap: () => confirm(
                    context,
                    'Delete all custom fixes?',
                    'This cannot be undone.',
                    () {
                      store.clearCustomFixes();
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'About',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: ink,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.verified_outlined),
                  title: Text('Version'),
                  trailing: Text('1.0.0'),
                ),
                ListTile(
                  leading: const Icon(Icons.menu_book_outlined),
                  title: const Text('Documentation'),
                  onTap: () => info(
                    context,
                    'Documentation',
                    'Open docs/index.html in the repository.',
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Privacy'),
                  onTap: () => info(
                    context,
                    'Privacy',
                    'PocketFix stores user data locally and has no mandatory analytics.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FixPage extends StatefulWidget {
  final FixData fix;
  const FixPage({super.key, required this.fix});
  @override
  State<FixPage> createState() => _FixPageState();
}

class _FixPageState extends State<FixPage> {
  Timer? timer;
  int seconds = 0;
  bool running = false;
  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void runTimer(int value) {
    setState(() {
      seconds = value;
      running = true;
    });
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds <= 1) {
        t.cancel();
        setState(() {
          seconds = 0;
          running = false;
        });
        info(context, 'Timer complete', 'Your PocketFix timer is complete.');
      } else {
        setState(() => seconds--);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    final fix = widget.fix;
    final done = store.done(fix.id);
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Fix details',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            tooltip: 'Save fix',
            onPressed: () {
              store.bookmark(fix);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    store.saved.contains(fix.id)
                        ? 'Saved to your fixes.'
                        : 'Removed from your fixes.',
                  ),
                ),
              );
            },
            icon: Icon(
              store.saved.contains(fix.id)
                  ? Icons.bookmark
                  : Icons.bookmark_outline,
            ),
          ),
          if (fix.custom)
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'edit')
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CustomFixForm(fix: fix)),
                  );
                if (v == 'delete')
                  confirm(
                    context,
                    'Delete this custom fix?',
                    'This cannot be undone.',
                    () {
                      store.removeCustom(fix);
                      Navigator.popUntil(context, (r) => r.isFirst);
                    },
                  );
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        children: [
          Text(
            fix.title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            fix.description,
            style: const TextStyle(color: muted, fontSize: 16, height: 1.4),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              Tag(
                text: fix.difficulty,
                color: fix.difficulty == 'Easy' ? teal : amber,
              ),
              Tag(text: '${fix.minutes} min', color: blue),
              Tag(text: '${fix.steps.length} steps', color: muted),
            ],
          ),
          const SizedBox(height: 22),
          if (done > 0) ...[
            Row(
              children: [
                Text(
                  'Step ${done >= fix.steps.length ? fix.steps.length : done + 1} of ${fix.steps.length}',
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const Spacer(),
                Text('$done complete', style: const TextStyle(color: muted)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: done / fix.steps.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
              color: teal,
            ),
            const SizedBox(height: 22),
          ],
          const SectionTitle(text: 'What you’ll need'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: const [
                  ListTile(
                    dense: true,
                    leading: Icon(Icons.check_circle_outline, color: teal),
                    title: Text('Microfiber cloth'),
                  ),
                  ListTile(
                    dense: true,
                    leading: Icon(Icons.check_circle_outline, color: teal),
                    title: Text('Small bowl'),
                    subtitle: Text('Use only what the procedure calls for.'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const SafetyCard(),
          const SizedBox(height: 22),
          const SectionTitle(text: 'Step by step'),
          const SizedBox(height: 10),
          ...fix.steps.asMap().entries.map((entry) {
            final i = entry.key;
            final step = entry.value;
            return StepCard(
              index: i,
              data: step,
              complete: store.progress[fix.id]?.contains(i) ?? false,
              running: running && seconds > 0,
              seconds: seconds,
              onTimer: step.timerSeconds == null
                  ? null
                  : () => running
                        ? setState(() {
                            running = false;
                            timer?.cancel();
                          })
                        : runTimer(step.timerSeconds!),
              onComplete: () {
                store.step(fix, i);
                if (store.done(fix.id) == fix.steps.length)
                  completion(context, fix);
              },
            );
          }),
          if (done == fix.steps.length)
            Card(
              color: const Color(0xFFE8FFFB),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: const [
                    Icon(Icons.celebration, size: 40, color: teal),
                    SizedBox(height: 8),
                    Text(
                      'Nice! Fix completed.',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: ink,
                      ),
                    ),
                    Text(
                      'Your completion is saved locally.',
                      style: TextStyle(color: muted),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w900,
      color: ink,
    ),
  );
}

class SafetyCard extends StatelessWidget {
  const SafetyCard({super.key});
  @override
  Widget build(BuildContext context) => Card(
    color: const Color(0xFFFFF7E6),
    child: const Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber, color: amber),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Safety first',
                  style: TextStyle(fontWeight: FontWeight.w900, color: ink),
                ),
                SizedBox(height: 5),
                Text(
                  'Unplug devices before cleaning. Stop if a fix feels unsafe and seek professional help for electrical, chemical, or mechanical risks.',
                  style: TextStyle(color: muted, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class Tag extends StatelessWidget {
  final String text;
  final Color color;
  const Tag({super.key, required this.text, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 12),
    ),
  );
}

class StepCard extends StatelessWidget {
  final int index;
  final StepData data;
  final bool complete;
  final bool running;
  final int seconds;
  final VoidCallback? onTimer;
  final VoidCallback onComplete;
  const StepCard({
    super.key,
    required this.index,
    required this.data,
    required this.complete,
    required this.running,
    required this.seconds,
    required this.onTimer,
    required this.onComplete,
  });
  @override
  Widget build(BuildContext context) => Card(
    color: complete ? const Color(0xFFECFDF5) : Colors.white,
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: complete ? teal : const Color(0xFFEFF6FF),
                child: complete
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: blue,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  data.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: ink,
                  ),
                ),
              ),
              if (data.timerSeconds != null)
                IconButton(
                  tooltip: 'Start timer',
                  onPressed: onTimer,
                  icon: Icon(
                    running ? Icons.pause_circle : Icons.timer_outlined,
                    color: amber,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            data.description,
            style: const TextStyle(color: muted, height: 1.4),
          ),
          if (running)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                'Timer ${formatSeconds(seconds)}',
                style: const TextStyle(
                  color: amber,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton.icon(
              onPressed: onComplete,
              icon: Icon(complete ? Icons.undo : Icons.check),
              label: Text(complete ? 'Mark incomplete' : 'Mark complete'),
            ),
          ),
        ],
      ),
    ),
  );
}

class CustomFixesPage extends StatelessWidget {
  const CustomFixesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final store = AppStore.of(context);
    return Frame(
      title: 'Custom fixes',
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
      ),
      actions: [
        IconButton(
          tooltip: 'Create custom fix',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CustomFixForm()),
          ),
          icon: const Icon(Icons.add),
        ),
      ],
      body: store.customFixes.isEmpty
          ? Empty(
              icon: Icons.post_add,
              message: 'Create your first personal fix.',
              action: 'Create custom fix',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CustomFixForm()),
              ),
            )
          : Column(
              children: store.customFixes
                  .map(
                    (fix) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        onTap: () => openFix(context, fix),
                        leading: const Icon(Icons.edit_note, color: blue),
                        title: Text(
                          fix.title,
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                        subtitle: Text(
                          '${fix.category} • ${fix.steps.length} steps',
                        ),
                        trailing: PopupMenuButton<String>(
                          onSelected: (v) {
                            if (v == 'edit')
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CustomFixForm(fix: fix),
                                ),
                              );
                            if (v == 'delete')
                              confirm(
                                context,
                                'Delete this custom fix?',
                                'This cannot be undone.',
                                () {
                                  store.removeCustom(fix);
                                  Navigator.pop(context);
                                },
                              );
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'edit', child: Text('Edit')),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}

class CustomFixForm extends StatefulWidget {
  final FixData? fix;
  const CustomFixForm({super.key, this.fix});
  @override
  State<CustomFixForm> createState() => _CustomFixFormState();
}

class _CustomFixFormState extends State<CustomFixForm> {
  late final TextEditingController title;
  late final TextEditingController description;
  late final TextEditingController minutes;
  String category = 'Home';
  String difficulty = 'Easy';
  final List<TextEditingController> steps = [
    TextEditingController(text: 'Start safely'),
  ];

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.fix?.title ?? '');
    description = TextEditingController(text: widget.fix?.description ?? '');
    minutes = TextEditingController(text: '${widget.fix?.minutes ?? 10}');
    if (widget.fix != null) {
      category = widget.fix!.category;
      difficulty = widget.fix!.difficulty;
      steps.clear();
      steps.addAll(
        widget.fix!.steps.map(
          (step) => TextEditingController(text: step.title),
        ),
      );
    }
  }

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    minutes.dispose();
    for (final controller in steps) {
      controller.dispose();
    }
    super.dispose();
  }

  void save() {
    if (title.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add a title for this fix first.')),
      );
      return;
    }
    final fix = FixData(
      id: widget.fix?.id ?? 'custom-${DateTime.now().millisecondsSinceEpoch}',
      title: title.text.trim(),
      category: category,
      description: description.text.trim().isEmpty
          ? 'A personal PocketFix procedure.'
          : description.text.trim(),
      difficulty: difficulty,
      minutes: int.tryParse(minutes.text) ?? 10,
      custom: true,
      steps: steps
          .map(
            (controller) => StepData(
              controller.text.trim().isEmpty
                  ? 'New step'
                  : controller.text.trim(),
              'Follow this step carefully.',
            ),
          )
          .toList(),
    );
    final store = AppStore.of(context);
    if (widget.fix == null) {
      store.addCustom(fix);
    } else {
      store.updateCustom(fix);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final stepWidgets = <Widget>[];
    for (var index = 0; index < steps.length; index++) {
      final stepIndex = index;
      stepWidgets.add(
        Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(radius: 15, child: Text('${index + 1}')),
            title: TextField(
              controller: steps[index],
              decoration: const InputDecoration(
                labelText: 'Step title',
                filled: false,
              ),
            ),
            trailing: steps.length > 1
                ? IconButton(
                    tooltip: 'Remove step',
                    onPressed: () => setState(() {
                      steps[stepIndex].dispose();
                      steps.removeAt(stepIndex);
                    }),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  )
                : null,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          widget.fix == null ? 'Create custom fix' : 'Edit custom fix',
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        actions: [TextButton(onPressed: save, child: const Text('Save draft'))],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
        children: [
          const Text(
            'Make a fix that fits your life.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: title,
            decoration: const InputDecoration(labelText: 'Fix title'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: categories
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (value) => setState(() => category = value ?? category),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: description,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: difficulty,
                  decoration: const InputDecoration(labelText: 'Difficulty'),
                  items: ['Easy', 'Medium', 'Advanced']
                      .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => difficulty = value ?? difficulty),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: minutes,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Minutes'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const SectionTitle(text: 'Steps'),
              const Spacer(),
              TextButton.icon(
                onPressed: () => setState(
                  () => steps.add(TextEditingController(text: 'New step')),
                ),
                icon: const Icon(Icons.add),
                label: const Text('Add step'),
              ),
            ],
          ),
          ...stepWidgets,
          const SizedBox(height: 12),
          SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: save,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save fix'),
            ),
          ),
        ],
      ),
    );
  }
}

class Empty extends StatelessWidget {
  final IconData icon;
  final String message;
  final String action;
  final VoidCallback onTap;
  const Empty({
    super.key,
    required this.icon,
    required this.message,
    required this.action,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 52, color: muted),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: ink,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(onPressed: onTap, child: Text(action)),
        ],
      ),
    ),
  );
}

void openFix(BuildContext context, FixData fix) {
  AppStore.of(context).view(fix);
  Navigator.push(context, MaterialPageRoute(builder: (_) => FixPage(fix: fix)));
}

void info(BuildContext context, String title, String message) =>
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
void confirm(
  BuildContext context,
  String title,
  String message,
  VoidCallback action,
) => showDialog<void>(
  context: context,
  builder: (_) => AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: action, child: const Text('Delete')),
    ],
  ),
);
void completion(BuildContext context, FixData fix) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.celebration, color: teal, size: 48),
            const SizedBox(height: 8),
            const Text(
              'Nice! Fix completed.',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: ink,
              ),
            ),
            Text(
              '${fix.steps.length} steps completed',
              style: const TextStyle(color: muted),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
void exportDialog(BuildContext context) => showDialog<void>(
  context: context,
  builder: (_) => AlertDialog(
    title: const Text('Export data'),
    content: SelectableText(
      AppStore.of(context).exportJson(),
      style: const TextStyle(fontSize: 11),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Close'),
      ),
    ],
  ),
);
void importDialog(BuildContext context) {
  final controller = TextEditingController();
  showDialog<void>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Import data'),
      content: TextField(
        controller: controller,
        maxLines: 5,
        decoration: const InputDecoration(hintText: 'Paste PocketFix JSON'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            AppStore.of(context).importJson(controller.text);
            Navigator.pop(context);
          },
          child: const Text('Import'),
        ),
      ],
    ),
  );
}

String formatSeconds(int seconds) =>
    '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';

const categories = [
  'Home',
  'Cleaning',
  'Tech',
  'Car',
  'Office',
  'Personal',
  'Emergency',
];
const categoryIcons = {
  'Home': Icons.home_work_outlined,
  'Cleaning': Icons.cleaning_services_outlined,
  'Tech': Icons.devices_other,
  'Car': Icons.directions_car_outlined,
  'Office': Icons.work_outline,
  'Personal': Icons.person_outline,
  'Emergency': Icons.emergency_outlined,
};
IconData iconOf(String category) =>
    categoryIcons[category] ?? Icons.build_outlined;
Color colorOf(String category) =>
    const {
      'Home': Color(0xFF8B5CF6),
      'Cleaning': teal,
      'Tech': blue,
      'Car': amber,
      'Office': Color(0xFFEC4899),
      'Personal': Color(0xFF0EA5E9),
      'Emergency': Color(0xFFDC2626),
    }[category] ??
    blue;
String descriptionOf(String category) =>
    const {
      'Home': 'rooms and organization',
      'Cleaning': 'surfaces and stains',
      'Tech': 'devices and connections',
      'Car': 'care and readiness',
      'Office': 'workday improvements',
      'Personal': 'routines and travel',
      'Emergency': 'preparedness and checklists',
    }[category] ??
    'practical solutions';

List<FixData> makeFixes() {
  final names = <List<dynamic>>[
    [
      'Fix a Loose Cabinet Handle',
      'Home',
      'Tighten a wobbly handle in a few calm steps.',
      'Easy',
      5,
    ],
    [
      'Remove Water Rings from Wood',
      'Home',
      'Lift pale rings without harsh scrubbing.',
      'Easy',
      10,
    ],
    [
      'Stop a Squeaky Door',
      'Home',
      'Quiet a hinge with a small amount of lubricant.',
      'Easy',
      8,
    ],
    [
      'Fix a Loose Drawer',
      'Home',
      'Restore a drawer that no longer sits square.',
      'Medium',
      15,
    ],
    [
      'Remove Wall Scuff Marks',
      'Home',
      'Refresh painted walls with a gentle clean.',
      'Easy',
      5,
    ],
    [
      'Remove Coffee Stains',
      'Cleaning',
      'Treat a fresh fabric stain before it sets.',
      'Easy',
      5,
    ],
    [
      'Remove Ink from Fabric',
      'Cleaning',
      'Lift a small ink mark with care.',
      'Medium',
      15,
    ],
    [
      'Remove Shoe Odor',
      'Cleaning',
      'Freshen shoes with a simple overnight routine.',
      'Easy',
      10,
    ],
    [
      'Clean a Greasy Surface',
      'Cleaning',
      'Break down kitchen grease safely.',
      'Easy',
      10,
    ],
    [
      'Clean a Stainless Steel Sink',
      'Cleaning',
      'Bring back a clean, even finish.',
      'Easy',
      12,
    ],
    [
      'Clean a Laptop Keyboard',
      'Tech',
      'Remove dust and debris without damaging the keyboard.',
      'Easy',
      10,
    ],
    [
      'Clean a Phone Charging Port',
      'Tech',
      'Clear pocket lint without forcing debris deeper.',
      'Easy',
      8,
    ],
    [
      'Troubleshoot Wi-Fi',
      'Tech',
      'Work through the most common connection checks.',
      'Medium',
      15,
    ],
    [
      'Fix Bluetooth Connection Problems',
      'Tech',
      'Reconnect a stubborn Bluetooth accessory.',
      'Easy',
      8,
    ],
    [
      'Free Up Phone Storage',
      'Tech',
      'Find safe, high-impact space wins.',
      'Easy',
      15,
    ],
    [
      'Remove Fog From Mirrors',
      'Car',
      'Improve visibility with a clean, dry surface.',
      'Easy',
      8,
    ],
    [
      'Clean Dashboard Dust',
      'Car',
      'Clean interior surfaces without leaving residue.',
      'Easy',
      10,
    ],
    [
      'Prepare an Emergency Car Kit',
      'Car',
      'Assemble a practical roadside kit.',
      'Medium',
      30,
    ],
    [
      'Check Tire Pressure',
      'Car',
      'Check pressure using your vehicle manual as a guide.',
      'Medium',
      15,
    ],
    [
      'Organize a Car Trunk',
      'Car',
      'Make everyday items easier to find.',
      'Easy',
      20,
    ],
    [
      'Organize Desk Cables',
      'Office',
      'Create a cleaner, more useful cable setup.',
      'Easy',
      15,
    ],
    [
      'Fix a Paper Jam',
      'Office',
      'Clear a simple paper jam without tearing pages.',
      'Easy',
      10,
    ],
    [
      'Clean a Monitor Safely',
      'Office',
      'Remove dust without spraying liquid on the screen.',
      'Easy',
      8,
    ],
    [
      'Improve Desk Lighting',
      'Office',
      'Reduce glare and make focused work easier.',
      'Easy',
      15,
    ],
    [
      'Organize Office Supplies',
      'Office',
      'Group the tools you reach for most.',
      'Easy',
      20,
    ],
    [
      'Pack a One-Day Bag',
      'Personal',
      'Prepare the essentials without overpacking.',
      'Easy',
      10,
    ],
    [
      'Prepare a Travel Checklist',
      'Personal',
      'Build a reusable checklist for your next trip.',
      'Easy',
      15,
    ],
    [
      'Organize Daily Tasks',
      'Personal',
      'Turn a scattered list into a clear next step.',
      'Easy',
      8,
    ],
    [
      'Create a Morning Routine',
      'Personal',
      'Design a small routine you can repeat.',
      'Easy',
      15,
    ],
    [
      'Prepare for a Power Outage',
      'Emergency',
      'Gather safe essentials for a short outage.',
      'Medium',
      20,
    ],
    [
      'Create an Emergency Contact Card',
      'Emergency',
      'Keep key contacts together offline.',
      'Easy',
      8,
    ],
    [
      'Build a First-Aid Restock List',
      'Emergency',
      'Review household basics and expiration dates.',
      'Easy',
      15,
    ],
  ];
  return names.asMap().entries.map((entry) {
    final item = entry.value;
    final title = item[0] as String;
    final category = item[1] as String;
    final timed = title.contains('Coffee') || title.contains('Ink');
    return FixData(
      id: 'official-${entry.key}',
      title: title,
      category: category,
      description: item[2] as String,
      difficulty: item[3] as String,
      minutes: item[4] as int,
      steps: [
        const StepData(
          'Prepare the area',
          'Gather the listed items and protect the surrounding surface.',
        ),
        const StepData(
          'Work gently',
          'Use small, controlled motions and check your progress often.',
        ),
        StepData(
          'Finish and check',
          'Clean up, put tools away, and confirm the result.',
          timerSeconds: timed ? 12 : null,
        ),
      ],
    );
  }).toList();
}

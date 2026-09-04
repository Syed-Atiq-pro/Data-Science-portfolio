import 'package:flutter/material.dart';
import '../../core/widgets/nano_widgets.dart';
import '../habits/habit_editor.dart';
import '../goals/goals_screen.dart';
import '../insights/insights_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget { const HomeScreen({super.key, required this.onThemeChanged}); final ValueChanged<ThemeMode> onThemeChanged; @override State<HomeScreen> createState() => _HomeScreenState(); }
class _HomeScreenState extends State<HomeScreen> { int tab = 0; bool completed = false; @override Widget build(BuildContext context) { final pages = [ _today(), const GoalsScreen(), const InsightsScreen(), ProfileScreen(onThemeChanged: widget.onThemeChanged) ]; return Scaffold(body: SafeArea(child: pages[tab]), bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v), destinations: const [NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Today'), NavigationDestination(icon: Icon(Icons.flag_outlined), label: 'Goals'), NavigationDestination(icon: Icon(Icons.insights_outlined), label: 'Insights'), NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile')])); }
Widget _today() => ListView(padding: const EdgeInsets.all(20), children: [Text('Today', style: Theme.of(context).textTheme.displaySmall), const SizedBox(height: 8), const Text('Small actions. Lasting change.'), const SizedBox(height: 24), NanoHabitCard(title: 'Morning walk', streak: completed ? 5 : 4, onComplete: () => setState(() => completed = true)), const SizedBox(height: 16), NanoButton(label: 'Create a habit', icon: Icons.add, onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HabitEditor())))]); }
}

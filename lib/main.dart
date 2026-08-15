import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const NPlanterApp());
}

class NPlanterApp extends StatelessWidget {
  const NPlanterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'N.Planter',
      debugShowCheckedModeBanner: false,
      theme: _theme(),
      home: const PrototypeShell(),
    );
  }
}

ThemeData _theme() {
  const seed = Color(0xFF5FAF3D);
  final scheme =
      ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.light,
      ).copyWith(
        primary: const Color(0xFF5FAF3D),
        secondary: const Color(0xFF86C754),
        surface: const Color(0xFFF7F5E8),
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme.copyWith(
      tertiary: const Color(0xFF0F4B47),
      onPrimary: Colors.white,
      onSecondary: const Color(0xFF0F2C2A),
      onSurface: const Color(0xFF183331),
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F5E8),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontWeight: FontWeight.w800,
        color: Color(0xFF0F2C2A),
      ),
      titleLarge: TextStyle(
        fontWeight: FontWeight.w700,
        color: Color(0xFF0F2C2A),
      ),
      bodyLarge: TextStyle(color: Color(0xFF224643)),
    ),
  );
}

class PrototypeShell extends StatefulWidget {
  const PrototypeShell({super.key});

  @override
  State<PrototypeShell> createState() => _PrototypeShellState();
}

class _PrototypeShellState extends State<PrototypeShell> {
  int _selectedIndex = 0;
  ScheduleConfig _schedule = ScheduleConfig.demo();
  bool _runActive = true;

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _saveSchedule(ScheduleConfig schedule) {
    setState(() {
      _schedule = schedule;
      _selectedIndex = 0;
    });
  }

  void _toggleRun() {
    setState(() {
      _runActive = !_runActive;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        schedule: _schedule,
        runActive: _runActive,
        onOpenSchedule: () => _selectTab(1),
        onOpenRunDetails: () => _selectTab(2),
        onToggleRun: _toggleRun,
      ),
      ScheduleScreen(initialSchedule: _schedule, onSave: _saveSchedule),
      RunDetailsScreen(schedule: _schedule, runActive: _runActive),
    ];

    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: KeyedSubtree(
            key: ValueKey(_selectedIndex),
            child: screens[_selectedIndex],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            selectedIcon: Icon(Icons.smart_toy),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.schedule_outlined),
            selectedIcon: Icon(Icons.schedule),
            label: 'Schedule',
          ),
          NavigationDestination(
            icon: Icon(Icons.route_outlined),
            selectedIcon: Icon(Icons.route),
            label: 'Run Details',
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.schedule,
    required this.runActive,
    required this.onOpenSchedule,
    required this.onOpenRunDetails,
    required this.onToggleRun,
  });

  final ScheduleConfig schedule;
  final bool runActive;
  final VoidCallback onOpenSchedule;
  final VoidCallback onOpenRunDetails;
  final VoidCallback onToggleRun;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 720;
        final hero = _HeroPanel(
          runActive: runActive,
          onOpenRunDetails: onOpenRunDetails,
        );
        final details = Column(
          children: [
            _StatusCard(
              title: 'Device Dashboard',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _Badge(
                        label: runActive ? 'Simulated route live' : 'Paused',
                        color: runActive
                            ? const Color(0xFF5FAF3D)
                            : const Color(0xFF0F4B47),
                      ),
                      _Badge(
                        label:
                            '${schedule.areaSize.toStringAsFixed(0)} sq m area',
                        color: const Color(0xFF86C754),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    schedule.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${schedule.repeat} • ${schedule.patternLabel} • ${schedule.estimatedMinutes} min',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: onToggleRun,
                          icon: Icon(
                            runActive ? Icons.pause : Icons.play_arrow,
                          ),
                          label: Text(runActive ? 'Pause demo' : 'Resume demo'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onOpenSchedule,
                          icon: const Icon(Icons.tune),
                          label: const Text('Adjust plan'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _StatusCard(
              title: 'Control Navigation',
              child: Row(
                children: [
                  Expanded(
                    child: _MetricTile(
                      label: 'Coverage',
                      value: '${schedule.coveragePercent}%',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricTile(
                      label: 'Area',
                      value: '${schedule.areaSize.toStringAsFixed(0)} sq m',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _MetricTile(
                      label: 'Pattern',
                      value: schedule.patternLabel,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );

        return Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 7, child: hero),
                      const SizedBox(width: 20),
                      Expanded(flex: 6, child: details),
                    ],
                  )
                : Column(
                    children: [
                      hero,
                      const SizedBox(height: 20),
                      details,
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({
    super.key,
    required this.initialSchedule,
    required this.onSave,
  });

  final ScheduleConfig initialSchedule;
  final ValueChanged<ScheduleConfig> onSave;

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _areaController;
  late TimeOfDay _time;
  late String _repeat;
  late String _pattern;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _areaController = TextEditingController();
    _resetForm();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _areaController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ScheduleScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSchedule != widget.initialSchedule) {
      _resetForm();
    }
  }

  void _resetForm() {
    final schedule = widget.initialSchedule;
    _nameController.text = schedule.name;
    _areaController.text = schedule.areaSize.toStringAsFixed(0);
    _time = schedule.time;
    _repeat = schedule.repeat;
    _pattern = schedule.pattern;
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context)
              .copyWith(colorScheme: Theme.of(context).colorScheme),
          child: child!,
        );
      },
    );
    if (picked == null) {
      return;
    }
    setState(() {
      _time = picked;
    });
  }

  void _discard() {
    setState(_resetForm);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Changes discarded.')));
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final schedule = ScheduleConfig(
      name: _nameController.text.trim(),
      time: _time,
      repeat: _repeat,
      areaSize: double.parse(_areaController.text.trim()),
      pattern: _pattern,
    );

    widget.onSave(schedule);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Saved ${schedule.name}.')));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Schedule', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Prototype-only planner. Values drive the in-memory demo state shown on the other tabs.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            TextFormField(
              key: const Key('schedule-name-field'),
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Name is required.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: _pickTime,
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Time',
                  border: OutlineInputBorder(),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(_time.format(context)),
                    const Icon(Icons.access_time),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: ValueKey('schedule-repeat-field-$_repeat'),
              initialValue: _repeat,
              decoration: const InputDecoration(
                labelText: 'Repeat',
                border: OutlineInputBorder(),
              ),
              items: ScheduleConfig.repeatOptions
                  .map(
                    (option) =>
                        DropdownMenuItem(value: option, child: Text(option)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) {
                  return;
                }
                setState(() {
                  _repeat = value;
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('schedule-area-field'),
              controller: _areaController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Area size',
                suffixText: 'sq m',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final parsed = double.tryParse(value?.trim() ?? '');
                if (parsed == null || parsed <= 0) {
                  return 'Area size must be greater than zero.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: ValueKey('schedule-pattern-field-$_pattern'),
              initialValue: _pattern,
              decoration: const InputDecoration(
                labelText: 'Pattern',
                border: OutlineInputBorder(),
              ),
              items: ScheduleConfig.patternOptions.entries
                  .map(
                    (entry) => DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) {
                  return;
                }
                setState(() {
                  _pattern = value;
                });
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    key: const Key('save-schedule-button'),
                    onPressed: _save,
                    child: const Text('Save'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _discard,
                    child: const Text('Discard'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RunDetailsScreen extends StatelessWidget {
  const RunDetailsScreen({
    super.key,
    required this.schedule,
    required this.runActive,
  });

  final ScheduleConfig schedule;
  final bool runActive;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Run Details',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'The route preview and metrics below are simulated from the saved schedule. No live hardware connection is claimed.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          Container(
            height: 280,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0x1A0F4B47)),
            ),
            child: CustomPaint(
              painter: RoutePreviewPainter(
                pattern: schedule.pattern,
                active: runActive,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: 180,
                child: _MetricTile(
                  label: 'Estimated area',
                  value: '${schedule.areaSize.toStringAsFixed(0)} sq m',
                ),
              ),
              SizedBox(
                width: 180,
                child: _MetricTile(
                  label: 'Estimated time',
                  value: '${schedule.estimatedMinutes} min',
                ),
              ),
              SizedBox(
                width: 180,
                child: _MetricTile(
                  label: 'Coverage',
                  value: '${schedule.coveragePercent}%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.runActive, required this.onOpenRunDetails});

  final bool runActive;
  final VoidCallback onOpenRunDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F4B47), Color(0xFF5FAF3D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.smart_toy,
                  size: 42,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              Icon(
                runActive ? Icons.bolt : Icons.pause_circle,
                color: Colors.white,
                size: 34,
              ),
            ],
          ),
          const SizedBox(height: 32),
          const Text(
            'N.Planter',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Robot silhouette, route status, and control navigation for a demo planter dashboard.',
            style: TextStyle(
              fontSize: 16,
              height: 1.4,
              color: Color(0xFFF7F5E8),
            ),
          ),
          const SizedBox(height: 56),
          FilledButton.tonalIcon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFF7F5E8),
              foregroundColor: const Color(0xFF0F2C2A),
            ),
            onPressed: onOpenRunDetails,
            icon: const Icon(Icons.route),
            label: const Text('Open run details'),
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0x140F4B47)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F5E8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontSize: 20),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color.computeLuminance() > 0.5
              ? const Color(0xFF0F2C2A)
              : color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class RoutePreviewPainter extends CustomPainter {
  RoutePreviewPainter({required this.pattern, required this.active});

  final String pattern;
  final bool active;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0x1A0F4B47)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final routePaint = Paint()
      ..color = active ? const Color(0xFF5FAF3D) : const Color(0xFF0F4B47)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fillPaint = Paint()..color = const Color(0xFFF1F9E7);

    final frame = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(20),
    );
    canvas.drawRRect(frame, fillPaint);

    const divisions = 5;
    for (var i = 1; i < divisions; i++) {
      final dx = size.width * i / divisions;
      final dy = size.height * i / divisions;
      canvas.drawLine(Offset(dx, 0), Offset(dx, size.height), gridPaint);
      canvas.drawLine(Offset(0, dy), Offset(size.width, dy), gridPaint);
    }

    final path = Path();
    switch (pattern) {
      case 'perimeter':
        path
          ..moveTo(24, 24)
          ..lineTo(size.width - 24, 24)
          ..lineTo(size.width - 24, size.height - 24)
          ..lineTo(24, size.height - 24)
          ..close();
        break;
      case 'loop':
        path
          ..moveTo(size.width * 0.2, size.height * 0.15)
          ..quadraticBezierTo(
            size.width * 0.8,
            size.height * 0.1,
            size.width * 0.75,
            size.height * 0.45,
          )
          ..quadraticBezierTo(
            size.width * 0.7,
            size.height * 0.8,
            size.width * 0.3,
            size.height * 0.75,
          )
          ..quadraticBezierTo(
            size.width * 0.12,
            size.height * 0.65,
            size.width * 0.2,
            size.height * 0.15,
          );
        break;
      default:
        path.moveTo(24, 28);
        for (var row = 0; row < 6; row++) {
          final y = 28 + (size.height - 56) * row / 5;
          if (row.isEven) {
            path.lineTo(size.width - 24, y);
          } else {
            path.lineTo(24, y);
          }
        }
    }

    canvas.drawPath(path, routePaint);
  }

  @override
  bool shouldRepaint(covariant RoutePreviewPainter oldDelegate) {
    return pattern != oldDelegate.pattern || active != oldDelegate.active;
  }
}

class ScheduleConfig {
  const ScheduleConfig({
    required this.name,
    required this.time,
    required this.repeat,
    required this.areaSize,
    required this.pattern,
  });

  final String name;
  final TimeOfDay time;
  final String repeat;
  final double areaSize;
  final String pattern;

  static const repeatOptions = ['Daily', 'Weekdays', 'Twice a week'];
  static const patternOptions = {
    'zigzag': 'Zigzag',
    'perimeter': 'Perimeter',
    'loop': 'Loop',
  };

  factory ScheduleConfig.demo() {
    return const ScheduleConfig(
      name: 'Morning basil sweep',
      time: TimeOfDay(hour: 7, minute: 30),
      repeat: 'Daily',
      areaSize: 48,
      pattern: 'zigzag',
    );
  }

  String get patternLabel => patternOptions[pattern] ?? pattern;

  int get coveragePercent {
    switch (pattern) {
      case 'perimeter':
        return 68;
      case 'loop':
        return 82;
      default:
        return 91;
    }
  }

  int get estimatedMinutes {
    final multiplier = switch (pattern) {
      'perimeter' => 0.9,
      'loop' => 1.1,
      _ => 1.0,
    };
    return math.max(12, (areaSize * multiplier * 0.7).round());
  }

  @override
  bool operator ==(Object other) {
    return other is ScheduleConfig &&
        other.name == name &&
        other.time == time &&
        other.repeat == repeat &&
        other.areaSize == areaSize &&
        other.pattern == pattern;
  }

  @override
  int get hashCode => Object.hash(name, time, repeat, areaSize, pattern);
}

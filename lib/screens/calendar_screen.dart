import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_provider.dart';
import '../providers/auth_provider.dart' as ap;
import '../providers/calendar_provider.dart';
import '../utils/calendar_format.dart';
import '../models/task.dart';
import '../models/family_member.dart';
import '../widgets/task_card.dart';
import 'task_form_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selectedDay = DateTime.now();

  bool get _isToday {
    final now = DateTime.now();
    return _selectedDay.year == now.year &&
        _selectedDay.month == now.month &&
        _selectedDay.day == now.day;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final auth = context.watch<ap.AuthProvider>();
    final cs = Theme.of(context).colorScheme;

    // Kids only see tasks assigned to themselves
    final memberId = auth.memberId;
    final visibleTasks = (auth.isParent || memberId == null)
        ? provider.tasks
        : provider.tasks.where((t) => t.memberIds.contains(memberId)).toList();

    final recurringTasks = visibleTasks
        .where((t) => t.isRecurring && t.appliesToDate(_selectedDay))
        .toList();

    final oneDayTasks = visibleTasks
        .where((t) => !t.isRecurring && t.appliesToDate(_selectedDay))
        .toList();

    final l = AppLocalizations.of(context)!;
    final loc = Localizations.localeOf(context).languageCode;
    final cal = context.watch<CalendarProvider>().effective(loc);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.appTitle),
      ),
      body: Column(
        children: [
          // ── Compact date navigation bar ──────────────────────────
          Container(
            color: cs.surfaceContainerLow,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => setState(() =>
                      _selectedDay =
                          _selectedDay.subtract(const Duration(days: 1))),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openCalendar(context, provider),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: _isToday
                            ? cs.primaryContainer
                            : cs.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_month_outlined,
                            size: 16,
                            color: _isToday
                                ? cs.onPrimaryContainer
                                : cs.onSurfaceVariant,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _isToday
                                ? '${l.today} — ${fmtMMMd(cal, loc, _selectedDay)}'
                                : fmtEEEMMMdy(cal, loc, _selectedDay),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: _isToday
                                  ? cs.onPrimaryContainer
                                  : cs.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => setState(() =>
                      _selectedDay =
                          _selectedDay.add(const Duration(days: 1))),
                ),
              ],
            ),
          ),
          // ── Member aggregate bar (parents only) ──────────────────
          if (auth.isParent && provider.members.isNotEmpty)
            _MemberAggregateBar(
              members: provider.members,
              tasks: provider.getTasksForDate(_selectedDay),
              date: _selectedDay,
            ),
          // ── Task list ─────────────────────────────────────────────
          Expanded(
            child: ListView(
              children: [
                _Section(
                  title: l.recurringTasks,
                  subtitle: fmtEEEEMMMd(cal, loc, _selectedDay),
                  tasks: recurringTasks,
                  date: _selectedDay,
                  members: provider.members,
                  onToggle: (tid, mid) =>
                      provider.toggleCompletion(tid, mid, date: _selectedDay),
                  onDelete: (tid) => provider.deleteTask(tid),
                  onEdit: (t) => _pushForm(context, task: t),
                  onDuplicate: (t) => _duplicateTask(context, t),
                  onAdd: () =>
                      _pushForm(context, recurrence: RecurrenceType.daily),
                  addLabel: l.addRecurring,
                ),
                _Section(
                  title: l.tasks,
                  subtitle: fmtEEEEMMMd(cal, loc, _selectedDay),
                  tasks: oneDayTasks,
                  date: _selectedDay,
                  members: provider.members,
                  onToggle: (tid, mid) =>
                      provider.toggleCompletion(tid, mid),
                  onDelete: (tid) => provider.deleteTask(tid),
                  onEdit: (t) => _pushForm(context, task: t),
                  onDuplicate: (t) => _duplicateTask(context, t),
                  onAdd: () => _pushForm(context),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: auth.canAddTasks
          ? FloatingActionButton(
              onPressed: () => _pushForm(context),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  void _openCalendar(BuildContext context, AppProvider provider) {
    DateTime focusedDay = _selectedDay;
    CalendarFormat format = CalendarFormat.month;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final loc = Localizations.localeOf(ctx).languageCode;
        final cal = ctx.read<CalendarProvider>().effective(loc);
        return StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Drag handle
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(ctx).colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 8),
                if (cal == CalendarSystem.ethiopian)
                  _EthiopianMonthGrid(
                    selectedDay: _selectedDay,
                    loc: loc,
                    eventLoader: (day) => provider.getTasksForDate(day),
                    onDaySelected: (selected) {
                      setState(() => _selectedDay = selected);
                      Navigator.pop(ctx);
                    },
                  )
                else ...[
                  // Format toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SegmentedButton<CalendarFormat>(
                      segments: [
                        ButtonSegment(
                            value: CalendarFormat.week,
                            label: Text(AppLocalizations.of(ctx)!.week)),
                        ButtonSegment(
                            value: CalendarFormat.month,
                            label: Text(AppLocalizations.of(ctx)!.month)),
                      ],
                      selected: {format},
                      onSelectionChanged: (s) =>
                          setModalState(() => format = s.first),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TableCalendar(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    calendarFormat: format,
                    eventLoader: (day) => provider.getTasksForDate(day),
                    onDaySelected: (selected, focused) {
                      setState(() => _selectedDay = selected);
                      setModalState(() => focusedDay = focused);
                      Navigator.pop(ctx);
                    },
                    onFormatChanged: (f) => setModalState(() => format = f),
                    onPageChanged: (f) => setModalState(() => focusedDay = f),
                    rowHeight: 44,
                    calendarStyle: CalendarStyle(
                      markersMaxCount: 4,
                      markerDecoration: BoxDecoration(
                        color: Theme.of(ctx).colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: Theme.of(ctx).colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      todayDecoration: BoxDecoration(
                        color: Theme.of(ctx).colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      todayTextStyle: TextStyle(
                        color: Theme.of(ctx).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _pushForm(
    BuildContext context, {
    Task? task,
    TaskScope? scope,
    RecurrenceType? recurrence,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TaskFormScreen(
          task: task,
          initialDate: _selectedDay,
          initialScope: scope,
          initialRecurrence: recurrence,
        ),
      ),
    );
  }

  void _duplicateTask(BuildContext context, Task task) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TaskFormScreen(
          duplicateFrom: task,
          initialDate: _selectedDay,
        ),
      ),
    );
  }
}

// ── Section ───────────────────────────────────────────────────────────────

class _Section extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Task> tasks;
  final DateTime date;
  final List members;
  final void Function(String, String) onToggle;
  final void Function(String) onDelete;
  final void Function(Task) onEdit;
  final void Function(Task) onDuplicate;
  final VoidCallback onAdd;
  final String addLabel;

  const _Section({
    required this.title,
    required this.subtitle,
    required this.tasks,
    required this.date,
    required this.members,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
    required this.onDuplicate,
    required this.onAdd,
    this.addLabel = 'Add',
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final canAdd = context.watch<ap.AuthProvider>().canAddTasks;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 4),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: cs.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (canAdd)
                TextButton.icon(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add, size: 16),
                  label: Text(addLabel),
                  style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact),
                ),
            ],
          ),
        ),
        if (tasks.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: Text(
              AppLocalizations.of(context)!.noTasks,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          )
        else
          ...tasks.map(
            (t) => TaskCard(
              task: t,
              members: members.cast(),
              displayCompletions: t.completionsForDate(date),
              date: date,
              onToggle: (mid) => onToggle(t.id, mid),
              onDelete: () => onDelete(t.id),
              onEdit: () => onEdit(t),
              onDuplicate: () => onDuplicate(t),
            ),
          ),
        const Divider(height: 1, indent: 16),
      ],
    );
  }
}

// ── Member aggregate bar ──────────────────────────────────────────────────

class _MemberAggregateBar extends StatelessWidget {
  final List<FamilyMember> members;
  final List<Task> tasks;
  final DateTime date;

  const _MemberAggregateBar({
    required this.members,
    required this.tasks,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Row(
        children: members.map((m) {
          final memberTasks =
              tasks.where((t) => t.memberIds.contains(m.id)).toList();
          final done = memberTasks
              .where((t) => t.completionsForDate(date)[m.id] == true)
              .length;
          final total = memberTasks.length;
          final color = Color(m.colorValue);

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(m.emoji, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 4),
                      Text(
                        total == 0 ? '–' : '$done/$total',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: done == total && total > 0
                              ? const Color(0xFF43A047)
                              : color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: total == 0 ? 0 : done / total,
                      minHeight: 5,
                      backgroundColor: color.withValues(alpha: 0.15),
                      valueColor: AlwaysStoppedAnimation(
                        done == total && total > 0
                            ? const Color(0xFF43A047)
                            : color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Ethiopian month grid ──────────────────────────────────────────────────
// table_calendar paginates by Gregorian month, so an Ethiopian month would
// split across two pages. This grid paginates by Ethiopian month instead:
// each cell maps its Ethiopian day back to the real date for selection,
// today/selected highlighting and task markers. Weekdays are the same real
// days, so the column labels reuse intl (Sunday-first, matching table_calendar).

class _EthiopianMonthGrid extends StatefulWidget {
  final DateTime selectedDay;
  final String loc;
  final List<Task> Function(DateTime) eventLoader;
  final void Function(DateTime) onDaySelected;

  const _EthiopianMonthGrid({
    required this.selectedDay,
    required this.loc,
    required this.eventLoader,
    required this.onDaySelected,
  });

  @override
  State<_EthiopianMonthGrid> createState() => _EthiopianMonthGridState();
}

class _EthiopianMonthGridState extends State<_EthiopianMonthGrid> {
  late EthiopianDate _month; // the shown month; day is unused (always 1)

  @override
  void initState() {
    super.initState();
    final e = toEthiopian(widget.selectedDay);
    _month = EthiopianDate(e.year, e.month, 1);
  }

  void _step(int delta) {
    var y = _month.year;
    var m = _month.month + delta;
    if (m > 13) {
      m = 1;
      y++;
    } else if (m < 1) {
      m = 13;
      y--;
    }
    setState(() => _month = EthiopianDate(y, m, 1));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final loc = widget.loc;
    final firstG = fromEthiopian(_month.year, _month.month, 1);
    final leading = firstG.weekday % 7; // Sun=0 .. Sat=6
    final length = etMonthLength(_month.year, _month.month);
    final weekdays = [
      for (var i = 0; i < 7; i++)
        DateFormat.E(loc).format(DateTime(2024, 1, 7 + i)), // 7 Jan 2024 = Sun
    ];

    final cells = <Widget>[
      for (var i = 0; i < leading; i++) const SizedBox(),
    ];
    for (var d = 1; d <= length; d++) {
      final g = fromEthiopian(_month.year, _month.month, d);
      cells.add(_EtDayCell(
        day: d,
        selected: isSameDay(g, widget.selectedDay),
        today: isSameDay(g, DateTime.now()),
        hasEvents: widget.eventLoader(g).isNotEmpty,
        onTap: () => widget.onDaySelected(g),
      ));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () => _step(-1),
              ),
              Expanded(
                child: Text(
                  etMonthYearLabel(_month.year, _month.month, loc),
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () => _step(1),
              ),
            ],
          ),
          Row(
            children: weekdays
                .map((w) => Expanded(
                      child: Center(
                        child: Text(
                          w,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 4),
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisExtent: 48, // fixed row height, like TableCalendar's rowHeight
            ),
            children: cells,
          ),
        ],
      ),
    );
  }
}

class _EtDayCell extends StatelessWidget {
  final int day;
  final bool selected, today, hasEvents;
  final VoidCallback onTap;

  const _EtDayCell({
    required this.day,
    required this.selected,
    required this.today,
    required this.hasEvents,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = selected
        ? cs.primary
        : today
            ? cs.primaryContainer
            : null;
    final fg = selected
        ? cs.onPrimary
        : today
            ? cs.onPrimaryContainer
            : cs.onSurface;
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              '$day',
              style: TextStyle(
                color: fg,
                fontWeight: (selected || today) ? FontWeight.bold : null,
              ),
            ),
          ),
          SizedBox(
            height: 6,
            child: hasEvents
                ? Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: selected ? cs.onPrimary : cs.primary,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
          ),
        ],
      ),
    );
  }
}

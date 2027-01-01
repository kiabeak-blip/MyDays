import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_provider.dart';
import '../providers/auth_provider.dart' as ap;
import '../providers/calendar_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/theme_provider.dart';
import '../services/firebase_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<ap.AuthProvider>();
    final errorColor = Theme.of(context).colorScheme.error;

    final l = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: ListView(
        children: [
          // ── Account ───────────────────────────────────────────────────
          _SectionHeader(label: l.navSettings),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(l.signedInAs),
            subtitle: Text(auth.user?.email ?? auth.user?.uid ?? '—'),
          ),
          ListTile(
            leading: Icon(auth.isParent
                ? Icons.admin_panel_settings_outlined
                : Icons.child_care_outlined),
            title: Text(l.role),
            subtitle: Text(auth.isParent ? l.parentRole : l.childRole),
          ),

          // ── Family (parents only) ─────────────────────────────────────
          if (auth.isParent) ...[
            _SectionHeader(label: l.familySettings),
            _InviteCodeTile(familyId: auth.familyId!),
            SwitchListTile(
              secondary: const Icon(Icons.add_task_outlined),
              title: Text(l.allowChildAddTasks),
              value: auth.allowChildAddTasks,
              onChanged: (v) => auth.updateAllowChildAddTasks(v),
            ),
          ],

          // ── Appearance ────────────────────────────────────────────────
          _SectionHeader(label: l.appearance),
          const _AppearanceSection(),

          // ── Language ──────────────────────────────────────────────────
          _SectionHeader(label: l.language),
          const _LanguageSection(),

          // ── Calendar ──────────────────────────────────────────────────
          _SectionHeader(label: l.calendar),
          const _CalendarSection(),

          // ── Session ───────────────────────────────────────────────────
          _SectionHeader(label: l.session),
          ListTile(
            leading: Icon(Icons.logout, color: errorColor),
            title: Text(l.signOut, style: TextStyle(color: errorColor)),
            onTap: () => _confirmSignOut(context, auth),
          ),

          // ── Danger zone ───────────────────────────────────────────────
          _SectionHeader(label: l.account),
          ListTile(
            leading: Icon(Icons.delete_forever_outlined, color: errorColor),
            title: Text(l.deleteAccount, style: TextStyle(color: errorColor)),
            subtitle: Text(l.deleteAccountDesc),
            onTap: () => _confirmDeleteAccount(context, auth),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteAccount(
      BuildContext context, ap.AuthProvider auth) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.deleteAccount),
        content: Text(l.deleteAccountConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final err = await auth.deleteAccount();
    if (!context.mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(err),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _confirmSignOut(
      BuildContext context, ap.AuthProvider auth) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final ll = AppLocalizations.of(ctx)!;
        return AlertDialog(
          title: Text(ll.signOut),
          content: Text(ll.signOutConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(ll.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(ll.signOut),
            ),
          ],
        );
      },
    );
    if (confirmed == true && context.mounted) {
      await auth.signOut();
    }
  }
}

// ── Language section ───────────────────────────────────────────────────────

class _LanguageSection extends StatelessWidget {
  const _LanguageSection();

  @override
  Widget build(BuildContext context) {
    final localeProv = context.watch<LocaleProvider>();
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: LocaleProvider.supportedLocales.map((locale) {
          final selected = localeProv.locale.languageCode == locale.languageCode;
          final name = LocaleProvider.languageNames[locale.languageCode] ?? locale.languageCode;
          return GestureDetector(
            onTap: () => localeProv.setLocale(locale),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? cs.primaryContainer : cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? cs.primary : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Text(
                name,
                style: TextStyle(
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  color: selected ? cs.onPrimaryContainer : cs.onSurfaceVariant,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Calendar section ───────────────────────────────────────────────────────

class _CalendarSection extends StatelessWidget {
  const _CalendarSection();

  @override
  Widget build(BuildContext context) {
    final calProv = context.watch<CalendarProvider>();
    final loc = Localizations.localeOf(context).languageCode;
    final current = calProv.effective(loc);
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;

    final options = {
      CalendarSystem.gregorian: l.calendarGregorian,
      CalendarSystem.ethiopian: l.calendarEthiopian,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: options.entries.map((e) {
          final selected = current == e.key;
          return GestureDetector(
            onTap: () => calProv.setSystem(e.key),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? cs.primaryContainer : cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? cs.primary : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Text(
                e.value,
                style: TextStyle(
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  color: selected ? cs.onPrimaryContainer : cs.onSurfaceVariant,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Appearance section ─────────────────────────────────────────────────────

class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection();

  @override
  Widget build(BuildContext context) {
    final themeProv = context.watch<ThemeProvider>();
    final members   = context.watch<AppProvider>().members;
    final cs        = Theme.of(context).colorScheme;
    final l         = AppLocalizations.of(context)!;

    final memberThemes = members
        .map((m) => AppTheme(
              id: 'member_${m.id}',
              name: m.name,
              colorValue: m.colorValue,
              emoji: m.emoji,
            ))
        .toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dark / Light toggle
          Row(
            children: [
              Icon(Icons.light_mode_outlined, size: 18,
                  color: cs.onSurfaceVariant),
              const SizedBox(width: 6),
              Text(l.light, style: TextStyle(color: cs.onSurfaceVariant)),
              Switch(value: themeProv.isDark, onChanged: themeProv.setDark),
              Text(l.dark, style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(width: 6),
              Icon(Icons.dark_mode_outlined, size: 18,
                  color: cs.onSurfaceVariant),
            ],
          ),
          const SizedBox(height: 14),

          // Built-in themes
          Text(l.themes,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: builtinThemes
                .map((t) => _ThemeSwatch(
                      theme: t,
                      selected: themeProv.colorValue == t.colorValue,
                      onTap: () => themeProv.setColor(t.colorValue),
                    ))
                .toList(),
          ),

          // Member-inspired themes
          if (memberThemes.isNotEmpty) ...[
            const SizedBox(height: 18),
            Text(l.familyColours,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: memberThemes
                  .map((t) => _ThemeSwatch(
                        theme: t,
                        selected: themeProv.colorValue == t.colorValue,
                        onTap: () => themeProv.setColor(t.colorValue),
                      ))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _ThemeSwatch extends StatelessWidget {
  final AppTheme theme;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeSwatch({
    required this.theme,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = theme.color;
    return GestureDetector(
      onTap: onTap,
      child: Tooltip(
        message: theme.name,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected
                      ? Theme.of(context).colorScheme.onSurface
                      : Colors.transparent,
                  width: 3,
                ),
                boxShadow: selected
                    ? [BoxShadow(
                        color: color.withValues(alpha: 0.5),
                        blurRadius: 10,
                        spreadRadius: 1,
                      )]
                    : [],
              ),
              child: Center(
                child: theme.emoji != null
                    ? Text(theme.emoji!, style: const TextStyle(fontSize: 24))
                    : selected
                        ? const Icon(Icons.check, color: Colors.white, size: 22)
                        : null,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              theme.name,
              style: TextStyle(
                fontSize: 10,
                color: selected
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight:
                    selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared widgets ─────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

class _InviteCodeTile extends StatelessWidget {
  final String familyId;
  const _InviteCodeTile({required this.familyId});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return StreamBuilder(
      stream: FirebaseService().watchFamily(familyId),
      builder: (context, snap) {
        final code = snap.data?.inviteCode ?? '——————';
        return ListTile(
          leading: const Icon(Icons.qr_code_outlined),
          title: Text(l.inviteCode),
          subtitle: Text(
            code,
            style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 4),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.copy_outlined),
                tooltip: l.copyCode,
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l.inviteCodeCopied)),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.refresh),
                tooltip: l.regenerateCode,
                onPressed: () => _confirmRegenerate(context),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmRegenerate(BuildContext context) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.regenerateCode),
        content: Text(l.regenerateCodeConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.regenerate),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await FirebaseService().replaceInviteCode(familyId);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l.regenerateCodeDone)),
    );
  }
}

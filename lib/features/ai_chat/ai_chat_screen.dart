import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/services/azure_ai_service.dart';
import '../../core/services/directions_service.dart';
import '../../core/services/trip_intent_parser.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ai_orb.dart';
import '../../core/state/auth_store.dart';
import '../../core/state/trips_store.dart';
import '../../data/models/ai_message.dart';
import '../../data/models/trip.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});
  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  final _scroll = ScrollController();
  final List<AiMessage> _messages = [];
  bool _isThinking = false;
  bool _showScrollToBottom = false;
  bool _hasText = false;

  static const _suggestions = [
    _Suggestion('Plan my Tagaytay weekend', LucideIcons.mountain, 'Travel'),
    _Suggestion('Cleanest CR sa SM North?', LucideIcons.sparkles, 'Comfort'),
    _Suggestion('Budget kainan sa Cubao', LucideIcons.utensils, 'Food'),
    _Suggestion('Safe parking near BGC', LucideIcons.parkingCircle, 'Parking'),
    _Suggestion('Avoid traffic to Makati', LucideIcons.zap, 'Routes'),
    _Suggestion('Pet-friendly cafes sa QC', LucideIcons.coffee, 'Discover'),
  ];

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
    _controller.addListener(() {
      final h = _controller.text.trim().isNotEmpty;
      if (h != _hasText) setState(() => _hasText = h);
    });
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final atBottom = _scroll.position.pixels >=
        _scroll.position.maxScrollExtent - 100;
    if (atBottom == _showScrollToBottom) {
      setState(() => _showScrollToBottom = !atBottom);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send(String text) async {
    final t = text.trim();
    if (t.isEmpty || _isThinking) return;

    // Each AI trip-planning message costs one credit. Each user has 2.
    final auth = context.read<AuthStore>();
    if (!auth.isAuthenticated) {
      _showCreditMessage(
        'Sign in to chat with the AI trip planner.',
      );
      return;
    }
    final outcome = await auth.consumeTripPlanCredit();
    if (!mounted) return;
    if (outcome == CreditOutcome.exhausted) {
      _showCreditMessage(
        "You've used all 2 free trip-planning chats. Upgrade to continue.",
      );
      return;
    }
    if (outcome == CreditOutcome.error) {
      _showCreditMessage('Could not reach the credits service. Try again.');
      return;
    }

    setState(() {
      _messages.add(AiMessage(
        role: AiRole.user,
        text: t,
        sentAt: DateTime.now(),
      ));
      _controller.clear();
      _isThinking = true;
    });
    _scrollToBottom();

    final history = _messages
        .map((m) => {
              'role': m.role == AiRole.user ? 'user' : 'assistant',
              'content': m.text,
            })
        .toList();

    final reply = await AzureAiService.instance.chat(history);
    if (!mounted) return;
    final intent = TripIntentParser.parse(userPrompt: t, aiReply: reply);

    setState(() {
      _messages.add(AiMessage(
        role: AiRole.assistant,
        text: reply,
        sentAt: DateTime.now(),
        hasTripPlan: intent.hasTripPlan,
        suggestedTripTitle: intent.title,
        suggestedOrigin: intent.origin,
        suggestedDestination: intent.destination,
      ));
      _isThinking = false;
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _clearChat() {
    setState(() => _messages.clear());
  }

  void _showCreditMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(LucideIcons.alertCircle, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppColors.warning,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _copyMessage(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied to clipboard'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _saveAsTrip(AiMessage msg) {
    final title = msg.suggestedTripTitle ?? 'AI-generated trip';
    final newTrip = Trip(
      id: 't${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      coverEmoji: '🤖',
      origin: const LatLng(14.5995, 120.9842),
      destination: const LatLng(14.1153, 120.9621),
      originLabel: msg.suggestedOrigin ?? 'Current Location',
      destinationLabel: msg.suggestedDestination ?? 'Destination',
      startAt: DateTime.now().add(const Duration(days: 1)),
      status: TripStatus.upcoming,
      mode: TravelMode.drive,
      estimatedCostPhp: 1500,
      stops: const [],
    );
    context.read<TripsStore>().addLocal(newTrip);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(LucideIcons.checkCircle2, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text('Saved "$title"')),
          ],
        ),
        backgroundColor: AppColors.emerald600,
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'View',
          textColor: Colors.white,
          onPressed: () => context.go('/trips'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final isEmpty = _messages.isEmpty;

    return Scaffold(
      backgroundColor: lk.canvas,
      body: Stack(
        children: [
          // Subtle ambient gradient background
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.8),
                    radius: 1.2,
                    colors: [
                      AppColors.emerald100.withValues(alpha: 0.4),
                      lk.canvas,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _buildHeader(lk),
                Expanded(
                  child: isEmpty ? _buildWelcome(lk) : _buildMessages(lk),
                ),
                if (isEmpty || _messages.length <= 1)
                  _buildSuggestionStrip(),
                _buildInputBar(lk),
              ],
            ),
          ),
          // Floating scroll-to-bottom button
          if (_showScrollToBottom && !isEmpty)
            Positioned(
              right: 16,
              bottom: 180,
              child: _ScrollDownFab(onTap: _scrollToBottom)
                  .animate()
                  .fadeIn(duration: 200.ms)
                  .scale(begin: const Offset(0.6, 0.6)),
            ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────── Header
  Widget _buildHeader(LakbayColors lk) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.md),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.7),
            border: Border(
              bottom: BorderSide(color: lk.border.withValues(alpha: 0.5)),
            ),
          ),
          child: Row(
            children: [
              const AiOrb(size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Lakbay AI',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Selector<AuthStore, int>(
                          selector: (_, a) => a.creditsRemaining,
                          builder: (_, credits, _) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              gradient: credits > 0
                                  ? AppColors.brandGradient
                                  : null,
                              color: credits > 0 ? null : AppColors.danger,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              credits > 0 ? '$credits left' : '0 left',
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: _isThinking
                                ? AppColors.warning
                                : AppColors.success,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: (_isThinking
                                        ? AppColors.warning
                                        : AppColors.success)
                                    .withValues(alpha: 0.5),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _isThinking ? 'Thinking...' : 'Online · Taglish-fluent',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: lk.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (_messages.isNotEmpty)
                IconButton(
                  icon: const Icon(LucideIcons.refreshCcw, size: 18),
                  tooltip: 'Clear chat',
                  onPressed: _clearChat,
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────── Welcome
  Widget _buildWelcome(LakbayColors lk) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg, AppSpacing.xl3, AppSpacing.lg, AppSpacing.lg),
      children: [
        Center(
          child: const AiOrb(size: 88)
              .animate(onPlay: (c) => c.repeat())
              .scaleXY(
                begin: 0.95,
                end: 1.05,
                duration: 2200.ms,
                curve: Curves.easeInOut,
              )
              .then()
              .scaleXY(
                begin: 1.05,
                end: 0.95,
                duration: 2200.ms,
                curve: Curves.easeInOut,
              ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const Center(
          child: Text(
            'Kumusta! Ako si Lakbay AI ✨',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Text(
            'Your Filipino-first travel & comfort assistant',
            style: TextStyle(
              fontSize: 14,
              color: lk.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          'Try asking',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: lk.textSecondary,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.55,
          ),
          itemCount: _suggestions.length,
          itemBuilder: (_, i) {
            final s = _suggestions[i];
            return _PromptCard(
              suggestion: s,
              onTap: () => _send(s.text),
            )
                .animate()
                .fadeIn(delay: (60 * i).ms, duration: 400.ms)
                .moveY(begin: 12, end: 0, curve: Curves.easeOutCubic);
          },
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────── Messages
  Widget _buildMessages(LakbayColors lk) {
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.md),
      itemCount: _messages.length + (_isThinking ? 1 : 0),
      itemBuilder: (_, i) {
        if (_isThinking && i == _messages.length) {
          return const _TypingIndicator()
              .animate()
              .fadeIn(duration: 250.ms);
        }
        final msg = _messages[i];
        final prev = i > 0 ? _messages[i - 1] : null;
        final showAvatar = prev == null || prev.role != msg.role;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _MessageBubble(
              message: msg,
              showAvatar: showAvatar,
              onCopy: () => _copyMessage(msg.text),
            ),
            if (msg.role == AiRole.assistant && msg.hasTripPlan)
              Padding(
                padding: const EdgeInsets.only(left: 40, top: 10, bottom: 4),
                child: _TripActionRow(
                  message: msg,
                  onSave: () => _saveAsTrip(msg),
                  onMap: () => context.go('/map'),
                  onDirections: () async {
                    final dest = msg.suggestedDestination;
                    final query = dest != null
                        ? '$dest, Philippines'
                        : msg.suggestedTripTitle ?? 'destination';

                    final messenger = ScaffoldMessenger.of(context);
                    messenger.showSnackBar(const SnackBar(
                      content: Text('Getting your location...'),
                      duration: Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                    ));

                    final result = await DirectionsService.openDirections(
                      destinationName: query,
                    );
                    if (!context.mounted) return;
                    messenger.hideCurrentSnackBar();

                    if (!result.launched) {
                      messenger.showSnackBar(SnackBar(
                        content: Text(result.errorMessage ??
                            'Could not open Google Maps'),
                        backgroundColor: AppColors.danger,
                        behavior: SnackBarBehavior.floating,
                      ));
                    } else if (!result.usedCurrentLocation) {
                      messenger.showSnackBar(const SnackBar(
                        content: Text(
                            'Location denied — using Google Maps\' geolocation'),
                        backgroundColor: AppColors.warning,
                        behavior: SnackBarBehavior.floating,
                      ));
                    }
                  },
                ),
              ),
          ],
        )
            .animate()
            .fadeIn(duration: 280.ms)
            .moveY(begin: 8, end: 0, curve: Curves.easeOutCubic);
      },
    );
  }

  // ───────────────────────────────────────────────────────────── Suggestions
  Widget _buildSuggestionStrip() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        itemCount: _suggestions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final s = _suggestions[i];
          return GestureDetector(
            onTap: () => _send(s.text),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.emerald100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(s.icon, size: 12, color: AppColors.emerald600),
                  const SizedBox(width: 6),
                  Text(
                    s.text,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.emerald600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────── Input
  Widget _buildInputBar(LakbayColors lk) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md + MediaQuery.of(context).viewInsets.bottom + 90,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: lk.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(width: 6),
            IconButton(
              icon: Icon(LucideIcons.plus, color: lk.textSecondary, size: 20),
              onPressed: () {},
              tooltip: 'Attach',
            ),
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                onSubmitted: _send,
                minLines: 1,
                maxLines: 5,
                textInputAction: TextInputAction.send,
                style: const TextStyle(fontSize: 15),
                decoration: InputDecoration(
                  hintText: 'Magtanong sa Lakbay AI...',
                  hintStyle:
                      TextStyle(color: lk.textSecondary, fontSize: 15),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                  isDense: true,
                ),
              ),
            ),
            const SizedBox(width: 6),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (c, a) =>
                  ScaleTransition(scale: a, child: c),
              child: _hasText
                  ? _SendButton(
                      key: const ValueKey('send'),
                      onTap: () => _send(_controller.text),
                    )
                  : _MicButton(key: const ValueKey('mic'), onTap: () {}),
            ),
            const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════ Components

class _Suggestion {
  final String text;
  final IconData icon;
  final String tag;
  const _Suggestion(this.text, this.icon, this.tag);
}

class _PromptCard extends StatelessWidget {
  final _Suggestion suggestion;
  final VoidCallback onTap;
  const _PromptCard({required this.suggestion, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: lk.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.emerald100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(suggestion.icon,
                  size: 16, color: AppColors.emerald600),
            ),
            Text(
              suggestion.text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final AiMessage message;
  final bool showAvatar;
  final VoidCallback onCopy;
  const _MessageBubble({
    required this.message,
    required this.showAvatar,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == AiRole.user;
    final lk = context.lk;
    final time = DateFormat('h:mm a').format(message.sentAt);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser)
            SizedBox(
              width: 32,
              child: showAvatar ? const AiOrb(size: 28) : null,
            ),
          if (!isUser) const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment:
                  isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onLongPress: onCopy,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.78,
                    ),
                    decoration: BoxDecoration(
                      gradient: isUser ? AppColors.brandGradient : null,
                      color: isUser
                          ? null
                          : Theme.of(context).colorScheme.surface,
                      border: isUser ? null : Border.all(color: lk.border),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: Radius.circular(isUser ? 18 : 4),
                        bottomRight: Radius.circular(isUser ? 4 : 18),
                      ),
                      boxShadow: isUser
                          ? [
                              BoxShadow(
                                color: AppColors.emerald600
                                    .withValues(alpha: 0.2),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                    ),
                    child: isUser
                        ? Text(
                            message.text,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14.5,
                              height: 1.45,
                            ),
                          )
                        : MarkdownBody(
                            data: message.text,
                            selectable: true,
                            styleSheet: MarkdownStyleSheet(
                              p: TextStyle(
                                fontSize: 14.5,
                                height: 1.5,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                              strong: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                              em: const TextStyle(fontStyle: FontStyle.italic),
                              listBullet: TextStyle(
                                fontSize: 14.5,
                                color: AppColors.emerald600,
                                fontWeight: FontWeight.w700,
                              ),
                              h1: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w800),
                              h2: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w800),
                              h3: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w700),
                              code: TextStyle(
                                fontSize: 13,
                                fontFamily: 'monospace',
                                backgroundColor: lk.canvas,
                              ),
                              blockquoteDecoration: BoxDecoration(
                                color: AppColors.emerald100
                                    .withValues(alpha: 0.5),
                                border: const Border(
                                  left: BorderSide(
                                      color: AppColors.emerald600, width: 3),
                                ),
                              ),
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    time,
                    style: TextStyle(
                      fontSize: 10.5,
                      color: lk.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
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

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AiOrb(size: 28),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border.all(color: lk.border),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(18),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                _Dot(delay: 0),
                SizedBox(width: 5),
                _Dot(delay: 180),
                SizedBox(width: 5),
                _Dot(delay: 360),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final int delay;
  const _Dot({required this.delay});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: AppColors.emerald600,
        shape: BoxShape.circle,
      ),
    )
        .animate(onPlay: (c) => c.repeat())
        .moveY(begin: 0, end: -4, duration: 450.ms, delay: delay.ms)
        .then()
        .moveY(begin: -4, end: 0, duration: 450.ms);
  }
}

class _SendButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SendButton({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.emerald600.withValues(alpha: 0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(LucideIcons.arrowUp, color: Colors.white, size: 20),
      ),
    );
  }
}

class _MicButton extends StatelessWidget {
  final VoidCallback onTap;
  const _MicButton({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.emerald100,
          shape: BoxShape.circle,
        ),
        child: Icon(LucideIcons.mic, color: AppColors.emerald600, size: 18),
      ),
    );
  }
}

class _ScrollDownFab extends StatelessWidget {
  final VoidCallback onTap;
  const _ScrollDownFab({required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: BoxShape.circle,
          border: Border.all(color: context.lk.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(LucideIcons.arrowDown,
            size: 18, color: context.lk.textSecondary),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────── Trip Action Row

class _TripActionRow extends StatelessWidget {
  final AiMessage message;
  final VoidCallback onSave;
  final VoidCallback onMap;
  final VoidCallback onDirections;

  const _TripActionRow({
    required this.message,
    required this.onSave,
    required this.onMap,
    required this.onDirections,
  });

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final destination = message.suggestedDestination;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.emerald100,
                AppColors.sky300.withValues(alpha: 0.35),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: AppColors.emerald600.withValues(alpha: 0.25)),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  gradient: AppColors.brandGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(LucideIcons.sparkles,
                    color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TRIP PLAN DETECTED',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.emerald600,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      destination != null
                          ? 'Plan a trip to $destination?'
                          : 'Save this as a trip?',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _ActionChip(
              icon: LucideIcons.bookmark,
              label: 'Save as Trip',
              primary: true,
              onTap: onSave,
            ),
            _ActionChip(
              icon: LucideIcons.navigation,
              label: 'Get Directions',
              onTap: onDirections,
            ),
            _ActionChip(
              icon: LucideIcons.map,
              label: 'View on Map',
              onTap: onMap,
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  const _ActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          gradient: primary ? AppColors.brandGradient : null,
          color: primary ? null : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: primary ? null : Border.all(color: lk.border),
          boxShadow: primary
              ? [
                  BoxShadow(
                    color: AppColors.emerald600.withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 14, color: primary ? Colors.white : lk.textSecondary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: primary ? Colors.white : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

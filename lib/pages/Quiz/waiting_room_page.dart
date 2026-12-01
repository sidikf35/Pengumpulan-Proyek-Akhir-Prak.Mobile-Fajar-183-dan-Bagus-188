import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quizrush/widgets/app_header_bar_with_actions.dart';
import '../../helpers/shake_service.dart';

import '../../helpers/format.dart';
import '../../helpers/json.dart';
import '../../helpers/room_roster.dart';
import '../../helpers/room_status_flow.dart';
import '../../models/live_game.dart';
import '../../models/quiz.dart';
import '../../models/room.dart';
import '../../models/room_message.dart';
import '../../services/active_room_persistence_service.dart';
import '../../services/active_room_service.dart';
import '../../services/api/api_client.dart';
import '../../services/profile_settings_service.dart';
import '../../services/quiz_feed.dart';
import '../../services/api/room_service.dart';
import '../../services/api/room_socket.dart';
import '../../services/room_reminder_service.dart';
import '../../services/room_presence_service.dart';
import '../../services/session_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_primary_button.dart';
import '../../widgets/app_snackbar.dart';
import '../../widgets/quiz_waiting.dart';
import '../../widgets/reaction_overlay.dart';
import '../login_redirect.dart';
import 'live_quiz_page.dart';

class WaitingRoomPage extends StatefulWidget {
  final Room room;
  final String roomToken;
  final String loginToken;

  const WaitingRoomPage({
    super.key,
    required this.room,
    required this.roomToken,
    required this.loginToken,
  });

  @override
  State<WaitingRoomPage> createState() => _WaitingRoomPageState();
}

class _WaitingRoomPageState extends State<WaitingRoomPage> {
  static const _cheers = <String>['🔥', '⚡', '🧠', '🎉'];

  static const _minParticipantSlots = 4;
  static const _shakeThreshold = 12.0;
  static const _shakeCooldown = Duration(milliseconds: 1500);

  StreamSubscription<ShakeReading>? _accelerometerSub;
  bool _accelerometerEnabled = false;

  final _players = <String>{};

  RoomSocket? _socket;
  StreamSubscription<RoomMessage>? _messageSub;
  StreamSubscription<RoomSocketStatus>? _statusSub;
  RoomSocketStatus _status = RoomSocketStatus.connecting;
  int _users = 0;
  String _me = '';
  String _myNama = '';

  String _myLabel = '';
  String _roomStatus = '';
  String _hostDisplay = '';
  bool _isOwner = false;
  bool _advancing = false;

  bool _ownershipUnknown = false;

  Quizes? _quiz;

  bool _inGame = false;
  bool _navigatingToLive = false;

  @override
  void initState() {
    super.initState();
    RoomReminderService.instance.onRoomPageOpened();
    RoomPresenceService.instance.setRoomPageOpen(true);
    ActiveRoomService.instance.set(
      widget.room,
      roomToken: widget.roomToken,
      loginToken: widget.loginToken,
    );
    _roomStatus = widget.room.status.isEmpty ? 'waiting' : widget.room.status;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadSensorSettings();
      _connect();
      _persistActiveRoom();
    });
  }

  Future<void> _persistActiveRoom() async {
    try {
      final svc = ActiveRoomPersistenceService.instance;
      await svc.save(widget.room);
    } catch (_) {}
  }

  Future<void> _loadSensorSettings() async {
    try {
      final enabled = await ProfileSettingsService.instance
          .accelerometerEnabled();
      if (!mounted || !enabled) return;
      _accelerometerEnabled = true;
      _startShakeDetection();
    } catch (_) {}
  }

  void _startShakeDetection() {
    _accelerometerSub?.cancel();
    _accelerometerSub = ShakeService.instance
        .shakeEvents(threshold: _shakeThreshold, cooldown: _shakeCooldown)
        .listen(
          (_) {
            if (!_accelerometerEnabled || !mounted) return;
            _sendAutoCheer();
          },
          onError: (_) {
            _accelerometerSub?.cancel();
            _accelerometerSub = null;
          },
          cancelOnError: true,
        );
  }

  void _sendAutoCheer() {
    if (_status != RoomSocketStatus.connected) return;
    final emoji = _cheers[Random().nextInt(_cheers.length)];
    HapticFeedback.mediumImpact();
    final size = MediaQuery.of(context).size;
    ReactionOverlay.show(
      context,
      emoji,
      username: _me.isNotEmpty ? _me : _myLabel,
      x: size.width / 2,
    );
    final socket = _socket;
    if (socket == null) return;
    socket.sendReaction(emoji);
  }

  @override
  void dispose() {
    RoomReminderService.instance.onRoomPageClosed();
    RoomPresenceService.instance.setRoomPageOpen(false);
    _accelerometerSub?.cancel();
    _messageSub?.cancel();
    _statusSub?.cancel();
    if (!_navigatingToLive) {
      _socket?.dispose();
    }
    super.dispose();
  }

  Future<void> _connect() async {
    final user = await SessionService.instance.getUser();
    if (!mounted) return;
    _me = (user?['username'] as String?)?.trim() ?? '';
    _myNama = (user?['nama'] as String?)?.trim() ?? '';
    _myLabel = _myNama.isNotEmpty ? _myNama : _me;
    if (_myLabel.isNotEmpty) _players.add(_myLabel);
    if (!mounted) return;
    setState(() {});

    final socket = RoomSocket(
      roomToken: widget.roomToken,
      loginToken: widget.loginToken,
      name: _myLabel,
    );
    _socket = socket;
    try {
      RoomPresenceService.instance.setActiveSocket(socket, room: widget.room);
    } catch (_) {}
    if (!mounted) return;
    _statusSub = socket.statuses.listen((status) {
      if (!mounted) return;
      setState(() => _status = status);
      if (status == RoomSocketStatus.connected && _ownershipUnknown) {
        _ownershipUnknown = false;
        _checkOwnership();
      }
    });
    _messageSub = socket.messages.listen(_onMessage);
    socket.connect();

    _checkOwnership();
  }

  void _reconnect() {
    final socket = _socket;
    if (socket == null || socket.isConnected) return;
    setState(() => _status = RoomSocketStatus.connecting);
    socket.connect();
  }

  Future<void> _checkOwnership() async {
    final index = await QuizFeed.readCachedMine();
    var mine = index?.quizById(widget.room.quizId);

    if (mine == null) {
      final result = await QuizFeed.syncMine();
      if (!result.needsAuth) {
        mine = result.index?.quizById(widget.room.quizId);
      }
      if (mine == null && result.error != null) _ownershipUnknown = true;
    }

    final any = mine ?? await QuizFeed.readCachedQuizById(widget.room.quizId);

    if (!mounted) return;
    setState(() {
      _isOwner = mine != null || _hostIsSelf(any?.host ?? '');
      _hostDisplay = (any?.host ?? '').trim();
      _quiz = any;
      if (_isOwner) _ownershipUnknown = false;
    });
  }

  bool _hostIsSelf(String host) {
    final trimmed = host.trim();
    if (trimmed.isEmpty) return false;
    final lower = trimmed.toLowerCase();
    if (_myNama.toLowerCase() == lower) return true;
    return _me.toLowerCase() == lower;
  }

  bool _isHost(String name) {
    if (name.isEmpty) return false;
    final isSelf = name == _me || name == _myLabel;
    if (_isOwner && isSelf) return true;
    if (_hostDisplay.isEmpty) return false;
    final lower = _hostDisplay.toLowerCase();
    if (name.toLowerCase() == lower) return true;
    if (isSelf && _myNama.toLowerCase() == lower) return true;
    return false;
  }

  void _onMessage(RoomMessage message) {
    if (!mounted) return;

    if (message.type == 'question' && !_inGame) {
      _goLive(message);
      return;
    }

    setState(() {
      if (message.users > 0) _users = message.users;
      switch (message.type) {
        case 'connected':
          _players
            ..clear()
            ..addAll(RoomRoster.merge(message.names, _myLabel));
        case 'join':
          if (message.from.isNotEmpty) _players.add(message.from);
        case 'leave':
          if (message.from.isNotEmpty) _players.remove(message.from);
        case 'broadcast':
        case 'reaction':
          if (message.from.isNotEmpty) _players.add(message.from);
        case 'error':
          break;
        default:
          break;
      }
    });

    switch (message.type) {
      case 'broadcast':
      case 'reaction':
        final reaction = RoomSocket.parseReaction(message.data);
        if (reaction != null) {
          final sender = _labelOf(message.from);
          ReactionOverlay.show(
            context,
            reaction,
            username: sender.isNotEmpty ? sender : null,
          );
        } else if (message.data != null) {
          AppSnackBar.show(
            context,
            '${_labelOf(message.from)}: ${message.data}',
            duration: const Duration(milliseconds: 1800),
          );
        }
      case 'error':
        AppSnackBar.error(context, 'Server: ${message.data}');
      default:
        break;
    }
  }

  void _goLive(RoomMessage message) {
    final socket = _socket;
    if (socket == null) return;

    final question = LiveQuestion.fromJson(jsonMap(message.data));
    _inGame = true;
    _navigatingToLive = true;

    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => LiveQuizPage(
              room: widget.room,
              socket: socket,
              loginToken: widget.loginToken,
              myUsername: _me,
              myNama: _myNama,
              initialQuestion: question,
              isHost: _isOwner,
            ),
          ),
        )
        .whenComplete(() {
          _navigatingToLive = false;
          if (mounted) setState(() => _inGame = false);
        });
  }

  String _labelOf(String from) {
    if (from.isEmpty) return 'Seseorang';
    if (from == _me || from == _myLabel) return 'Kamu';
    return from;
  }

  Future<void> _copyPin() async {
    final kode = widget.room.kode;
    if (kode.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: kode));
    if (!mounted) return;
    AppSnackBar.success(context, 'PIN ${formatKode(kode)} berhasil disalin!');
  }

  String? get _nextStatus => RoomStatusFlow.next(_roomStatus);

  Future<void> _advanceStatus() async {
    final next = _nextStatus;
    if (next == null || _advancing) return;

    final token = await SessionService.instance.getToken();
    if (!mounted) return;
    if (token == null || token.isEmpty) {
      LoginRedirect.go(context);
      return;
    }

    setState(() => _advancing = true);
    try {
      final updated = await RoomService.instance.updateRoomStatus(
        token: token,
        roomId: widget.room.id,
        status: next,
      );
      if (!mounted) return;
      setState(() {
        _roomStatus = updated.status;
        _advancing = false;
      });

      if (next == 'in-Game') {
        ActiveRoomService.instance.updateRoom(updated);
        AppSnackBar.success(context, 'Kuis dimulai. Sukses untuk semua!');
      } else {
        AppSnackBar.success(context, 'Room berhasil dipublish.');
      }
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await SessionService.instance.clear();
        ActiveRoomService.instance.clear();
        if (!mounted) return;
        LoginRedirect.go(context);
        return;
      }
      if (!mounted) return;
      setState(() => _advancing = false);
      AppSnackBar.error(
        context,
        e.message.isNotEmpty ? e.message : 'Gagal mengubah status room.',
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _advancing = false);
      AppSnackBar.error(context, 'Tidak bisa terhubung ke server. Coba lagi.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(
      context,
    ).clamp(minScaleFactor: 1.0);

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: textScaler),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        appBar: AppHeaderBarWithActions(
          title: 'Ruang Tunggu',
          titleStyle: CreateQuizTextStyles.headerTitle,
          backgroundColor: CreateQuizPageStyles.headerBackground,
          elevation: CreateQuizPageStyles.headerElevation,
          shadowColor: CreateQuizPageStyles.headerShadowColor,
          leading: IconButton(
            tooltip: 'Kembali',
            onPressed: () => Navigator.of(context).pop(false),
            icon: const Icon(Icons.arrow_back),
          ),
        ),
        body: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.space12),
            children: [
              _heroCard(),
              const SizedBox(height: AppSpacing.space8),
              _statsCard(),
              const SizedBox(height: AppSpacing.space8),
              _playersSection(),
              const SizedBox(height: AppSpacing.space6),
              if (_isOwner && _nextStatus != null) ...[
                const SizedBox(height: AppSpacing.space6),
                _startBox(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _heroCard() {
    final questionCount =
        _quiz?.questionCount ?? widget.room.quiz?.totalQuestions ?? 0;
    final totalPoints = _quiz?.score ?? 0;
    final quizTitle = _quiz?.title.trim() ?? '';
    final title = quizTitle.isNotEmpty ? quizTitle : widget.room.displayTitle;

    return QuizWaitingHero(
      title: title,
      pin: widget.room.kode,
      onCopyPin: _copyPin,
      stats: [
        if (questionCount > 0)
          QuizWaitingHeroStat(
            value: '$questionCount',
            icon: Icons.list_alt,
            background: AppColors.heroLime,
            foreground: AppColors.primary,
          ),
        if (totalPoints > 0)
          QuizWaitingHeroStat(
            value: formatPoints(totalPoints),
            icon: Icons.star_rounded,
            background: AppColors.heroPeach,
            foreground: AppColors.primary,
          ),
      ],
    );
  }

  Widget _statsCard() {
    return QuizWaitingStats(
      participantCount: _participantCount,
      statusLabel: RoomStatusFlow.label(_roomStatus),
      connected: _status == RoomSocketStatus.connected,
      onReconnect: _reconnect,
    );
  }

  int get _participantCount =>
      _users > _players.length ? _users : _players.length;

  Widget _playersSection() {
    final players = _players.toList();

    if (players.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(AppSpacing.space8),
        decoration: BoxDecoration(
          color: AppColors.textOnPrimary,
          border: Border.all(
            color: AppColors.primaryBorder.withValues(alpha: 0.4),
          ),
          borderRadius: AppRadius.md,
        ),
        child: Text(
          'Belum ada pemain lain yang terhubung.',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyCaption,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.space8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = (constraints.maxWidth - AppSpacing.space4) / 2;
          final slots = players.length < _minParticipantSlots
              ? _minParticipantSlots - players.length
              : 0;

          return Wrap(
            spacing: AppSpacing.space4,
            runSpacing: AppSpacing.space4,
            children: [
              for (final name in players)
                SizedBox(
                  width: cardWidth,
                  child: QuizWaitingParticipant(
                    name: name,
                    isHost: _isHost(name),
                  ),
                ),
              for (var i = 0; i < slots; i++)
                SizedBox(width: cardWidth, child: const QuizWaitingSlot()),
            ],
          );
        },
      ),
    );
  }

  Widget _startBox() {
    final starting = _roomStatus == 'open';
    final label = starting
        ? 'Mulai Kuis Sekarang ($_participantCount Siap)'
        : RoomStatusFlow.publishMeta(_nextStatus).$1;
    final subtitle = starting
        ? 'Kuis akan otomatis dimulai pada layar semua peserta seketika.'
        : 'Room akan tampil di daftar room dan peserta bisa masuk.';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: AppRadius.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppPrimaryButton(
            label: label,
            icon: starting ? Icons.play_circle_outline : null,
            loading: _advancing,
            loadingLabel: 'Memproses...',
            radius: 12,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.space6),
            onPressed: _advanceStatus,
          ),
          const SizedBox(height: AppSpacing.space3),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: AppFontWeight.regular,
            ),
          ),
        ],
      ),
    );
  }
}

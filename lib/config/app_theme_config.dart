import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppThemeConfig {
  static AppThemeConfig? _instance;
  static AppThemeConfig get instance => _instance ??= AppThemeConfig._();
  
  AppThemeConfig._() {
    _loadDefaultConfig();
  }

  Map<String, dynamic> _config = {};
  bool _isLoaded = false;

  /// Carrega a configuração do arquivo JSON
  Future<void> loadConfig() async {
    try {
      final String configString = await rootBundle.loadString('assets/config/app_theme.json');
      _config = json.decode(configString);
      _isLoaded = true;
      debugPrint('Configuração carregada com sucesso!');
    } catch (e) {
      debugPrint('Erro ao carregar configuração: $e');
      _loadDefaultConfig();
    }
  }

  /// Recarrega a configuração (útil para hot reload)
  Future<void> reloadConfig() async {
    _isLoaded = false;
    await loadConfig();
  }

  /// Carrega configuração padrão em caso de erro
  void _loadDefaultConfig() {
    _config = {
      'colors': {
        'primary': '#075E54',
        'secondary': '#25D366',
        'background': '#FFFFFF',
        'text_primary': '#212121',
        'text_secondary': '#757575',
      },
      'icons': {
        'app_logo': 'chat',
        'search': 'search',
        'more_options': 'more_vert',
        'new_chat': 'chat',
      },
    };
    _isLoaded = true;
  }

  /// Converte string hex para Color
  Color hexToColor(String hex) {
    final hexCode = hex.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }

  /// Converte string de peso da fonte para FontWeight
  FontWeight stringToFontWeight(String weight) {
    switch (weight.toLowerCase()) {
      case 'bold':
        return FontWeight.bold;
      case 'w600':
        return FontWeight.w600;
      case 'w500':
        return FontWeight.w500;
      case 'w400':
        return FontWeight.w400;
      case 'normal':
        return FontWeight.normal;
      default:
        return FontWeight.normal;
    }
  }

  // ========== CORES ==========
  
  /// Cor primária do app
  Color get primaryColor => hexToColor(_config['colors']['primary'] ?? '#075E54');
  
  /// Cor primária escura
  Color get primaryDarkColor => hexToColor(_config['colors']['primary_dark'] ?? '#054A42');
  
  /// Cor secundária do app
  Color get secondaryColor => hexToColor(_config['colors']['secondary'] ?? '#25D366');
  
  /// Cor secundária escura
  Color get secondaryDarkColor => hexToColor(_config['colors']['secondary_dark'] ?? '#1DA851');
  
  /// Cor de fundo
  Color get backgroundColor => hexToColor(_config['colors']['background'] ?? '#FFFFFF');
  
  /// Cor de superfície
  Color get surfaceColor => hexToColor(_config['colors']['surface'] ?? '#F5F5F5');
  
  /// Cor de erro
  Color get errorColor => hexToColor(_config['colors']['error'] ?? '#FF5252');
  
  /// Cor de aviso
  Color get warningColor => hexToColor(_config['colors']['warning'] ?? '#FF9800');
  
  /// Cor de sucesso
  Color get successColor => hexToColor(_config['colors']['success'] ?? '#4CAF50');
  
  /// Cor do texto primário
  Color get textPrimaryColor => hexToColor(_config['colors']['text_primary'] ?? '#212121');
  
  /// Cor do texto secundário
  Color get textSecondaryColor => hexToColor(_config['colors']['text_secondary'] ?? '#757575');
  
  /// Cor do texto de dica
  Color get textHintColor => hexToColor(_config['colors']['text_hint'] ?? '#BDBDBD');
  
  /// Cor do divisor
  Color get dividerColor => hexToColor(_config['colors']['divider'] ?? '#E0E0E0');
  
  /// Cor do badge de não lido
  Color get unreadBadgeColor => hexToColor(_config['colors']['unread_badge'] ?? '#25D366');
  
  /// Cor do status online
  Color get onlineStatusColor => hexToColor(_config['colors']['online_status'] ?? '#4CAF50');
  
  /// Cor do indicador de digitação
  Color get typingIndicatorColor => hexToColor(_config['colors']['typing_indicator'] ?? '#25D366');

  // ========== ÍCONES ==========
  
  /// Ícone do logo do app
  IconData get appLogoIcon => _getIconData(_config['icons']['app_logo'] ?? 'chat');
  
  /// Ícone de busca
  IconData get searchIcon => _getIconData(_config['icons']['search'] ?? 'search');
  
  /// Ícone de mais opções
  IconData get moreOptionsIcon => _getIconData(_config['icons']['more_options'] ?? 'more_vert');
  
  /// Ícone de novo chat
  IconData get newChatIcon => _getIconData(_config['icons']['new_chat'] ?? 'chat');
  
  /// Ícone de câmera
  IconData get cameraIcon => _getIconData(_config['icons']['camera'] ?? 'camera_alt');
  
  /// Ícone de anexar
  IconData get attachIcon => _getIconData(_config['icons']['attach'] ?? 'attach_file');
  
  /// Ícone de enviar
  IconData get sendIcon => _getIconData(_config['icons']['send'] ?? 'send');
  
  /// Ícone de voltar
  IconData get backIcon => _getIconData(_config['icons']['back'] ?? 'arrow_back');
  
  /// Ícone de chamada
  IconData get callIcon => _getIconData(_config['icons']['call'] ?? 'call');
  
  /// Ícone de chamada de vídeo
  IconData get videoCallIcon => _getIconData(_config['icons']['video_call'] ?? 'videocam');
  
  /// Ícone de informações
  IconData get infoIcon => _getIconData(_config['icons']['info'] ?? 'info');
  
  /// Ícone de editar
  IconData get editIcon => _getIconData(_config['icons']['edit'] ?? 'edit');
  
  /// Ícone de deletar
  IconData get deleteIcon => _getIconData(_config['icons']['delete'] ?? 'delete');
  
  /// Ícone de bloquear
  IconData get blockIcon => _getIconData(_config['icons']['block'] ?? 'block');
  
  /// Ícone de estrela
  IconData get starIcon => _getIconData(_config['icons']['star'] ?? 'star');
  
  /// Ícone de estrela vazia
  IconData get starBorderIcon => _getIconData(_config['icons']['star_border'] ?? 'star_border');
  
  /// Ícone de silenciar
  IconData get muteIcon => _getIconData(_config['icons']['mute'] ?? 'volume_off');
  
  /// Ícone de ativar som
  IconData get unmuteIcon => _getIconData(_config['icons']['unmute'] ?? 'volume_up');
  
  /// Ícone de arquivar
  IconData get archiveIcon => _getIconData(_config['icons']['archive'] ?? 'archive');
  
  /// Ícone de desarquivar
  IconData get unarchiveIcon => _getIconData(_config['icons']['unarchive'] ?? 'unarchive');

  /// Converte string para IconData
  IconData _getIconData(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'chat':
        return Icons.chat;
      case 'search':
        return Icons.search;
      case 'more_vert':
        return Icons.more_vert;
      case 'camera_alt':
        return Icons.camera_alt;
      case 'attach_file':
        return Icons.attach_file;
      case 'send':
        return Icons.send;
      case 'arrow_back':
        return Icons.arrow_back;
      case 'call':
        return Icons.call;
      case 'videocam':
        return Icons.videocam;
      case 'info':
        return Icons.info;
      case 'edit':
        return Icons.edit;
      case 'delete':
        return Icons.delete;
      case 'block':
        return Icons.block;
      case 'star':
        return Icons.star;
      case 'star_border':
        return Icons.star_border;
      case 'volume_off':
        return Icons.volume_off;
      case 'volume_up':
        return Icons.volume_up;
      case 'archive':
        return Icons.archive;
      case 'unarchive':
        return Icons.unarchive;
      default:
        return Icons.help_outline;
    }
  }

  // ========== LOGOS ==========
  
  /// Configuração do logo da splash screen
  Map<String, dynamic> get splashLogoConfig => _config['logos']['splash_logo'] ?? {};
  
  /// Configuração do logo da app bar
  Map<String, dynamic> get appBarLogoConfig => _config['logos']['app_bar_logo'] ?? {};

  // ========== TIPOGRAFIA ==========
  
  /// Estilo do título do app
  TextStyle get appTitleStyle {
    final config = _config['typography']['app_title'] ?? {};
    return TextStyle(
      fontSize: (config['font_size'] ?? 36).toDouble(),
      fontWeight: stringToFontWeight(config['font_weight'] ?? 'bold'),
      letterSpacing: (config['letter_spacing'] ?? 1.2).toDouble(),
    );
  }
  
  /// Estilo do subtítulo do app
  TextStyle get appSubtitleStyle {
    final config = _config['typography']['app_subtitle'] ?? {};
    return TextStyle(
      fontSize: (config['font_size'] ?? 18).toDouble(),
      fontWeight: stringToFontWeight(config['font_weight'] ?? 'normal'),
      letterSpacing: (config['letter_spacing'] ?? 1.5).toDouble(),
    );
  }
  
  /// Estilo do nome do contato
  TextStyle get contactNameStyle {
    final config = _config['typography']['contact_name'] ?? {};
    return TextStyle(
      fontSize: (config['font_size'] ?? 16).toDouble(),
      fontWeight: stringToFontWeight(config['font_weight'] ?? 'w600'),
    );
  }
  
  /// Estilo da última mensagem
  TextStyle get lastMessageStyle {
    final config = _config['typography']['last_message'] ?? {};
    return TextStyle(
      fontSize: (config['font_size'] ?? 14).toDouble(),
      fontWeight: stringToFontWeight(config['font_weight'] ?? 'normal'),
    );
  }
  
  /// Estilo do horário da mensagem
  TextStyle get messageTimeStyle {
    final config = _config['typography']['message_time'] ?? {};
    return TextStyle(
      fontSize: (config['font_size'] ?? 12).toDouble(),
      fontWeight: stringToFontWeight(config['font_weight'] ?? 'normal'),
    );
  }
  
  /// Estilo da contagem de não lidos
  TextStyle get unreadCountStyle {
    final config = _config['typography']['unread_count'] ?? {};
    return TextStyle(
      fontSize: (config['font_size'] ?? 10).toDouble(),
      fontWeight: stringToFontWeight(config['font_weight'] ?? 'bold'),
    );
  }

  // ========== ESPAÇAMENTO ==========
  
  /// Espaçamento pequeno
  double get smallSpacing => (_config['spacing']['small'] ?? 8).toDouble();
  
  /// Espaçamento médio
  double get mediumSpacing => (_config['spacing']['medium'] ?? 16).toDouble();
  
  /// Espaçamento grande
  double get largeSpacing => (_config['spacing']['large'] ?? 24).toDouble();
  
  /// Espaçamento extra grande
  double get extraLargeSpacing => (_config['spacing']['extra_large'] ?? 32).toDouble();

  // ========== BORDER RADIUS ==========
  
  /// Border radius pequeno
  double get smallBorderRadius => (_config['border_radius']['small'] ?? 4).toDouble();
  
  /// Border radius médio
  double get mediumBorderRadius => (_config['border_radius']['medium'] ?? 8).toDouble();
  
  /// Border radius grande
  double get largeBorderRadius => (_config['border_radius']['large'] ?? 16).toDouble();
  
  /// Border radius extra grande
  double get extraLargeBorderRadius => (_config['border_radius']['extra_large'] ?? 30).toDouble();

  // ========== TEMA COMPLETO ==========
  
  /// Retorna o tema completo do MaterialApp
  ThemeData get themeData {
    return ThemeData(
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        secondary: secondaryColor,
        error: errorColor,
        background: backgroundColor,
        surface: surfaceColor,
      ),
      textTheme: TextTheme(
        headlineLarge: appTitleStyle,
        headlineMedium: appSubtitleStyle,
        bodyLarge: contactNameStyle,
        bodyMedium: lastMessageStyle,
        bodySmall: messageTimeStyle,
        labelSmall: unreadCountStyle,
      ),
      useMaterial3: true,
    );
  }
}

# Sistema de Customização de Tema

Este projeto implementa um sistema flexível de customização de cores, ícones e logos através de um arquivo JSON.

## Como Funciona

O sistema carrega automaticamente as configurações do arquivo `assets/config/app_theme.json` na inicialização do app. Todas as cores, ícones, tipografia e espaçamentos são configuráveis através deste arquivo.

## Estrutura do Arquivo de Configuração

### 1. Cores (`colors`)
Define todas as cores utilizadas no app:

```json
{
  "colors": {
    "primary": "#075E54",           // Cor primária do app
    "primary_dark": "#054A42",      // Cor primária escura
    "secondary": "#25D366",         // Cor secundária
    "secondary_dark": "#1DA851",    // Cor secundária escura
    "background": "#FFFFFF",        // Cor de fundo
    "surface": "#F5F5F5",           // Cor de superfície
    "error": "#FF5252",             // Cor de erro
    "warning": "#FF9800",           // Cor de aviso
    "success": "#4CAF50",           // Cor de sucesso
    "text_primary": "#212121",      // Cor do texto primário
    "text_secondary": "#757575",    // Cor do texto secundário
    "text_hint": "#BDBDBD",         // Cor do texto de dica
    "divider": "#E0E0E0",           // Cor do divisor
    "unread_badge": "#25D366",      // Cor do badge de não lido
    "online_status": "#4CAF50",     // Cor do status online
    "typing_indicator": "#25D366"   // Cor do indicador de digitação
  }
}
```

### 2. Ícones (`icons`)
Mapeia os ícones utilizados no app:

```json
{
  "icons": {
    "app_logo": "chat",             // Ícone do logo principal
    "search": "search",             // Ícone de busca
    "more_options": "more_vert",    // Ícone de mais opções
    "new_chat": "chat",             // Ícone de novo chat
    "camera": "camera_alt",         // Ícone de câmera
    "attach": "attach_file",        // Ícone de anexar
    "send": "send",                 // Ícone de enviar
    "back": "arrow_back",           // Ícone de voltar
    "call": "call",                 // Ícone de chamada
    "video_call": "videocam",       // Ícone de chamada de vídeo
    "info": "info",                 // Ícone de informações
    "edit": "edit",                 // Ícone de editar
    "delete": "delete",             // Ícone de deletar
    "block": "block",               // Ícone de bloquear
    "star": "star",                 // Ícone de estrela
    "star_border": "star_border",   // Ícone de estrela vazia
    "mute": "volume_off",           // Ícone de silenciar
    "unmute": "volume_up",          // Ícone de ativar som
    "archive": "archive",           // Ícone de arquivar
    "unarchive": "unarchive"        // Ícone de desarquivar
  }
}
```

**Ícones Disponíveis:**
- chat, search, more_vert, camera_alt, attach_file, send
- arrow_back, call, videocam, info, edit, delete, block
- star, star_border, volume_off, volume_up, archive, unarchive
- add, help_outline (padrão para ícones não encontrados)

### 3. Logos (`logos`)
Configura os logos do app:

```json
{
  "logos": {
    "splash_logo": {
      "type": "icon",               // Tipo: "icon" ou "text"
      "icon": "chat",               // Ícone (se type = "icon")
      "size": 80,                   // Tamanho do ícone
      "color": "#075E54",           // Cor do ícone
      "background_color": "#FFFFFF", // Cor de fundo
      "border_radius": 30           // Border radius
    },
    "app_bar_logo": {
      "type": "text",               // Tipo: "icon" ou "text"
      "text": "WhatsApp",           // Texto (se type = "text")
      "font_size": 22,              // Tamanho da fonte
      "font_weight": "w600",        // Peso da fonte
      "color": "#FFFFFF"            // Cor do texto
    }
  }
}
```

### 4. Tipografia (`typography`)
Define os estilos de texto:

```json
{
  "typography": {
    "app_title": {
      "font_size": 36,              // Tamanho da fonte
      "font_weight": "bold",        // Peso da fonte
      "letter_spacing": 1.2         // Espaçamento entre letras
    },
    "app_subtitle": {
      "font_size": 18,
      "font_weight": "normal",
      "letter_spacing": 1.5
    },
    "contact_name": {
      "font_size": 16,
      "font_weight": "w600"
    },
    "last_message": {
      "font_size": 14,
      "font_weight": "normal"
    },
    "message_time": {
      "font_size": 12,
      "font_weight": "normal"
    },
    "unread_count": {
      "font_size": 10,
      "font_weight": "bold"
    }
  }
}
```

**Pesos de Fonte Disponíveis:**
- normal, w400, w500, w600, bold

### 5. Espaçamento (`spacing`)
Define os espaçamentos padrão:

```json
{
  "spacing": {
    "small": 8,                     // Espaçamento pequeno
    "medium": 16,                   // Espaçamento médio
    "large": 24,                    // Espaçamento grande
    "extra_large": 32               // Espaçamento extra grande
  }
}
```

### 6. Border Radius (`border_radius`)
Define os raios de borda:

```json
{
  "border_radius": {
    "small": 4,                     // Border radius pequeno
    "medium": 8,                    // Border radius médio
    "large": 16,                    // Border radius grande
    "extra_large": 30               // Border radius extra grande
  }
}
```

## Como Personalizar

### 1. Alterar Cores
Para mudar as cores do app, edite o arquivo `assets/config/app_theme.json`:

```json
{
  "colors": {
    "primary": "#FF6B35",           // Nova cor primária laranja
    "secondary": "#F7931E",         // Nova cor secundária
    "unread_badge": "#F7931E"       // Badge de não lido
  }
}
```

### 2. Alterar Ícones
Para trocar os ícones:

```json
{
  "icons": {
    "app_logo": "send",             // Troca o logo principal
    "new_chat": "add",              // Troca o ícone de novo chat
    "search": "find_in_page"        // Troca o ícone de busca
  }
}
```

### 3. Alterar Tipografia
Para ajustar os estilos de texto:

```json
{
  "typography": {
    "app_title": {
      "font_size": 42,              // Título maior
      "font_weight": "w700",        // Mais negrito
      "letter_spacing": 0.8         // Menos espaçamento
    }
  }
}
```

### 4. Exemplo Completo - Tema Telegram
Veja o arquivo `assets/config/app_theme_example.json` para um exemplo completo de tema personalizado estilo Telegram.

## Como Usar no Código

O sistema é acessado através da classe `AppThemeConfig`:

```dart
final themeConfig = AppThemeConfig.instance;

// Cores
Color primaryColor = themeConfig.primaryColor;
Color secondaryColor = themeConfig.secondaryColor;

// Ícones
IconData logoIcon = themeConfig.appLogoIcon;
IconData searchIcon = themeConfig.searchIcon;

// Tipografia
TextStyle titleStyle = themeConfig.appTitleStyle;
TextStyle contactStyle = themeConfig.contactNameStyle;

// Espaçamento
double spacing = themeConfig.mediumSpacing;
double borderRadius = themeConfig.largeBorderRadius;
```

## Recarregar Configuração

Para recarregar a configuração (útil durante desenvolvimento):

```dart
await AppThemeConfig.instance.loadConfig();
```

## Fallback e Valores Padrão

O sistema possui valores padrão para todos os campos. Se um campo não estiver presente no JSON ou houver erro no carregamento, os valores padrão serão utilizados automaticamente.

## Estrutura de Arquivos

```
assets/
  config/
    app_theme.json              # Configuração principal
    app_theme_example.json      # Exemplo de tema personalizado

lib/
  config/
    app_theme_config.dart       # Classe de configuração
```

## Benefícios

1. **Customização Fácil**: Alterações visuais sem modificar código
2. **Temas Múltiplos**: Suporte a diferentes temas
3. **Manutenção Simples**: Centralização de todas as configurações visuais
4. **Fallback Seguro**: Valores padrão em caso de erro
5. **Performance**: Carregamento único na inicialização
6. **Flexibilidade**: Suporte a cores, ícones, tipografia e espaçamento

## Próximos Passos

- Implementar suporte a imagens customizadas
- Adicionar animações configuráveis
- Criar interface para troca de temas em tempo real
- Suporte a temas escuros/claros

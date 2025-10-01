# 📱 Como Executar o App no iPhone

## Passo 1: Instalar/Configurar o Flutter

### Se você NÃO tem o Flutter instalado:

1. Baixe o Flutter SDK:
   ```bash
   cd ~/development
   git clone https://github.com/flutter/flutter.git -b stable
   ```

2. Adicione o Flutter ao PATH editando `~/.zshrc`:
   ```bash
   export PATH="$PATH:$HOME/development/flutter/bin"
   ```

3. Recarregue o terminal:
   ```bash
   source ~/.zshrc
   ```

### Se você JÁ tem o Flutter instalado em outro local:

1. Encontre onde está instalado:
   ```bash
   mdfind flutter | grep "flutter/bin/flutter$"
   ```

2. Adicione ao PATH no `~/.zshrc`:
   ```bash
   export PATH="$PATH:/caminho/para/flutter/bin"
   ```

## Passo 2: Verificar Dependências

Execute o Flutter Doctor para ver o que falta:
```bash
flutter doctor
```

### Requisitos para iOS:
- ✅ Xcode instalado (via App Store)
- ✅ CocoaPods instalado
- ✅ Aceitar licenças do Xcode

### Instalar CocoaPods (se necessário):
```bash
sudo gem install cocoapods
```

### Aceitar licenças do Xcode:
```bash
sudo xcodebuild -license accept
```

## Passo 3: Gerar Plataformas Nativas (iOS/Android)

Como o projeto foi criado manualmente, você precisa gerar as pastas nativas:

```bash
cd /Users/guilhermedealmeidafreitas/desenv/mobile/whats-app-clone
flutter create --platforms=ios,android .
```

Isso criará as pastas `ios/` e `android/` sem sobrescrever seus arquivos Dart.

## Passo 4: Instalar Dependências

```bash
flutter pub get
cd ios
pod install
cd ..
```

## Passo 5: Conectar seu iPhone

1. **Conecte o iPhone via cabo USB ao Mac**

2. **No iPhone:**
   - Vá em `Ajustes > Geral > VPN e Gerenciamento de Dispositivos`
   - Confie no computador quando solicitado

3. **Habilite o Modo Desenvolvedor:**
   - Vá em `Ajustes > Privacidade e Segurança > Modo Desenvolvedor`
   - Ative o Modo Desenvolvedor
   - O iPhone irá reiniciar

## Passo 6: Verificar se o iPhone foi Reconhecido

```bash
flutter devices
```

Você deverá ver seu iPhone na lista de dispositivos.

## Passo 7: Executar no iPhone

### Opção 1: Via Terminal
```bash
flutter run
```

O Flutter irá detectar seu iPhone e perguntar se quer executar nele.

### Opção 2: Especificar o Dispositivo
```bash
# Liste os dispositivos
flutter devices

# Execute no dispositivo específico (use o ID do seu iPhone)
flutter run -d 00008030-XXXXXXXXXXXXXXXX
```

## 🔧 Possíveis Problemas e Soluções

### Erro: "iOS development requires Xcode"
- Instale o Xcode pela App Store
- Abra o Xcode pelo menos uma vez para instalar componentes adicionais

### Erro: "Could not find an option named 'platforms'"
- Atualize seu Flutter: `flutter upgrade`

### Erro: "Code signing required"
No Xcode:
1. Abra `ios/Runner.xcworkspace`
2. Selecione o projeto "Runner"
3. Vá em "Signing & Capabilities"
4. Marque "Automatically manage signing"
5. Adicione sua Apple ID em "Team"

### Erro: "Development team not found"
1. Abra o Xcode
2. Vá em `Xcode > Preferences > Accounts`
3. Adicione sua Apple ID (pode ser gratuita)
4. Use essa conta no projeto

### Erro: "Trust this computer"
- Desbloqueie seu iPhone
- Uma mensagem aparecerá perguntando se você confia no computador
- Clique em "Confiar"

## 🎯 Resumo Rápido

```bash
# 1. Adicionar Flutter ao PATH (se necessário)
export PATH="$PATH:$HOME/development/flutter/bin"

# 2. Verificar instalação
flutter doctor

# 3. Gerar plataformas iOS/Android
cd /Users/guilhermedealmeidafreitas/desenv/mobile/whats-app-clone
flutter create --platforms=ios,android .

# 4. Instalar dependências
flutter pub get

# 5. Conectar iPhone e executar
flutter run
```

## 📝 Notas Importantes

- **Conta Apple:** Você NÃO precisa pagar $99/ano para testar no seu próprio iPhone
- **Certificate:** O Xcode gerará automaticamente um certificado de desenvolvimento gratuito
- **Validade:** Apps instalados via desenvolvimento gratuito expiram após 7 dias
- **Primeira vez:** O processo de assinatura pode demorar alguns minutos na primeira vez

## 🚀 Pronto!

Depois de seguir esses passos, o app estará rodando no seu iPhone e você verá a splash screen por 3 segundos seguida da lista de contatos do WhatsApp Clone!



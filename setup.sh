#!/bin/bash

# Script para configurar o projeto Flutter para executar no iPhone

echo "🚀 Configurando WhatsApp Clone para iPhone..."
echo ""

# Verificar se o Flutter está instalado
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter não encontrado no PATH"
    echo ""
    echo "Por favor, instale o Flutter ou adicione ao PATH:"
    echo "  export PATH=\"\$PATH:\$HOME/development/flutter/bin\""
    echo ""
    echo "Visite: https://docs.flutter.dev/get-started/install/macos"
    exit 1
fi

echo "✅ Flutter encontrado: $(flutter --version | head -1)"
echo ""

# Executar flutter doctor
echo "📋 Verificando dependências..."
flutter doctor
echo ""

# Perguntar se deve continuar
read -p "Deseja continuar com a configuração? (s/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[SsYy]$ ]]; then
    echo "❌ Configuração cancelada"
    exit 0
fi

# Gerar plataformas nativas
echo ""
echo "📦 Gerando plataformas iOS e Android..."
flutter create --platforms=ios,android .

# Instalar dependências
echo ""
echo "📥 Instalando dependências..."
flutter pub get

# Instalar CocoaPods (iOS)
if [ -d "ios" ]; then
    echo ""
    echo "🍎 Configurando iOS (CocoaPods)..."
    cd ios
    pod install
    cd ..
fi

echo ""
echo "✅ Configuração concluída!"
echo ""
echo "📱 Para executar no iPhone:"
echo "  1. Conecte seu iPhone via USB"
echo "  2. Habilite o Modo Desenvolvedor no iPhone"
echo "  3. Execute: flutter run"
echo ""
echo "📖 Leia EXECUTAR_NO_IPHONE.md para instruções detalhadas"



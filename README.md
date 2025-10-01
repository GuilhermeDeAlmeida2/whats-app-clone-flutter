# WhatsApp Clone

Um clone do WhatsApp desenvolvido em Flutter.

## Características Implementadas

- ✅ Splash Screen (3 segundos)
- ✅ Lista de Contatos com 10 contatos mockados
- ✅ Interface moderna inspirada no WhatsApp
- ✅ Cores temáticas do WhatsApp

## Como Executar

### Configuração Rápida (Automática)
```bash
./setup.sh
```

### Configuração Manual
1. Certifique-se de ter o Flutter instalado e configurado no PATH
2. Gere as plataformas nativas: `flutter create --platforms=ios,android .`
3. Instale as dependências: `flutter pub get`
4. Conecte seu iPhone via USB e execute: `flutter run`

### Executar no iPhone
📱 **Veja o guia completo em [EXECUTAR_NO_IPHONE.md](./EXECUTAR_NO_IPHONE.md)**

### Executar no Simulador iOS
```bash
open -a Simulator
flutter run
```

### Executar no Android
```bash
flutter run
```

## Estrutura do Projeto

```
lib/
├── main.dart                          # Ponto de entrada do app
├── models/
│   └── contact.dart                   # Modelo de dados do contato
└── screens/
    ├── splash_screen.dart             # Tela de splash
    └── contacts_list_screen.dart      # Tela de lista de contatos
```

## Próximos Passos

- Implementar tela de chat individual
- Adicionar funcionalidade de busca
- Implementar envio de mensagens
- Adicionar suporte a imagens/vídeos


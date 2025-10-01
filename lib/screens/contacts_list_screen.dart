import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../config/app_theme_config.dart';

class ContactsListScreen extends StatelessWidget {
  const ContactsListScreen({super.key});

  // Lista mockada de 10 contatos
  List<Contact> _getMockContacts() {
    return [
      Contact(
        id: '1',
        name: 'Maria Silva',
        phoneNumber: '+55 11 98765-4321',
        lastMessage: 'Oi, tudo bem?',
        lastMessageTime: '10:30',
        unreadCount: 2,
        avatarColor: Colors.purple,
      ),
      Contact(
        id: '2',
        name: 'João Santos',
        phoneNumber: '+55 11 98765-4322',
        lastMessage: 'Vamos marcar aquele almoço?',
        lastMessageTime: '09:15',
        unreadCount: 0,
        avatarColor: Colors.blue,
      ),
      Contact(
        id: '3',
        name: 'Ana Costa',
        phoneNumber: '+55 11 98765-4323',
        lastMessage: 'Perfeito! 👍',
        lastMessageTime: 'Ontem',
        unreadCount: 1,
        avatarColor: Colors.pink,
      ),
      Contact(
        id: '4',
        name: 'Pedro Oliveira',
        phoneNumber: '+55 11 98765-4324',
        lastMessage: 'Você viu o jogo de ontem?',
        lastMessageTime: 'Ontem',
        unreadCount: 0,
        avatarColor: Colors.orange,
      ),
      Contact(
        id: '5',
        name: 'Carla Mendes',
        phoneNumber: '+55 11 98765-4325',
        lastMessage: 'Obrigada pela ajuda!',
        lastMessageTime: '25/09',
        unreadCount: 0,
        avatarColor: Colors.teal,
      ),
      Contact(
        id: '6',
        name: 'Lucas Ferreira',
        phoneNumber: '+55 11 98765-4326',
        lastMessage: 'Estou chegando',
        lastMessageTime: '24/09',
        unreadCount: 3,
        avatarColor: Colors.indigo,
      ),
      Contact(
        id: '7',
        name: 'Juliana Alves',
        phoneNumber: '+55 11 98765-4327',
        lastMessage: 'Até amanhã!',
        lastMessageTime: '23/09',
        unreadCount: 0,
        avatarColor: Colors.deepPurple,
      ),
      Contact(
        id: '8',
        name: 'Roberto Lima',
        phoneNumber: '+55 11 98765-4328',
        lastMessage: 'Combinado então',
        lastMessageTime: '22/09',
        unreadCount: 0,
        avatarColor: Colors.brown,
      ),
      Contact(
        id: '9',
        name: 'Fernanda Rocha',
        phoneNumber: '+55 11 98765-4329',
        lastMessage: 'Boa ideia!',
        lastMessageTime: '21/09',
        unreadCount: 5,
        avatarColor: Colors.green,
      ),
      Contact(
        id: '10',
        name: 'Carlos Eduardo',
        phoneNumber: '+55 11 98765-4330',
        lastMessage: 'Vou te ligar mais tarde',
        lastMessageTime: '20/09',
        unreadCount: 0,
        avatarColor: Colors.red,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final contacts = _getMockContacts();
    final themeConfig = AppThemeConfig.instance;
    final appBarLogo = themeConfig.appBarLogoConfig;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: themeConfig.primaryColor,
        foregroundColor: Colors.white,
        title: Text(
          appBarLogo['text'] ?? 'WhatsApp',
          style: TextStyle(
            fontWeight: themeConfig.stringToFontWeight(appBarLogo['font_weight'] ?? 'w600'),
            fontSize: (appBarLogo['font_size'] ?? 22).toDouble(),
            color: themeConfig.hexToColor(appBarLogo['color'] ?? '#FFFFFF'),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(themeConfig.searchIcon),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(themeConfig.moreOptionsIcon),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return _buildContactTile(contact);
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: themeConfig.secondaryColor,
        onPressed: () {},
        child: Icon(
          themeConfig.newChatIcon,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildContactTile(Contact contact) {
    final themeConfig = AppThemeConfig.instance;
    
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: themeConfig.mediumSpacing,
        vertical: themeConfig.smallSpacing,
      ),
      leading: CircleAvatar(
        radius: 28,
        backgroundColor: contact.avatarColor,
        child: Text(
          contact.name[0].toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        contact.name,
        style: themeConfig.contactNameStyle,
      ),
      subtitle: Padding(
        padding: EdgeInsets.only(top: 4),
        child: Text(
          contact.lastMessage,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: themeConfig.lastMessageStyle.copyWith(
            color: themeConfig.textSecondaryColor,
          ),
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            contact.lastMessageTime,
            style: themeConfig.messageTimeStyle.copyWith(
              color: contact.unreadCount > 0
                  ? themeConfig.unreadBadgeColor
                  : themeConfig.textSecondaryColor,
              fontWeight: contact.unreadCount > 0
                  ? FontWeight.w600
                  : FontWeight.normal,
            ),
          ),
          if (contact.unreadCount > 0) ...[
            SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: themeConfig.unreadBadgeColor,
                shape: BoxShape.circle,
              ),
              child: Text(
                contact.unreadCount.toString(),
                style: themeConfig.unreadCountStyle.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ],
      ),
      onTap: () {
        // TODO: Navegar para a tela de chat
      },
    );
  }
}



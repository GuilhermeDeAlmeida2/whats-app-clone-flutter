import 'package:flutter/material.dart';
import '../models/contact.dart';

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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54),
        foregroundColor: Colors.white,
        title: const Text(
          'WhatsApp',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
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
        backgroundColor: const Color(0xFF25D366),
        onPressed: () {},
        child: const Icon(
          Icons.chat,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildContactTile(Contact contact) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          contact.lastMessage,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            contact.lastMessageTime,
            style: TextStyle(
              fontSize: 12,
              color: contact.unreadCount > 0
                  ? const Color(0xFF25D366)
                  : Colors.grey[600],
              fontWeight: contact.unreadCount > 0
                  ? FontWeight.w600
                  : FontWeight.normal,
            ),
          ),
          if (contact.unreadCount > 0) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Color(0xFF25D366),
                shape: BoxShape.circle,
              ),
              child: Text(
                contact.unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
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



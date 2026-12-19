import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  String? _userName;
  String? _userLocation;

  // === LISTE COMPLETE - NIGER 8 REGIONS + PAYS MUSULMANS ===
  // On n'a rien supprimé, on a juste ajouté la liste
  final List<String> locations = [
    // Niger - 8 Régions
    'Niamey, Niger',
    'Tillabéri, Niger',
    'Dosso, Niger',
    'Tahoua, Niger',
    'Maradi, Niger',
    'Zinder, Niger',
    'Diffa, Niger',
    'Agadez, Niger',
    // Voisins
    'Dakar, Sénégal',
    'Bamako, Mali',
    'Ouagadougou, Burkina Faso',
    'Abuja, Nigeria',
    'N’Djamena, Tchad',
    'Alger, Algérie',
    'Tripoli, Libye',
    'Le Caire, Égypte',
    'Rabat, Maroc',
    'Nouakchott, Mauritanie',
    'Conakry, Guinée',
    'Abidjan, Côte d’Ivoire',
    'Cotonou, Bénin',
    'Lomé, Togo',
    'Yaoundé, Cameroun',
    // Monde musulman
    'La Mecque, Arabie Saoudite',
    'Médine, Arabie Saoudite',
    'Istanbul, Turquie',
    'Dubaï, Émirats Arabes Unis',
    'Doha, Qatar',
    'Koweït City, Koweït',
    'Jakarta, Indonésie',
    'Kuala Lumpur, Malaisie',
    'Islamabad, Pakistan',
    'Dhaka, Bangladesh',
    'Téhéran, Iran',
    'Bagdad, Irak',
    'Amman, Jordanie',
    'Beyrouth, Liban',
    'Jérusalem, Palestine',
    'Tunis, Tunisie',
    'Khartoum, Soudan',
    'Addis-Abeba, Éthiopie',
    'Nairobi, Kenya',
  ];

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;
    if (_userName == null) return;

    await FirebaseFirestore.instance.collection('messages').add({
      'text': _messageController.text.trim(),
      'name': _userName,
      'location': _userLocation ?? '',
      'time': FieldValue.serverTimestamp(),
    });
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    // Si pas encore de prénom, on demande prénom + région / pays
    if (_userName == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Chat Communauté')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Bienvenue dans le Chat\nHayatoul Islam',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Ton prénom',
                  hintText: 'Ex: Moussa',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _userLocation,
                decoration: const InputDecoration(
                  labelText: 'Ta région / ton pays',
                  border: OutlineInputBorder(),
                ),
                items: locations.map((loc) {
                  return DropdownMenuItem(value: loc, child: Text(loc));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _userLocation = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_nameController.text.trim().isNotEmpty &&
                      _userLocation != null) {
                    setState(() {
                      _userName = _nameController.text.trim();
                    });
                  }
                },
                child: const Text('Entrer dans le Chat'),
              ),
            ],
          ),
        ),
      );
    }

    // Sinon on affiche le chat
    return Scaffold(
      appBar: AppBar(title: Text('Chat - $_userName ($_userLocation)')),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('messages')
                  .orderBy('time', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                return ListView.builder(
                  reverse: true,
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final isMe = data['name'] == _userName;
                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isMe ? Colors.green[100] : Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${data['name'] ?? 'Anonyme'} - ${data['location'] ?? ''}',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            Text(data['text'] ?? ''),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: const InputDecoration(
                      hintText: 'Écris ton message...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _sendMessage,
                  icon: const Icon(Icons.send, color: Colors.green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

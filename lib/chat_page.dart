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
  final TextEditingController _prenomController = TextEditingController();
  String? _userName;
  String? _userLocation;
  String? _userFlag;
  String? _userCode;

  // === NIGER 8 REGIONS + PAYS MUSULMANS ===
  final List<String> locations = [
    'Niamey, Niger',
    'Tillabéri, Niger',
    'Dosso, Niger',
    'Tahoua, Niger',
    'Maradi, Niger',
    'Zinder, Niger',
    'Diffa, Niger',
    'Agadez, Niger',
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

  // === DRAPEAU + INDICATIF AUTOMATIQUE ===
  Map<String, String> getCountryInfo(String location) {
    if (location.contains('Niger')) return {'flag': '🇳🇪', 'code': '+227'};
    if (location.contains('Sénégal')) return {'flag': '🇸🇳', 'code': '+221'};
    if (location.contains('Mali')) return {'flag': '🇲🇱', 'code': '+223'};
    if (location.contains('Burkina')) return {'flag': '🇧🇫', 'code': '+226'};
    if (location.contains('Nigeria')) return {'flag': '🇳🇬', 'code': '+234'};
    if (location.contains('Tchad')) return {'flag': '🇹🇩', 'code': '+235'};
    if (location.contains('Algérie')) return {'flag': '🇩🇿', 'code': '+213'};
    if (location.contains('Libye')) return {'flag': '🇱🇾', 'code': '+218'};
    if (location.contains('Égypte')) return {'flag': '🇪🇬', 'code': '+20'};
    if (location.contains('Maroc')) return {'flag': '🇲🇦', 'code': '+212'};
    if (location.contains('Mauritanie')) return {'flag': '🇲🇷', 'code': '+222'};
    if (location.contains('Guinée')) return {'flag': '🇬🇳', 'code': '+224'};
    if (location.contains('Côte')) return {'flag': '🇨🇮', 'code': '+225'};
    if (location.contains('Bénin')) return {'flag': '🇧🇯', 'code': '+229'};
    if (location.contains('Togo')) return {'flag': '🇹🇬', 'code': '+228'};
    if (location.contains('Cameroun')) return {'flag': '🇨🇲', 'code': '+237'};
    if (location.contains('Arabie')) return {'flag': '🇸🇦', 'code': '+966'};
    if (location.contains('Turquie')) return {'flag': '🇹🇷', 'code': '+90'};
    if (location.contains('Émirats')) return {'flag': '🇦🇪', 'code': '+971'};
    if (location.contains('Qatar')) return {'flag': '🇶🇦', 'code': '+974'};
    if (location.contains('Koweït')) return {'flag': '🇰🇼', 'code': '+965'};
    if (location.contains('Indonésie')) return {'flag': '🇮🇩', 'code': '+62'};
    if (location.contains('Malaisie')) return {'flag': '🇲🇾', 'code': '+60'};
    if (location.contains('Pakistan')) return {'flag': '🇵🇰', 'code': '+92'};
    if (location.contains('Bangladesh')) return {'flag': '🇧🇩', 'code': '+880'};
    if (location.contains('Iran')) return {'flag': '🇮🇷', 'code': '+98'};
    if (location.contains('Irak')) return {'flag': '🇮🇶', 'code': '+964'};
    if (location.contains('Jordanie')) return {'flag': '🇯🇴', 'code': '+962'};
    if (location.contains('Liban')) return {'flag': '🇱🇧', 'code': '+961'};
    if (location.contains('Palestine')) return {'flag': '🇵🇸', 'code': '+970'};
    if (location.contains('Tunisie')) return {'flag': '🇹🇳', 'code': '+216'};
    if (location.contains('Soudan')) return {'flag': '🇸🇩', 'code': '+249'};
    if (location.contains('Éthiopie')) return {'flag': '🇪🇹', 'code': '+251'};
    if (location.contains('Kenya')) return {'flag': '🇰🇪', 'code': '+254'};
    return {'flag': '🌍', 'code': ''};
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;
    if (_userName == null) return;

    await FirebaseFirestore.instance.collection('messages').add({
      'text': _messageController.text.trim(),
      'name': _userName,
      'location': _userLocation ?? '',
      'flag': _userFlag ?? '',
      'code': _userCode ?? '',
      'time': FieldValue.serverTimestamp(),
    });
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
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
                  labelText: 'Nom',
                  hintText: 'Ex: Diallo',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _prenomController,
                decoration: const InputDecoration(
                  labelText: 'Prénom',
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
                  final info = getCountryInfo(loc);
                  return DropdownMenuItem(
                    value: loc,
                    child: Text('${info['flag']} ${info['code']} - $loc'),
                  );
                }).toList(),
                onChanged: (value) {
                  final info = getCountryInfo(value!);
                  setState(() {
                    _userLocation = value;
                    _userFlag = info['flag'];
                    _userCode = info['code'];
                  });
                },
              ),
              if (_userLocation != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$_userFlag  $_userCode - $_userLocation',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_nameController.text.trim().isNotEmpty &&
                      _prenomController.text.trim().isNotEmpty &&
                      _userLocation != null) {
                    setState(() {
                      _userName =
                          '${_prenomController.text.trim()} ${_nameController.text.trim()}';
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

    return Scaffold(
      appBar: AppBar(title: Text('Chat - $_userFlag $_userName')),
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
                              '${data['flag'] ?? ''} ${data['name'] ?? 'Anonyme'} ${data['code'] ?? ''} - ${data['location'] ?? ''}',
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

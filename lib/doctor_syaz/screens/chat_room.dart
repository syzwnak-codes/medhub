import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final String patientId;
  final String patientName;
  final String doctorEmail;

  const ChatScreen({
    Key? key,
    required this.patientId,
    required this.patientName,
    required this.doctorEmail,
  }) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _messages = [];
  String? doctorId;

  @override
  void initState() {
    super.initState();
    _fetchDoctorId();
  }

  Future<void> _fetchDoctorId() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('MedhubUser')
          .where('email', isEqualTo: widget.doctorEmail)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        setState(() {
          doctorId = querySnapshot.docs.first.id;
        });
        _fetchMessages();
      } else {
        print('No doctor found with the given email');
      }
    } catch (e) {
      print('Error getting doctor data: $e');
    }
  }

  Future<void> _fetchMessages() async {
    if (doctorId != null) {
      FirebaseFirestore.instance
          .collection('messages')
          .where('doctorId', isEqualTo: doctorId)
          .where('patientId', isEqualTo: widget.patientId)
          .orderBy('timestamp')
          .snapshots()
          .listen((snapshot) {
        setState(() {
          _messages = snapshot.docs.map((doc) {
            return {
              'id': doc.id,
              'message': doc['message'],
              'isDoctor': doc['isDoctor'],
              'timestamp': doc['timestamp'],
            };
          }).toList();
        });
      });
    }
  }

  void _sendMessage() async {
    if (_controller.text.isNotEmpty && doctorId != null) {
      var newMessage = {
        'doctorId': doctorId,
        'patientId': widget.patientId,
        'message': _controller.text,
        'isDoctor': true,
        'timestamp': FieldValue.serverTimestamp(),
      };

      // Optimistically add the message to the UI
      setState(() {
        _messages.add(newMessage);
      });

      // Send the message to Firestore
      await FirebaseFirestore.instance.collection('messages').add(newMessage);
      _controller.clear();
    }
  }

  void _deleteMessage(String messageId) async {
    await FirebaseFirestore.instance.collection('messages').doc(messageId).delete();
  }

  void _editMessage(String messageId, String newMessage) async {
    await FirebaseFirestore.instance.collection('messages').doc(messageId).update({
      'message': newMessage,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  void _showEditDialog(String messageId, String currentMessage) {
    final TextEditingController _editController = TextEditingController(text: currentMessage);
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Edit Message'),
          content: TextField(
            controller: _editController,
            decoration: InputDecoration(hintText: 'Enter new message'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                _editMessage(messageId, _editController.text);
                Navigator.of(ctx).pop();
              },
              child: Text('Save'),
            ),
            TextButton(
              onPressed: () {
                _deleteMessage(messageId);
                Navigator.of(ctx).pop();
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat with ${widget.patientName}'),
        backgroundColor: const Color.fromARGB(255, 62, 80, 105),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              itemCount: _messages.length,
              itemBuilder: (ctx, index) {
                final message = _messages[index];
                return GestureDetector(
                  onTap: () {
                    _showEditDialog(message['id'], message['message']);
                  },
                  child: ChatBubble(
                    isDoctor: message['isDoctor'],
                    message: message['message'],
                  ),
                );
              },
            ),
          ),
          Container(
            color: const Color.fromARGB(255, 62, 80, 105),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: 'Type a message',
                      hintStyle: const TextStyle(color: Colors.black54),
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.white),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final bool isDoctor;
  final String message;

  const ChatBubble({
    Key? key,
    required this.isDoctor,
    required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isDoctor ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: isDoctor ? const Color.fromARGB(255, 62, 80, 105) : Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          message,
          style: TextStyle(color: isDoctor ? Colors.white : Colors.black),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'services/api_service.dart';
import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(AITestApp());
}

class AITestApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Test App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ModelsScreen(),
    );
  }
}

class ModelsScreen extends StatefulWidget {
  @override
  _ModelsScreenState createState() => _ModelsScreenState();
}

class _ModelsScreenState extends State<ModelsScreen> {
  final ApiService _apiService = ApiService();
  List<dynamic> _models = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchModels();
  }

  Future<void> _fetchModels() async {
    try {
      final response = await _apiService.fetchData('api/models');
      setState(() {
        _models = response['data'];
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching models: $e')),
      );
    }
  }

  void _navigateToChat(BuildContext context, String modelId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(modelId: modelId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AI Models'),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _models.length,
              itemBuilder: (context, index) {
                final model = _models[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(model['name']),
                    subtitle: Text('ID: ${model['id']}'),
                    trailing: ElevatedButton(
                      onPressed: () => _navigateToChat(context, model['id']),
                      child: Text('Chat'),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final String modelId;

  ChatScreen({required this.modelId});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _controller = TextEditingController();
  File? _selectedImage;
  String _response = '';
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _sendMessage(String message) async {
    setState(() {
      _isLoading = true;
    });

    // Convert image to base64 if an image is selected
    String? base64Image;
    if (_selectedImage != null) {
      final bytes = await _selectedImage!.readAsBytes();
      base64Image = base64Encode(bytes);
    }

    final data = {
      "model": widget.modelId,
      "messages": [
        {"role": "user", "content": message}
      ],
      if (base64Image != null) "image": base64Image // Include image if present
    };

    try {
      final response = await _apiService.postData('api/chat/completions', data);
      setState(() {
        _response = response['choices'][0]['message']['content'];
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error sending message: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat with ${widget.modelId}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter your message',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: Icon(Icons.attach_file),
                  label: Text('Attach Image'),
                ),
                if (_selectedImage != null) ...[
                  SizedBox(width: 10),
                  Text('Image selected', style: TextStyle(color: Colors.green)),
                ]
              ],
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _sendMessage(_controller.text),
              child: Text('Send'),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : Text(
                    _response.isNotEmpty
                        ? 'Response: $_response'
                        : 'Awaiting response...',
                    style: TextStyle(fontSize: 16),
                  ),
          ],
        ),
      ),
    );
  }
}

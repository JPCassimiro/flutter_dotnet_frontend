import 'package:flutter/material.dart';
import 'services.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue,
        body: Center(
          child: AppView(),
        ),
      ),
    );
  }
}


class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  final TextEditingController _responseFieldController = TextEditingController();
  final TextEditingController _messageFieldController = TextEditingController();
  final MessageServices messageServices = MessageServices();

  bool isLoading = false;

  Future<void> _showDialog() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context){
        return AlertDialog(
          title: const Text('Alerta'),
          content: const Text('Escreva uma mensagem'),
        );
      }
    );
  }

  void  _sendMessage(String message) async {
    if (_messageFieldController.text.isEmpty){
      _showDialog();
      return;
    }
    try{
      setState(() {
        isLoading = true;
      });

      _messageFieldController.clear();
      String resp = await messageServices.sendMessage(message);
      setState(() {
        if (_responseFieldController.text.isNotEmpty){
          _responseFieldController.text += '\n';
        }
        _responseFieldController.text += resp;  
      });
    }finally{
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context){
    return Center(
      child: Container(
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.black, width: 1, style: BorderStyle.solid),
          // border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: Colors.amber
        ),
        child: SizedBox(
          width: 500,
          height: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: TextField(
                        controller: _messageFieldController,
                        onSubmitted: (input){
                          _sendMessage(_messageFieldController.text.trim());
                        },
                        decoration: InputDecoration(
                          hintText: 'Escreva uma mensagem para mandar ao Gemini',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(35)),
                          )
                        ),
                      ) 
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.arrow_circle_up),
                    onPressed: (){
                      _sendMessage(_messageFieldController.text.trim());},
                    color: Colors.black,
                  )
                ],
              ),
              isLoading ? const CircularProgressIndicator() : 
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: TextField(
                    expands: true,
                    minLines: null,
                    maxLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    controller: _responseFieldController,
                    readOnly: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(35)),
                      )
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}
import 'dart:collection';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

class MessageServices{

  String sentMessage = '';
  String latestRecievedMessage = '';
  var messageArray = [];

  Future<String> sendMessage(String message) async {
    final http.Client client = http.Client(); 
    try{
      final Uri url = Uri.http('localhost:5089','api/telegram/ang');  
      final http.Response resp = await client.post(
        url,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8'
        },
        body: jsonEncode(message),);
      if (resp.body.isNotEmpty){
        return json.decode(resp.body)['response'] as String;
      }else{
        return 'Error';
      }
    } on Exception catch(e){
      print(e.toString());
      rethrow;
    }finally{
      client.close();
    }
  }

}
import 'dart:async';

import 'package:dart_dartassincronismo/api_key.dart';
import 'package:dart_dartassincronismo/models/account.dart';
import 'package:http/http.dart';
import 'dart:convert';

class AccountService {
  StreamController<String> _streamController = StreamController<String>();
  Stream<String> get streamInfos => _streamController.stream;
  String url = 
      "https://api.github.com/gists/1fe9e664b07f217ac9ac8a2a8b17c3b2";

  Future<List<Account>>getAll() async { //O async ou função assíncrona  declara uma função pode conter operações que não serão executadas imediatamente, ele permite com que a aplicação continue executando outras tarefas.
  Response response = await get(Uri.parse(url));//O await é usado dentro do async para pausar a execução da função até que um Future seja concluído.
  _streamController.add("${DateTime.now()} | Requisição de leitura");

  Map<String, dynamic> mapResponse = json.decode(response.body);
  List<dynamic> listDynamic = 
     json.decode(mapResponse ["files"]["accounts.json"]["content"]);

  List<Account> listAccount = [];

  for(dynamic dyn in listDynamic){
    Map<String,dynamic> mapAccount = dyn as Map<String, dynamic>;
    Account account = Account.fromMap(mapAccount);
    listAccount.add(account);
  }

  return listAccount;
}


 addAccount(Account account) async{
  List<Account> listAccounts = await getAll();
  listAccounts.add(account);
  
  List<Map<String, dynamic>> listContent = [];
  for (Account account in listAccounts){
    listContent.add(account.toMap());
  }

  String content = json.encode(listContent);

  Response response = await post(
    Uri.parse(url), 
    headers: {
      "Authorization": "Bearer $gitHubApiKey"
    }, 
    body: json.encode({
      "description":"accounts.json",
      "public": true,
      "files":{
        "accounts.json":{
          "content": content,
        }
      }
    }),
  );

  if(response.statusCode.toString()[0] == "2"){
    _streamController.add("${DateTime.now()} | Requisição de adição bem sucedida (${account.name})");
  } else{
  _streamController.add("${DateTime.now()} | Requisição falhou (${account.name})");    
  }

}
}
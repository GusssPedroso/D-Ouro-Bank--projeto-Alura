import 'dart:io';

import 'package:dart_dartassincronismo/Services/account_service.dart';
import 'package:dart_dartassincronismo/models/account.dart';

class AccountScreen{
  AccountService _accountService = AccountService();

  void inicializeStream(){
    _accountService.streamInfos.listen(
      (event){
        print(event);
      },
    );
  }
  
  void runChatBot() async {
    print("Bom dia! Eu sou o Robozão cabuloso, assistende do banco d`Ouro");
    print("Que bom te ter aqui com a gente. \n");

    bool isRunning = true;
    while(isRunning){
      print("Como eu posso te ajudar? (Digite um número desejado)");
      print("1 - 👀 Ver todas suas contas");
      print("2 - ➕ Adicionar nova conta.");
      print("3 - Sair\n");

      String? input = stdin.readLineSync();

      if (input != null){
        switch(input){
          case "1":{
            await _getAllAccounts();
            break;
          }case "2":{
            break;
          }case "3":{
            isRunning = false;
            print("Até logo👋\n");
            break;
          }
          default:{
            print("Não entendi, tente novamente ");
          }
        }
      }
    }
  }
   _getAllAccounts() async{
    List<Account> listAccounts = await _accountService.getAll();
    print(listAccounts);
  }

}
import 'package:http/http.dart';
import 'dart:convert';

void main() {
  organizarTimes();
}

organizarTimes() async{
  String url = 'https://raw.githubusercontent.com/alura-cursos/dart_assincronismo_api/aula05/.json/players.json';
  Response response = await get(Uri.parse(url));

  Map<String, dynamic> mapPlayers = json.decode(response.body);
  int playersPerTeam = mapPlayers["rules"]["playersPerTeam"];
  
  List<dynamic> playersList = mapPlayers["players"];

  playersList.sort((a, b) => (b["roundsWaiting"] as int).compareTo(a["roundsWaiting"]));

  List<dynamic> listFirstTeam = playersList.sublist(0, playersPerTeam);
  List<dynamic> listSecondTeam = playersList.sublist(playersPerTeam, playersPerTeam * 2);

  print("***Time 1***");
  for(Map<String, dynamic> person in listFirstTeam) {
    print(person["name"]);
  }

  print("\n***Time 2***");
  for(Map<String, dynamic> person in listSecondTeam) {
    print(person["name"]);
  }
}
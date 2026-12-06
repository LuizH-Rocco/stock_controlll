import 'dart:convert';
import 'package:http/http.dart' as http;

class FraseService {
  Future<String> buscarFrase() async {
    try {
      final resposta = await http
          .get(Uri.parse('https://api.adviceslip.com/advice'))
          .timeout(const Duration(seconds: 8));
      if (resposta.statusCode == 200) {
        final dados = jsonDecode(resposta.body);
        return dados['slip']['advice'];
      }
      return 'Não foi possível carregar a frase.';
    } catch (e) {
      return 'Sem conexão para carregar a frase.';
    }
  }
}
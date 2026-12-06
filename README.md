App mobile feito em Flutter para organizar tarefas do dia a dia, com foto, descrição e uma frase do dia vinda de uma API na internet.

Trabalho prático final da disciplina de desenvolvimento mobile.

📌 Sobre o app
	
Nome do app	Minhas Tarefas
Nome do projeto	stock_controll
Plataforma	Android
Público-alvo	Estudantes e qualquer pessoa que queira anotar tarefas de forma rápida
Versão do Flutter	(rode flutter --version e coloque aqui, ex.: 3.xx.x)
Qual problema ele resolve?

Todo mundo esquece coisa. O app deixa a pessoa anotar tarefas com título, descrição e até uma foto (por exemplo, foto de uma página do caderno ou de um produto), marcar como concluída e consultar depois. Tudo fica salvo no celular, mesmo fechando o app.

✅ Funcionalidades
Criar tarefa com título e descrição
Tirar uma foto com a câmera e anexar na tarefa
Editar uma tarefa
Marcar como concluída (o texto fica riscado)
Excluir tarefa (com confirmação)
Ver uma frase do dia buscada na internet, com botão para atualizar
Os dados continuam salvos ao fechar e abrir o app
📋 Requisitos funcionais
O usuário poderá cadastrar tarefas (título, descrição e foto)
O usuário poderá consultar as tarefas cadastradas em uma lista
O usuário poderá editar e excluir tarefas
O usuário poderá marcar tarefas como concluídas
O usuário poderá tirar fotos usando a câmera do celular
O usuário poderá ver uma frase do dia e atualizá-la
🧩 Como o app atende o enunciado do trabalho
Requisito do trabalho	Como foi feito
Interface gráfica	Scaffold, AppBar, Card, ListView, Form, AlertDialog, SnackBar, FloatingActionButton
Navegação entre telas	Tela inicial (lista) e tela de formulário (criar/editar) com Navigator.push
Gerenciamento de estado	Pacote Provider (ChangeNotifier)
Persistência de dados	SharedPreferences (a lista é salva em JSON)
Serviço externo	API REST Advice Slip (https://api.adviceslip.com/advice), usando o pacote http
Recurso do dispositivo	Câmera, usando o pacote image_picker
Arquitetura organizada	Código separado em pastas por responsabilidade (veja abaixo)
🛠️ Tecnologias e bibliotecas
Flutter e Dart
provider: gerenciamento de estado
shared_preferences: salvar os dados no celular
http: fazer a requisição na API
image_picker: abrir a câmera

Banco de dados: não usa banco tradicional. Os dados ficam no SharedPreferences, que guarda pares chave/valor no próprio aparelho.

Serviço externo: Advice Slip API (gratuita, não precisa de chave).

🏗️ Arquitetura

Foi usada uma organização em camadas, parecida com MVVM simplificado com Provider:

Model: os dados (a classe Tarefa)
View: as telas e widgets (o que aparece na tela)
ViewModel: o TarefaProvider, que guarda o estado e avisa as telas quando algo muda
Services: quem conversa com o "mundo de fora" (API e armazenamento)
Estrutura de pastas
lib/
├── main.dart                     # Ponto de entrada do app
├── models/
│   └── tarefa.dart               # Classe Tarefa (dados)
├── providers/
│   └── tarefa_provider.dart      # Estado do app (Provider)
├── services/
│   ├── storage_service.dart      # Salva/carrega no SharedPreferences
│   └── frase_service.dart        # Busca a frase na API
├── screens/
│   ├── home_screen.dart          # Tela inicial com a lista
│   └── form_screen.dart          # Tela de criar/editar tarefa
└── widgets/
    └── tarefa_card.dart          # Card de cada tarefa na lista
Como funciona o fluxo (resumão)
O usuário mexe em uma tela (screens)
A tela chama o TarefaProvider
O provider usa os services para salvar ou buscar dados
O provider avisa (notifyListeners) e a tela se atualiza sozinha
🌐 API externa

Advice Slip: devolve um conselho aleatório em inglês.

GET https://api.adviceslip.com/advice

O app mostra o conselho numa caixa no topo da tela inicial. Se estiver sem internet ou a API falhar, aparece uma mensagem de erro amigável no lugar, e o app continua funcionando normalmente.

▶️ Como rodar o projeto
O que precisa ter instalado
Flutter SDK
Git
Android Studio (traz o Android SDK)
VS Code com as extensões Flutter e Dart (opcional, dá pra usar só o Android Studio)
Um celular Android com Depuração USB ativada (ou um emulador)
Passo a passo
Clone o repositório:
bash
git clone https://github.com/SEU_USUARIO/stock_controll.git
cd stock_controll
Baixe as dependências:
bash
flutter pub get
Conecte o celular com o cabo USB e confira se ele aparece:
bash
flutter devices
Rode o app:
bash
flutter run
Gerar o APK
bash
flutter build apk --release

O arquivo fica em:

build/app/outputs/flutter-apk/app-release.apk

Copie esse arquivo para o celular, abra e instale (o Android vai pedir para permitir instalar de fontes desconhecidas).

🔐 Permissões do Android

Configuradas em android/app/src/main/AndroidManifest.xml:

CAMERA: para tirar fotos
INTERNET: para buscar a frase na API
⚠️ Observações e limitações
A câmera só funciona em Android (ou emulador com câmera). No navegador e no Windows o botão de foto não funciona.
A frase do dia vem em inglês, porque a API gratuita só devolve nesse idioma.
O projeto foi criado somente para Android.
A foto é guardada pelo caminho do arquivo no celular. Se o Android limpar o cache do app, a foto pode deixar de aparecer, mas a tarefa continua salva.
🐛 Problemas comuns

O celular não aparece no flutter devices Confira o cabo (alguns só carregam), a Depuração USB e se você tocou em "Permitir" na mensagem do celular.

Erro "Unable to locate Android SDK" Instale o Android Studio, abra uma vez e rode flutter doctor para conferir.

Erro de Gradle com sdkmanager (erro 4551 no Windows) O Windows bloqueou uma ferramenta do SDK. Instale o Build-Tools e uma versão mais antiga do Command-line Tools pelo SDK Manager do Android Studio.

Erro de symlink no Windows Ative o Modo de Desenvolvedor em Configurações > Sistema > Para desenvolvedores.
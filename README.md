# 🧠 Jogo da Memória

Um jogo da memória desenvolvido em **Flutter** como atividade da disciplina de Desenvolvimento Mobile. O objetivo do jogo é encontrar todos os pares de cartas no menor número possível de tentativas.

## 📱 Funcionalidades

* Tabuleiro em formato de grade utilizando `GridView`.
* Embaralhamento aleatório das cartas a cada partida.
* Animação ao virar as cartas.
* Verificação automática de pares.
* Contador de tentativas.
* Tela de vitória ao encontrar todos os pares.
* Reinício da partida a qualquer momento.

## 🛠️ Tecnologias Utilizadas

* Flutter
* Dart

## 📂 Estrutura do Projeto

```text
lib/
├── main.dart
├── models/
│   └── card_model.dart
└── screens/
    └── memory_game_screen.dart
```

## 📋 Pré-requisitos

Antes de executar o projeto, é necessário possuir:

* Flutter SDK instalado
* Dart SDK (incluído com o Flutter)
* Android Studio ou Visual Studio Code
* Emulador Android ou dispositivo físico configurado

Para verificar se o ambiente está configurado corretamente, execute:

```bash
flutter doctor
```

## ▶️ Como Executar o Projeto

### 1. Clone o repositório

```bash
git clone <URL_DO_REPOSITORIO>
```

### 2. Acesse a pasta do projeto

```bash
cd jogo_memoria
```

### 3. Instale as dependências

```bash
flutter pub get
```

### 4. Execute o aplicativo

```bash
flutter run
```

Caso existam vários dispositivos conectados, liste-os com:

```bash
flutter devices
```

Depois, execute em um dispositivo específico:

```bash
flutter run -d <ID_DO_DISPOSITIVO>
```

##

## 🎮 Como Jogar

1. Inicie uma nova partida.
2. Toque em uma carta para revelá-la.
3. Escolha uma segunda carta.
4. Se as cartas forem iguais, elas permanecem viradas.
5. Se forem diferentes, elas serão ocultadas novamente após um curto intervalo.
6. Continue até encontrar todos os pares.
7. Ao final da partida, será exibida uma mensagem de vitória com o número de tentativas realizadas.

##

## 📄 Licença

Este projeto foi desenvolvido exclusivamente para fins acadêmicos como atividade da disciplina de Desenvolvimento Mobile.

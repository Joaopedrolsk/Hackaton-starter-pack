<div align="center">

# Hackathon Starter Pack

Uma base Flutter pronta para você sair da configuração e começar a construir.

[Começar](#-começando) · [O que vem incluído](#-o-que-vem-incluído) · [Estrutura](#-estrutura-do-projeto)

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)

</div>

---

## Por que usar?

Hackathon já tem desafios suficientes. Este starter pack oferece uma estrutura
organizada, componentes reutilizáveis e uma camada inicial para comunicação com
APIs — sem adicionar ferramentas ou camadas desnecessárias. Clone, personalize
e foque na sua ideia.

## ✨ O que vem incluído

### Design system

- Tema Material 3, cores e estilos compartilhados.
- Campo de texto e botão reutilizáveis.
- App bar e navegação inferior.
- Card interativo, dialog e bottom sheet.
- Estados vazios, indicador de carregamento e skeleton.

### Core

- Cliente HTTP baseado no pacote `http`, com tratamento explícito de respostas
  fora da faixa 2xx.
- Contrato genérico `BaseDataSource<T>` para converter listas JSON em modelos.
- Utilitários para capitalização e formatação de strings.
- Rotas e configuração do tema centralizadas.

### Exemplo funcional

A tela inicial demonstra como combinar os componentes e serve como ponto de
partida para a primeira feature do seu produto.

## 🚀 Começando

### Pré-requisitos

- Flutter instalado (compatível com Dart `>=3.3.0 <4.0.0`).
- Um emulador, simulador ou dispositivo conectado.

### Rodar localmente

```bash
git clone https://github.com/Joaopedrolsk/Hackaton-starter-pack.git
cd Hackaton-starter-pack
flutter pub get
flutter run
```

Para verificar o projeto:

```bash
flutter analyze
```

## 🗂 Estrutura do projeto

```text
lib/
├── app/
│   ├── app.dart                 # MaterialApp e registro de rotas
│   ├── app_router.dart          # Caminhos da aplicação
│   └── app_theme.dart           # Tema global
├── core/
│   ├── data/
│   │   └── base_data_source.dart
│   ├── network/
│   │   └── api_client.dart
│   └── utils/
│       └── string_utils.dart
├── design_system/
│   ├── styles/
│   │   └── app_colors.dart
│   └── widgets/                 # Componentes reutilizáveis
├── features/
│   └── home/
│       └── home_page.dart       # Tela de exemplo
└── main.dart                    # Ponto de entrada
```

## 🧩 Usando os componentes

Os widgets do design system podem ser importados individualmente ou pelo
barrel file:

```dart
import 'package:hackathon_starter/design_system/widgets/app_widgets.dart';

AppButton(
  label: 'Continuar',
  onPressed: () {
    // Sua ação
  },
)
```

## 🌐 Conectando uma API

Crie o cliente com a URL base e um `http.Client`, que pode ser injetado para
facilitar testes:

```dart
import 'package:http/http.dart' as http;

final apiClient = ApiClient(
  baseUrl: 'https://api.exemplo.com/',
  client: http.Client(),
);

final response = await apiClient.getJson('projects');
```

Para mapear respostas de lista, estenda `BaseDataSource<T>` e implemente
`endpoint` e `fromJson`. A camada lança erros explícitos para respostas HTTP
inválidas ou formatos inesperados, então trate-os no ponto de uso.

## 🛠 Personalize para o seu projeto

1. Renomeie o app e ajuste o tema em `lib/app/`.
2. Crie uma pasta em `lib/features/` para cada funcionalidade.
3. Adicione modelos e data sources em `lib/core/` ou junto da feature,
   conforme a necessidade.
4. Atualize as rotas em `lib/app/app_router.dart`.
5. Substitua a tela de exemplo em `lib/features/home/`.

---

Feito para ajudar times a começarem rápido e construírem juntos. 💡

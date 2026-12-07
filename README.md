# Harmony — Sistema de Harmonia Assistida

**Desenvolvimento de um Sistema de Harmonia Assistida para Redução da Carga Cognitiva no Canto com Acompanhamento Musical**

![Flutter](https://img.shields.io/badge/Flutter-3.38.9-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.10.8-0175C2?logo=dart)
![Firebase](https://img.shields.io/badge/Firebase-Authentication%20%26%20Firestore-DD2C00?logo=firebase)
![BLoC](https://img.shields.io/badge/Arquitetura-BLoC-2D93A5)

Aplicativo desenvolvido em Flutter para explorar campos harmônicos, ouvir acordes e consultar ou criar diagramas de posições de acordes no violão (Shapes).

O projeto busca auxiliar a prática musical, reunindo informações harmônicas e referências sonoras e visuais em uma mesma interface. A redução da carga cognitiva é uma motivação do sistema, não um resultado de eficácia experimentalmente demonstrado nesta versão.

**Contexto acadêmico:** Universidade Estadual de Campinas (UNICAMP) - Faculdade de Tecnologia - SI700: Programação para Dispositivos Móveis.

**Status:** versão 1.0.0+1, com as funcionalidades da entrega acadêmica implementadas e testadas na versão Web.

## Sumário

- [Funcionalidades](#funcionalidades)
- [Tecnologias e dependências](#tecnologias-e-dependências)
- [Arquitetura](#arquitetura)
- [Estrutura do projeto](#estrutura-do-projeto)
- [Persistência e segurança](#persistência-e-segurança)
- [Instalação e execução](#instalação-e-execução)
- [Configuração de um Firebase independente](#configuração-de-um-firebase-independente)
- [Testes e validação](#testes-e-validação)
- [Limitações atuais](#limitações-atuais)
- [Melhorias futuras](#melhorias-futuras)
- [Autoria](#autoria)

## Funcionalidades

### Exploração harmônica e áudio

- Consulta aos sete campos harmônicos maiores naturais: C, D, E, F, G, A e B.
- Visualização dos acordes em uma roda circular, seleção de acordes e exibição das suas notas.
- Exibição opcional de acordes externos ao campo harmônico.
- Reprodução de acordes em **Arpejo** (notas sequenciais) e **Strumming** (notas com pequeno intervalo entre os ataques).
- Ajuste da velocidade do arpejo entre 60 e 140 BPM, com controle deslizante e valores predefinidos.
- Controle compartilhado de reprodução para impedir o conflito entre as funcionalidades de áudio, com feedback de processamento e de falhas.

### Shapes de violão

- Consulta às três Shapes públicas do acorde C (Dó Maior): posição aberta e posições com pestana na terceira e na oitava casa.
- Listagem com diagramas individuais gerados a partir das posições armazenadas.
- Visualização das seis cordas e reprodução sonora da posição selecionada.
- Criação, consulta, edição e exclusão de Shapes personalizadas por usuários autenticados.
- Editor visual para selecionar casas, cordas soltas (`O`) e cordas abafadas (`X`).
- Confirmação de exclusão e mensagens de feedback para as operações realizadas.

### Autenticação

- Cadastro e login com e-mail e senha por meio do Firebase Authentication.
- Recuperação de senha, visualização do perfil e encerramento de sessão.
- Acesso de visitantes aos campos harmônicos e às Shapes públicas, sem necessidade de cadastro.
- Acesso às funcionalidades privadas e às Shapes personalizadas mediante autenticação.
- Persistência das Shapes personalizadas vinculadas à conta do usuário.

## Tecnologias e dependências

Ambiente utilizado no desenvolvimento e na validação final:

| Ferramenta | Versão |
| --- | --- |
| Flutter (stable) | 3.38.9 |
| Dart | 3.10.8 |

Dependências declaradas no `pubspec.yaml` (as versões efetivamente resolvidas são determinadas pelo `pubspec.lock`, quando presente):

| Biblioteca | Restrição de versão | Responsabilidade |
| --- | --- | --- |
| `flutter_bloc` | `^9.1.1` | Gerenciamento de estado e eventos com BLoC |
| `go_router` | `^13.2.0` | Navegação declarativa e rotas |
| `just_audio` | `^0.9.36` | Reprodução dos arquivos de áudio |
| `firebase_core` | `^5.1.0` | Inicialização do Firebase |
| `firebase_auth` | `^7.0.1` | Autenticação de usuários |
| `cloud_firestore` | `^7.1.0` | Persistência e consulta de dados em nuvem |
| `flutter_test` | SDK do Flutter | Testes automatizados |
| `flutter_lints` | `^3.0.0` | Regras de análise estática |

O FFmpeg foi utilizado durante o desenvolvimento para gerar seis arquivos WAV ausentes por transposição de notas existentes.

## Arquitetura

O projeto é organizado por funcionalidades e separado em três camadas: Interface Gráfica, BLoC e Data Provider.

```mermaid
flowchart TD
    UI[Interface Gráfica: Screens e Widgets]
    BLOC[BLoC: Events, States e Blocs]
    DATA[Data Provider e serviços]
    AUTH[Firebase Authentication]
    DB[Cloud Firestore]
    LOCAL[Dados harmônicos locais e arquivos WAV]
    UI -->|Eventos| BLOC
    BLOC -->|Estados| UI
    BLOC -->|Solicitações| DATA
    DATA -->|Dados e resultados| BLOC
    DATA --> AUTH
    DATA --> DB
    DATA --> LOCAL
```

| Camada | Responsabilidade | Componentes principais |
| --- | --- | --- |
| Interface Gráfica | Renderizar telas, receber interações, enviar eventos e reagir aos estados | `screens/`, `widgets/`, `BlocBuilder`, `BlocConsumer`, `BlocListener` |
| BLoC | Processar eventos, coordenar operações e emitir estados | `HarmonyBloc`, `AuthBloc`, `ShapesBloc` |
| Data Provider | Encapsular o acesso a dados locais, serviços de áudio e serviços Firebase | `HarmonicFieldProvider`, `ShapeProvider`, `AuthProvider`, `AudioService` |

O `main.dart` inicializa o Firebase e o serviço de áudio e disponibiliza os BLoCs por meio de `MultiBlocProvider`. O `app.dart` configura o aplicativo, o tema e a navegação.

### Exemplo: criação de uma Shape

1. A interface recebe o nome e as posições selecionadas pelo usuário.
2. A interface envia o evento `SaveShape` ao `ShapesBloc`.
3. O BLoC verifica a sessão e coordena a operação de gravação.
4. O `ShapeProvider` grava a Shape na coleção privada do usuário no Firestore.
5. O BLoC emite um estado de sucesso ou falha, ao qual a interface reage com feedback visual.

A mesma separação é aplicada à autenticação e à exploração harmônica. A reprodução de áudio utiliza uma instância compartilhada de `AudioService`, evitando que dois BLoCs iniciem sequências concorrentes nos mesmos players.

## Estrutura do projeto

```text
lib/
├── main.dart
├── app.dart
├── firebase_options.dart
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── app_router.dart
│   ├── themes/
│   │   └── app_theme.dart
│   └── widgets/
│       ├── app_bottom_navigation_bar.dart
│       └── auth_guard.dart
└── features/
    ├── harmony/
    │   ├── bloc/
    │   │   ├── harmony_bloc.dart
    │   │   ├── harmony_event.dart
    │   │   └── harmony_state.dart
    │   ├── data/
    │   │   ├── audio_service.dart
    │   │   ├── harmonic_fields.dart
    │   │   └── harmonic_field_provider.dart
    │   ├── models/
    │   │   ├── chord_model.dart
    │   │   ├── harmonic_field.dart
    │   │   └── note_model.dart
    │   ├── screens/
    │   │   ├── harmony_screen.dart
    │   │   ├── home_screen.dart
    │   │   └── tempo_screen.dart
    │   └── widgets/
    │       ├── circular_chord_wheel.dart
    │       └── playback_options.dart
    ├── login/
    │   ├── bloc/
    │   │   ├── auth_bloc.dart
    │   │   ├── auth_event.dart
    │   │   └── auth_state.dart
    │   ├── data/
    │   │   └── auth_provider.dart
    │   └── screens/
    │       ├── login_screen.dart
    │       ├── profile_screen.dart
    │       └── register_screen.dart
    └── shapes/
        ├── bloc/
        │   ├── shapes_bloc.dart
        │   ├── shapes_event.dart
        │   └── shapes_state.dart
        ├── data/
        │   └── shape_provider.dart
        ├── models/
        │   └── guitar_shape.dart
        ├── screens/
        │   ├── chord_shapes_screen.dart
        │   ├── create_shape_screen.dart
        │   └── shape_details_screen.dart
        └── widgets/
            ├── guitar_shape_diagram.dart
            └── guitar_shape_editor.dart
```

Outros arquivos e diretórios relevantes:

```text
assets/
├── audio/notes/           # Arquivos WAV das notas musicais
└── images/guitar_logo.png
android/app/google-services.json
firebase.json
pubspec.yaml
README.md
```

## Persistência e segurança

Os campos harmônicos e os áudios são recursos locais incluídos no aplicativo. As contas são gerenciadas pelo Firebase Authentication, enquanto as Shapes públicas e personalizadas são armazenadas no Cloud Firestore.

### Organização do Firestore

```text
Cloud Firestore
├── default_shapes/                 # Coleção pública
│   ├── c_open
│   ├── c_barre_3
│   └── c_barre_8
└── users/
    └── {uid}/                      # Identificador do Firebase Authentication
        └── shapes/                 # Subcoleção privada
            └── {shapeId}
```

Cada documento de Shape possui os seguintes campos:

| Campo | Tipo no Firestore | Descrição |
| --- | --- | --- |
| `chordName` | String | Identificador do acorde, por exemplo `C` |
| `name` | String | Nome da Shape |
| `positionLabel` | String | Descrição da posição |
| `baseFret` | Número inteiro | Primeira casa representada no diagrama |
| `frets` | Array | Seis posições absolutas, na ordem E–A–D–G–B–e |

Em `frets`, `null` indica corda abafada, `0` indica corda solta e um inteiro positivo representa a casa pressionada. Por exemplo, `[null, 3, 2, 0, 1, 0]` representa a posição aberta de Dó Maior.

O identificador da Shape corresponde ao ID do documento. A associação de uma Shape privada ao proprietário é dada pelo UID presente no caminho da subcoleção.

### Autorização

- A coleção pública permite leitura por visitantes e usuários autenticados, mas não permite gravação pelo cliente.
- As Shapes privadas são acessíveis apenas ao usuário autenticado cujo UID corresponde ao caminho do documento.
- As regras do Firestore aplicam a autorização no servidor, independentemente da proteção de rotas implementada na interface.
- A senha é gerenciada pelo Firebase Authentication e não é armazenada como um campo dos documentos de Shapes.

## Instalação e execução

### 1. Pré-requisitos

- [Git](https://git-scm.com/downloads).
- [Flutter SDK](https://docs.flutter.dev/install), preferencialmente na versão 3.38.9 utilizada no projeto, com o Dart incluído.

Verifique o ambiente:

```bash
flutter --version
flutter doctor
flutter devices
```

### 2. Clonar o repositório

```bash
git clone https://github.com/nathrod/assistive-harmony-system.git
cd assistive-harmony-system
```

Caso tenha recebido o código-fonte em ZIP, extraia-o e abra o terminal na pasta que contém `pubspec.yaml`, em vez de clonar o repositório.

### 3. Instalar dependências

```bash
flutter pub get
```

### 4. Executar no navegador

```bash
flutter run -d chrome
```

A janela do Chrome será aberta com o aplicativo. Não é necessário criar um projeto Firebase próprio para testar com a configuração já incluída no repositório.

Os arquivos `lib/firebase_options.dart`, `firebase.json` e `android/app/google-services.json` estão versionados. Eles contêm configuração do aplicativo cliente, não credenciais administrativas. 

Para testar a área privada, crie uma conta própria pela tela de cadastro. Não é necessário receber credenciais de administração do Firebase ou acessar o console. Use dados de teste.

### 5. Roteiro rápido de utilização

1. Abra um campo harmônico e selecione um acorde.
2. Experimente Arpejo e Strumming.
3. Acesse o controle de velocidade e altere o BPM do Arpejo.
4. Consulte as Shapes públicas selecionando o acorde C.
5. Crie uma conta ou faça login para cadastrar uma Shape personalizada.
6. Abra a Shape criada, reproduza o áudio, edite as posições e confira a persistência após reiniciar a aplicação.
7. Exclua a Shape quando não precisar mais dela.

## Configuração de um Firebase independente

### 1. Criar e configurar o projeto

1. Acesse o [Firebase Console](https://console.firebase.google.com/) e crie um projeto.
2. Habilite o provedor **E-mail/senha** em Authentication → Sign-in method.
3. Crie um banco Cloud Firestore padrão (`(default)`) em modo de produção.
4. Em Authentication → Settings → Authorized domains, verifique se `localhost` está autorizado quando necessário para os fluxos de autenticação na execução local.
5. Instale a [Firebase CLI](https://firebase.google.com/docs/cli) e execute, na raiz do projeto:

```bash
firebase login
dart pub global activate flutterfire_cli
flutterfire configure --project=SEU_ID_DO_PROJETO --platforms=web
```

Substitua `SEU_ID_DO_PROJETO` pelo identificador do seu projeto Firebase. Certifique-se de selecionar o novo projeto, não o projeto acadêmico original, caso a CLI ofereça reaproveitar uma configuração existente. Se o comando `flutterfire` não for reconhecido, inclua o diretório de executáveis globais do Dart no PATH.

O comando acima configura a plataforma Web. Para outras plataformas, selecione-as também na configuração do FlutterFire e siga os requisitos específicos de cada uma.

### 2. Publicar as regras do Firestore

O arquivo `firestore.rules` não está versionado nesta entrega. Para reproduzir a política de acesso do projeto, abra Firestore Database → Rules no console do seu próprio projeto e publique as seguintes regras:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /default_shapes/{shapeId} {
      allow read: if true;
      allow write: if false;
    }

    match /users/{userId}/shapes/{shapeId} {
      allow read, create, update, delete:
        if request.auth != null && request.auth.uid == userId;
    }

    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

Essas regras restringem o acesso por proprietário, mas não implementam validação detalhada do esquema dos documentos. Não utilize regras abertas de leitura e escrita para dados privados.

### 3. Cadastrar as Shapes públicas iniciais

No console do Firestore, crie a coleção `default_shapes` e adicione os documentos a seguir. Utilize os tipos indicados na seção de persistência, com `frets` como array (não como texto). O cadastro pelo console é administrativo; a escrita pelo aplicativo permanece bloqueada pelas regras.

| ID do documento | `chordName` | `name` | `positionLabel` | `baseFret` | `frets` |
| --- | --- | --- | --- | ---: | --- |
| `c_open` | C | C aberto | Aberto | 1 | `[null, 3, 2, 0, 1, 0]` |
| `c_barre_3` | C | C com pestana — 3ª casa | 3ª casa | 3 | `[null, 3, 5, 5, 5, 3]` |
| `c_barre_8` | C | C com pestana — 8ª casa | 8ª casa | 8 | `[8, 10, 10, 9, 8, 8]` |

Os nomes descritivos podem ser personalizados; preserve os campos, os tipos e as posições para reproduzir os diagramas. As coleções privadas são criadas quando o usuário salva suas Shapes; não é necessário cadastrar usuários ou documentos privados manualmente.

Depois de configurar o novo projeto, execute:

```bash
flutter pub get
flutter run -d chrome
```

Referências oficiais: [Firebase no Flutter](https://firebase.google.com/docs/flutter/setup?hl=pt-br), [autenticação por e-mail e senha](https://firebase.google.com/docs/auth/flutter/password-auth?hl=pt-br) e [regras de segurança do Firestore](https://firebase.google.com/docs/firestore/security/get-started?hl=pt-br).

## Testes e validação

Comandos utilizados:

```bash
flutter analyze
flutter test
```

Na validação final realizada no ambiente de desenvolvimento, a análise estática não apresentou problemas e o teste automatizado existente foi aprovado (1 teste). A cobertura automatizada ainda é limitada; os fluxos integrados foram avaliados principalmente por testes funcionais manuais na versão Web.

| Fluxo | Validação funcional manual |
| --- | --- |
| Navegação e seleção de campos harmônicos | Aprovado |
| Arpejo, Strumming e alteração de BPM | Aprovado |
| Cadastro, login, recuperação de senha e logout | Aprovado |
| Consulta pública e CRUD de Shapes personalizadas | Aprovado |
| Persistência e isolamento entre contas | Aprovado |
| Reprodução de Shapes e tratamento de falhas | Aprovado |
| Controle de reproduções simultâneas | Aprovado |

## Limitações atuais

- O catálogo público contém apenas três posições do acorde C, embora seja possível cadastrar Shapes personalizadas para os acordes disponíveis no aplicativo.
- Os campos harmônicos são definidos localmente e se concentram nos sete campos maiores naturais.
- O editor não verifica automaticamente se a combinação de posições corresponde musicalmente ao acorde selecionado; uma Shape pode ser salva com notas incompatíveis com seu rótulo.
- Os diagramas utilizam representação simplificada, sem identificação completa das cordas, numeração individual de todas as casas ou diferenciação visual da pestana inicial.
- O BPM controla somente o intervalo entre notas do Arpejo. O Strumming e a reprodução de Shapes utilizam intervalo fixo de 55 ms; não há metrônomo independente.
- Seis amostras WAV foram geradas por transposição de gravações existentes, com alteração da duração original. A precisão da afinação de todo o conjunto não foi avaliada instrumentalmente.
- A autenticação e a persistência em nuvem dependem da disponibilidade e configuração do Firebase.
- A validação funcional final se concentra na versão Web, não há confirmação equivalente de testes em todas as plataformas suportadas pelo Flutter.
- A cobertura de testes automatizados é inicial e não inclui uma suíte completa de testes de integração do Firebase.

## Melhorias futuras

- Expandir o catálogo de Shapes públicas e os campos harmônicos disponíveis.
- Implementar validação musical das posições cadastradas e identificação automática das notas da Shape.
- Aprimorar os diagramas com numeração das casas, identificação das cordas e representação diferenciada da pestana inicial.
- Consolidar cores, tipografia e estilos no tema global do aplicativo.
- Ampliar os recursos rítmicos, incluindo progressões harmônicas e reprodução em loop.
- Explorar representações interativas de teclado e do braço do violão.
- Avaliar o uso de inteligência artificial para sugestões harmônicas.
- Aprimorar a biblioteca de amostras sonoras e verificar sua afinação.
- Ampliar os testes unitários, de widgets e de integração, incluindo validação em Android e outras plataformas.
- Versionar as regras de segurança e automatizar a carga inicial das Shapes públicas para facilitar a reprodução do ambiente.

## Autoria

**Nathalia Rodrigues** - Universidade Estadual de Campinas (UNICAMP), Faculdade de Tecnologia.

GitHub: [nathrod](https://github.com/nathrod)
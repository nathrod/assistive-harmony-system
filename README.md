# Desenvolvimento de um Sistema de Harmonia Assistida para Redução da Carga Cognitiva no Canto com Acompanhamento Musical

Fase 1 (MVP).

## Estrutura do Projeto

```text
lib/
├── main.dart                              # Entry point + injeção do BLoC
├── app.dart                               # MaterialApp.router + tema global
│
├── core/
│   ├── constants/
│   │   ├── app_constants.dart             # Constantes globais da aplicação
│   │   └── app_router.dart                # Configuração de rotas com go_router
│   │
│   ├── themes/
│   │   └── app_theme.dart                 # Tema global da aplicação
│   │
│   └── widgets/
│       └── app_bottom_navigation_bar.dart # Barra de navegação principal
│
└── features/
    └── harmony/
        ├── bloc/
        │   ├── harmony_bloc.dart           # Processamento dos eventos e regras de estado
        │   ├── harmony_event.dart          # Eventos da funcionalidade Harmony
        │   └── harmony_state.dart          # Estado da funcionalidade Harmony
        │
        ├── controllers/
        │   └── harmony_controller.dart     # LEGADO: ChangeNotifier em processo de remoção
        │
        ├── data/
        │   ├── harmonic_field_provider.dart # Data Provider dos campos harmônicos
        │   ├── harmonic_fields.dart         # Dados dos campos harmônicos
        │   └── audio_service.dart           # Reprodução de notas e acordes
        │
        ├── models/
        │   ├── note_model.dart             # Enum Note + informações das notas
        │   ├── chord_model.dart            # Modelo de acorde
        │   └── harmonic_field.dart         # Modelo de campo harmônico
        │
        ├── screens/
        │   ├── home_screen.dart            # Listagem dos campos harmônicos
        │   └── harmony_screen.dart         # Exploração do campo harmônico
        │
        └── widgets/
            ├── circular_chord_wheel.dart   # Roda circular de acordes
            └── playback_options.dart       # Controles de arpejo e strumming
```

```text
┌─────────────────────────────────────┐
│         INTERFACE GRÁFICA           │
│                                     │
│ screens/                            │
│ widgets/                            │
│ core/widgets/                       │
└──────────────────┬──────────────────┘
                   │
                   │ Events
                   ▼
┌─────────────────────────────────────┐
│                BLoC                 │
│                                     │
│ harmony_event.dart                  │
│ harmony_bloc.dart                   │
│ harmony_state.dart                  │
└──────────────────┬──────────────────┘
                   │
                   ▼
┌─────────────────────────────────────┐
│           DATA PROVIDER             │
│                                     │
│ harmonic_field_provider.dart        │
│ harmonic_fields.dart                │
│ audio_service.dart                  │
└─────────────────────────────────────┘
```

## Configuração

### 1. Instalar dependências

```bash
flutter pub get
```

### 2. Executar

```bash
flutter run
```

## Funcionalidades do MVP

| Feature | Status |
|---------|--------|
| Lista de 5 campos harmônicos | ✅ |
| Roda circular com acordes | ✅ |
| Toggle acordes externos (+) | ✅ |
| Seleção de acorde com highlight | ✅ |
| Painel strumming / arpejo | ✅ |
| Reprodução de áudio (notas WAV) | ✅ |
| Navegação com go_router | ✅ |
| Gerenciamento de estado (Provider) | ✅ |
| Tema minimalista | ✅ |
| Permissões de áudio (Android + iOS) | ✅ |

## Dependências

```yaml
provider: ^6.1.2        # Gerenciamento de estado
just_audio: ^0.9.36     # Reprodução de áudio
go_router: ^13.2.0      # Navegação declarativa
```

## Fases Futuras

- [ ] Fase 2: Progressões harmônicas + loop
- [ ] Fase 3: Piano visual / braço de violão
- [ ] Fase 4: IA para sugestão harmônica

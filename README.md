# Desenvolvimento de um Sistema de Harmonia Assistida para Redução da Carga Cognitiva no Canto com Acompanhamento Musical

Fase 1 (MVP).

## Estrutura do Projeto

```
lib/
├── main.dart                        # Entry point + Provider setup
├── app.dart                         # MaterialApp.router + tema
├── core/
│   ├── constants/
│   │   ├── app_constants.dart       # Constantes globais
│   │   └── app_router.dart          # Rotas (go_router)
│   └── themes/
│       └── app_theme.dart           # Tema
└── features/
    └── harmony/
        ├── controllers/
        │   └── harmony_controller.dart   # ChangeNotifier — estado global
        ├── data/
        │   ├── harmonic_fields.dart      # Dados: 5 campos harmônicos
        │   └── audio_service.dart        # Reprodução de notas/acordes
        ├── models/
        │   ├── note_model.dart           # Enum Note + extensões
        │   ├── chord_model.dart          # ChordModel
        │   └── harmonic_field.dart       # HarmonicField
        ├── screens/
        │   ├── home_screen.dart          # Tela 1: lista de campos
        │   └── harmony_screen.dart       # Tela 2: roda + painel
        └── widgets/
            ├── circular_chord_wheel.dart # Roda circular interativa
            └── playback_options.dart     # Painel strumming/arpejo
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

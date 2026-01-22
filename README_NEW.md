# Reader Narrator Android (Flutter) - Versão Refatorada

Aplicativo Flutter para Android que lê PDF/DOCX, realiza OCR por foto e PDF escaneado, e narra via TTS.

## 🎯 Melhorias Implementadas

### ✅ Arquitetura
- **Clean Architecture** com separação de camadas
- **Estrutura modular** (core, data, presentation)
- **Separação de responsabilidades** (services, providers, widgets)

### ✅ Gerenciamento de Estado
- **Riverpod** para gerenciamento de estado robusto
- **Providers** organizados e reutilizáveis
- **Estado imutável** com Freezed

### ✅ Qualidade de Código
- **Tratamento de erros** com Result pattern
- **Logging** estruturado
- **Análise estática** com very_good_analysis
- **Testes unitários** básicos

### ✅ Internacionalização
- **i18n** com suporte a português e inglês
- **Arquivos ARB** para traduções

### ✅ UI/UX
- **Widgets reutilizáveis** e componentes
- **Temas claro e escuro**
- **Loading overlays** melhorados

### ✅ Performance
- **Isolates** preparados para OCR pesado
- **Otimizações** de processamento

## 📁 Estrutura do Projeto

```
lib/
├── core/
│   ├── constants/         # Constantes da aplicação
│   ├── errors/            # Exceções e Result pattern
│   └── utils/             # Utilitários (logger, text utils)
├── data/
│   ├── models/            # Modelos de dados (Freezed)
│   └── services/          # Serviços (PDF, DOCX, OCR, TTS, Storage)
├── presentation/
│   ├── pages/             # Telas da aplicação
│   ├── providers/         # Riverpod providers
│   ├── theme/             # Temas da aplicação
│   └── widgets/           # Widgets reutilizáveis
├── l10n/                  # Internacionalização
└── main.dart / main_new.dart
```

## 🚀 Como Executar

1. **Instalar dependências:**
   ```bash
   flutter pub get
   ```

2. **Gerar código (Freezed, Riverpod, JSON):**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

3. **Gerar arquivos de plataforma Android (primeira vez):**
   ```bash
   flutter create .
   ```

4. **Configurar permissões** em `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <uses-permission android:name="android.permission.CAMERA" />
   ```

5. **Executar:**
   ```bash
   flutter run
   ```

## 🧪 Testes

Execute os testes com:
```bash
flutter test
```

## 📦 Dependências Principais

- **flutter_riverpod**: Gerenciamento de estado
- **freezed**: Modelos imutáveis
- **logger**: Logging estruturado
- **google_mlkit_text_recognition**: OCR
- **flutter_tts**: Text-to-Speech
- **syncfusion_flutter_pdf**: Manipulação de PDF

## 🔧 Análise de Código

Execute a análise estática:
```bash
flutter analyze
```

## 📝 Notas

- O arquivo `main.dart` original foi preservado
- O novo código está em `main_new.dart` e `lib/presentation/pages/reader_page.dart`
- Após gerar o código com build_runner, renomeie `main_new.dart` para `main.dart`
- Todos os serviços estão desacoplados e testáveis
- UI totalmente refatorada com widgets reutilizáveis

## 🎨 Features

- ✅ Extração de texto de PDF/DOCX
- ✅ OCR de fotos capturadas
- ✅ OCR de PDFs escaneados (página por página)
- ✅ Narração TTS com controles avançados
- ✅ Histórico de sessões persistente
- ✅ Busca por palavras nas páginas
- ✅ Retomada de leitura
- ✅ Temas claro/escuro
- ✅ Internacionalização (PT/EN)

## 📄 Licença

Este projeto é de código aberto e está disponível sob a licença MIT.

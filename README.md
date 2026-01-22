# 📱 Reader & Narrator Android

Aplicativo Flutter para Android que lê PDF/DOCX, realiza OCR por foto e PDF escaneado, e narra via TTS com **tradução automática**.

## 🌟 Features

### 📄 Documentos
- ✅ Abrir e extrair texto de PDF e DOCX
- ✅ OCR de PDFs escaneados (página por página)
- ✅ Fotografar páginas e reconhecer texto (OCR)
- ✅ Busca por palavras nas páginas
- ✅ Histórico de sessões

### 🔊 Narração
- ✅ Narração TTS (Text-to-Speech)
- ✅ Controles de velocidade e tom
- ✅ Narrar página individual
- ✅ Narrar tudo do início
- ✅ Continuar do ponto de parada
- ✅ Retomada automática

### 🌐 Tradução Automática (NOVO!)
- ✅ **Fotografar em inglês, narrar em português**
- ✅ **Abrir PDFs em qualquer idioma e narrar traduzido**
- ✅ 10 idiomas suportados (EN, PT, ES, FR, DE, IT, JA, ZH, RU, AR)
- ✅ Tradução automática ao processar documentos
- ✅ Configurações persistentes

### 🎨 Interface
- ✅ Material Design 3
- ✅ Tema claro e escuro
- ✅ Internacionalização (PT/EN)
- ✅ Interface intuitiva

## 📲 Instalação no Celular

### Opção 1: Instalar APK Direto (Mais Fácil)

Será disponibilizado em breve na seção **Releases**.

### Opção 2: Compilar do Código Fonte

#### Requisitos
- Flutter SDK (>=3.3.0)
- Android Studio ou Android SDK
- Git

#### Passos

1. **Clone o repositório:**
```bash
git clone https://github.com/SEU-USUARIO/reader_narrator_android_project.git
cd reader_narrator_android_project
```

2. **Instale as dependências:**
```bash
flutter pub get
```

3. **Gere o código (Freezed, Riverpod, JSON):**
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. **Conecte seu celular Android:**
   - Ative o modo de desenvolvedor
   - Ative a depuração USB
   - Conecte via USB

5. **Verifique se o dispositivo foi detectado:**
```bash
flutter devices
```

6. **Execute o app:**
```bash
flutter run
```

### Opção 3: Gerar APK para Instalar

1. **Gere o APK:**
```bash
flutter build apk --release
```

2. **O APK estará em:**
```
build/app/outputs/flutter-apk/app-release.apk
```

3. **Transfira para o celular e instale**

## 🚀 Como Usar

### Tradução Automática (Inglês → Português)

1. Abra o app
2. Ative o switch **"Tradução Automática"**
3. Configure:
   - Idioma de origem: 🇺🇸 **Inglês**
   - Traduzir para: 🇧🇷 **Português**
4. Use qualquer função:
   - **"Fotografar e narrar"** - Tire foto de página em inglês
   - **"Abrir PDF/DOCX"** - Selecione arquivo em inglês
   - **"OCR do PDF"** - Processe PDF escaneado em inglês
5. O texto será automaticamente traduzido para português!

### Outras Funcionalidades

- **Buscar:** Digite palavras para encontrar nas páginas
- **Histórico:** Acesse sessões anteriores
- **Velocidade/Tom:** Ajuste a narração
- **Continuar do ponto:** Retome de onde parou

## 📋 Requisitos do Sistema

- Android 5.0 (API 21) ou superior
- Câmera (para OCR de fotos)
- Conexão com internet (para tradução)
- ~50 MB de espaço livre

## 🏗️ Arquitetura

O projeto segue **Clean Architecture** com:
- **Core:** Constantes, erros, utilitários
- **Data:** Modelos, serviços (PDF, DOCX, OCR, TTS, Storage, Translation)
- **Presentation:** Páginas, providers (Riverpod), widgets

## 🔧 Tecnologias

- **Flutter** - Framework UI
- **Riverpod** - Gerenciamento de estado
- **Freezed** - Modelos imutáveis
- **Google ML Kit** - OCR
- **Flutter TTS** - Text-to-Speech
- **Syncfusion PDF** - Manipulação de PDF
- **Translator** - Tradução automática

## 📝 Licença

Este projeto é open source.

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:
- Reportar bugs
- Sugerir novas features
- Enviar pull requests

## 📞 Suporte

Para problemas ou dúvidas, abra uma issue no GitHub.

---

**Desenvolvido com ❤️ usando Flutter**

5) Garanta minSdkVersion 21 em android/app/build.gradle (ou build.gradle.kts).

6) Rode:
   flutter run

## Dicas de uso
- PDF com texto selecionável: "Abrir PDF/DOCX"
- PDF escaneado: abra o PDF e depois use "OCR do PDF (escaneado)"
- Livro/página física: "Fotografar e narrar"


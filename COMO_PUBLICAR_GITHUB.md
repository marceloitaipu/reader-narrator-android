# 📦 Como Publicar no GitHub e Instalar no Celular

## 1️⃣ Preparar o Repositório Git

### Inicializar Git (se ainda não foi feito)

```bash
cd c:\reader_narrator_android_project
git init
```

### Adicionar todos os arquivos

```bash
git add .
```

### Fazer o primeiro commit

```bash
git commit -m "Initial commit: Reader & Narrator Android com tradução automática"
```

## 2️⃣ Criar Repositório no GitHub

1. Acesse [github.com](https://github.com)
2. Faça login na sua conta
3. Clique no botão **"+"** no canto superior direito
4. Selecione **"New repository"**
5. Preencha:
   - **Repository name:** `reader-narrator-android`
   - **Description:** "Leitor de PDF/DOCX com OCR e narração TTS, incluindo tradução automática"
   - **Public** ou **Private** (sua escolha)
   - **NÃO** marque "Initialize with README" (já temos um)
6. Clique em **"Create repository"**

## 3️⃣ Conectar e Fazer Upload

### Adicionar repositório remoto

```bash
git remote add origin https://github.com/SEU-USUARIO/reader-narrator-android.git
```

### Fazer push

```bash
git branch -M main
git push -u origin main
```

## 4️⃣ Gerar APK para Instalação

### Gerar APK de Release

```bash
flutter build apk --release
```

O APK estará em:
```
build/app/outputs/flutter-apk/app-release.apk
```

### Gerar APK de Debug (para testes)

```bash
flutter build apk --debug
```

## 5️⃣ Criar Release no GitHub

1. No GitHub, vá para o seu repositório
2. Clique em **"Releases"** (à direita)
3. Clique em **"Create a new release"**
4. Preencha:
   - **Tag version:** `v1.0.0`
   - **Release title:** `v1.0.0 - Primeira versão com tradução`
   - **Description:**
     ```
     ## Features
     - Leitura de PDF/DOCX
     - OCR de fotos e PDFs escaneados
     - Narração TTS
     - 🌐 Tradução automática (EN→PT e mais 10 idiomas)
     - Busca e histórico
     
     ## Como Instalar
     1. Baixe o arquivo APK abaixo
     2. No celular, ative "Fontes desconhecidas" nas configurações
     3. Instale o APK
     ```
5. Em **"Attach binaries"**, faça upload do arquivo:
   - `app-release.apk` (renomeie para `reader-narrator-v1.0.0.apk`)
6. Clique em **"Publish release"**

## 6️⃣ Instalar no Celular

### Método 1: Download Direto do GitHub

1. No celular, acesse o GitHub pelo navegador
2. Vá até o repositório
3. Clique em **"Releases"**
4. Baixe o APK
5. Abra o arquivo baixado
6. Se aparecer aviso de segurança:
   - Vá em **Configurações → Segurança**
   - Ative **"Fontes desconhecidas"** ou **"Instalar apps desconhecidos"**
7. Instale o app

### Método 2: Via ADB (USB)

1. **No computador:**
```bash
# Ative depuração USB no celular
# Conecte o celular via USB

adb install build/app/outputs/flutter-apk/app-release.apk
```

### Método 3: Transferir e Instalar

1. Transfira o APK para o celular (via cabo USB, WhatsApp, Drive, etc.)
2. No celular, use um gerenciador de arquivos
3. Localize o APK
4. Toque para instalar

## 7️⃣ Comandos Úteis

### Verificar status do Git

```bash
git status
```

### Ver diferenças

```bash
git diff
```

### Adicionar mais mudanças

```bash
git add .
git commit -m "Sua mensagem aqui"
git push
```

### Criar nova branch para features

```bash
git checkout -b feature/nova-funcionalidade
# Faça suas mudanças
git add .
git commit -m "Adiciona nova funcionalidade"
git push -u origin feature/nova-funcionalidade
```

## 8️⃣ Checklist Final

Antes de publicar, verifique:

- [ ] Todos os arquivos gerados (*.g.dart, *.freezed.dart) estão no .gitignore
- [ ] README.md está atualizado
- [ ] Testes estão passando (`flutter test`)
- [ ] App compila sem erros (`flutter build apk`)
- [ ] Permissões estão configuradas no AndroidManifest.xml
- [ ] Versão está correta no pubspec.yaml
- [ ] Não há informações sensíveis no código

## 9️⃣ Próximos Passos

### Melhorias Futuras

- [ ] Publicar na Google Play Store
- [ ] Adicionar screenshots no README
- [ ] Configurar CI/CD (GitHub Actions)
- [ ] Adicionar mais testes
- [ ] Criar vídeo demonstrativo

### Para Publicar na Play Store

1. Crie uma conta de desenvolvedor Google Play (US$ 25)
2. Configure assinatura do app:
   ```bash
   keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
3. Configure `android/key.properties`
4. Build release assinado:
   ```bash
   flutter build appbundle
   ```
5. Faça upload na Play Console

## 🎉 Pronto!

Agora seu app está no GitHub e pode ser instalado em qualquer celular Android!

### Links Úteis

- Repositório: `https://github.com/SEU-USUARIO/reader-narrator-android`
- Releases: `https://github.com/SEU-USUARIO/reader-narrator-android/releases`
- APK: `https://github.com/SEU-USUARIO/reader-narrator-android/releases/download/v1.0.0/reader-narrator-v1.0.0.apk`

---

**Dica:** Compartilhe o link do release diretamente para facilitar a instalação!

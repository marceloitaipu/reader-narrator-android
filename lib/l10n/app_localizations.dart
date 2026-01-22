import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
    Locale('pt', 'BR')
  ];

  /// No description provided for @appTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Leitor & Narrador'**
  String get appTitle;

  /// No description provided for @newSession.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nova sessão'**
  String get newSession;

  /// No description provided for @history.
  ///
  /// In pt_BR, this message translates to:
  /// **'Histórico'**
  String get history;

  /// No description provided for @openFile.
  ///
  /// In pt_BR, this message translates to:
  /// **'Abrir PDF/DOCX'**
  String get openFile;

  /// No description provided for @capturePhoto.
  ///
  /// In pt_BR, this message translates to:
  /// **'Fotografar (OCR)'**
  String get capturePhoto;

  /// No description provided for @captureAndSpeak.
  ///
  /// In pt_BR, this message translates to:
  /// **'Fotografar e narrar'**
  String get captureAndSpeak;

  /// No description provided for @ocrPdf.
  ///
  /// In pt_BR, this message translates to:
  /// **'OCR do PDF (escaneado)'**
  String get ocrPdf;

  /// No description provided for @cancelOcr.
  ///
  /// In pt_BR, this message translates to:
  /// **'Cancelar OCR PDF'**
  String get cancelOcr;

  /// No description provided for @currentFile.
  ///
  /// In pt_BR, this message translates to:
  /// **'Arquivo: {fileName}'**
  String currentFile(Object fileName);

  /// No description provided for @sessionTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Título da sessão (histórico)'**
  String get sessionTitle;

  /// No description provided for @appendCapturedText.
  ///
  /// In pt_BR, this message translates to:
  /// **'Anexar páginas fotografadas ao texto atual'**
  String get appendCapturedText;

  /// No description provided for @searchPages.
  ///
  /// In pt_BR, this message translates to:
  /// **'Buscar nas páginas'**
  String get searchPages;

  /// No description provided for @searchHint.
  ///
  /// In pt_BR, this message translates to:
  /// **'Ex.: \"capítulo\", \"dosagem\"...'**
  String get searchHint;

  /// No description provided for @searchDisabled.
  ///
  /// In pt_BR, this message translates to:
  /// **'Busca: desativada'**
  String get searchDisabled;

  /// No description provided for @searchResults.
  ///
  /// In pt_BR, this message translates to:
  /// **'Resultados: {count}'**
  String searchResults(Object count);

  /// No description provided for @speakResult.
  ///
  /// In pt_BR, this message translates to:
  /// **'Narrar resultado'**
  String get speakResult;

  /// No description provided for @previous.
  ///
  /// In pt_BR, this message translates to:
  /// **'Anterior'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In pt_BR, this message translates to:
  /// **'Próximo'**
  String get next;

  /// No description provided for @speechRate.
  ///
  /// In pt_BR, this message translates to:
  /// **'Velocidade'**
  String get speechRate;

  /// No description provided for @pitch.
  ///
  /// In pt_BR, this message translates to:
  /// **'Tom'**
  String get pitch;

  /// No description provided for @speakAll.
  ///
  /// In pt_BR, this message translates to:
  /// **'Narrar tudo (do início)'**
  String get speakAll;

  /// No description provided for @continueReading.
  ///
  /// In pt_BR, this message translates to:
  /// **'Continuar do ponto'**
  String get continueReading;

  /// No description provided for @stop.
  ///
  /// In pt_BR, this message translates to:
  /// **'Parar'**
  String get stop;

  /// No description provided for @visiblePages.
  ///
  /// In pt_BR, this message translates to:
  /// **'Páginas visíveis: {visible} / {total}'**
  String visiblePages(Object total, Object visible);

  /// No description provided for @resumePoint.
  ///
  /// In pt_BR, this message translates to:
  /// **'Retomar: pág {page}, bloco {chunk}'**
  String resumePoint(Object chunk, Object page);

  /// No description provided for @page.
  ///
  /// In pt_BR, this message translates to:
  /// **'Página {number}'**
  String page(Object number);

  /// No description provided for @deletePage.
  ///
  /// In pt_BR, this message translates to:
  /// **'Excluir página'**
  String get deletePage;

  /// No description provided for @resumeFromHere.
  ///
  /// In pt_BR, this message translates to:
  /// **'Retomar a partir daqui'**
  String get resumeFromHere;

  /// No description provided for @emptyContent.
  ///
  /// In pt_BR, this message translates to:
  /// **'Sem conteúdo ainda (abra um arquivo ou use OCR).'**
  String get emptyContent;

  /// No description provided for @emptyHistory.
  ///
  /// In pt_BR, this message translates to:
  /// **'Histórico vazio. Abra um arquivo ou faça OCR para salvar.'**
  String get emptyHistory;

  /// No description provided for @ocrProgress.
  ///
  /// In pt_BR, this message translates to:
  /// **'OCR do PDF: página {current} de {total}'**
  String ocrProgress(Object current, Object total);

  /// No description provided for @noFile.
  ///
  /// In pt_BR, this message translates to:
  /// **'Nenhum arquivo'**
  String get noFile;

  /// No description provided for @translationTitle.
  ///
  /// In pt_BR, this message translates to:
  /// **'Tradução Automática'**
  String get translationTitle;

  /// No description provided for @sourceLanguage.
  ///
  /// In pt_BR, this message translates to:
  /// **'Idioma de origem:'**
  String get sourceLanguage;

  /// No description provided for @targetLanguage.
  ///
  /// In pt_BR, this message translates to:
  /// **'Traduzir para:'**
  String get targetLanguage;

  /// No description provided for @translationInfo.
  ///
  /// In pt_BR, this message translates to:
  /// **'O texto será traduzido automaticamente ao abrir arquivos ou fotografar páginas'**
  String get translationInfo;

  /// No description provided for @translatedSuccess.
  ///
  /// In pt_BR, this message translates to:
  /// **'Texto traduzido de {from} para {to}'**
  String translatedSuccess(Object from, Object to);

  /// No description provided for @translationFailed.
  ///
  /// In pt_BR, this message translates to:
  /// **'Falha na tradução: {error}'**
  String translationFailed(Object error);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Chambita'**
  String get appTitle;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @wait.
  ///
  /// In es, this message translates to:
  /// **'Un momento…'**
  String get wait;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Agregar'**
  String get add;

  /// No description provided for @remove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get remove;

  /// No description provided for @done.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get done;

  /// No description provided for @optional.
  ///
  /// In es, this message translates to:
  /// **'(opcional)'**
  String get optional;

  /// No description provided for @errorNetwork.
  ///
  /// In es, this message translates to:
  /// **'No pudimos conectarnos con Chambita. Revisa tu conexión e inténtalo de nuevo.'**
  String get errorNetwork;

  /// No description provided for @errorUnexpected.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado. Inténtalo de nuevo.'**
  String get errorUnexpected;

  /// No description provided for @welcomeTagline.
  ///
  /// In es, this message translates to:
  /// **'Tu primera experiencia profesional, verificable.'**
  String get welcomeTagline;

  /// No description provided for @welcomeBenefitProjects.
  ///
  /// In es, this message translates to:
  /// **'Proyectos reales de emprendedores de Lima'**
  String get welcomeBenefitProjects;

  /// No description provided for @welcomeBenefitPayment.
  ///
  /// In es, this message translates to:
  /// **'Pago protegido hasta que el cliente apruebe tu entrega'**
  String get welcomeBenefitPayment;

  /// No description provided for @welcomeBenefitCertificates.
  ///
  /// In es, this message translates to:
  /// **'Certificados de experiencia verificables en blockchain'**
  String get welcomeBenefitCertificates;

  /// No description provided for @createAccount.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get createAccount;

  /// No description provided for @haveAccount.
  ///
  /// In es, this message translates to:
  /// **'Ya tengo cuenta'**
  String get haveAccount;

  /// No description provided for @signUpStep.
  ///
  /// In es, this message translates to:
  /// **'Paso {step} de 3'**
  String signUpStep(int step);

  /// No description provided for @signUpIntro.
  ///
  /// In es, this message translates to:
  /// **'Regístrate como estudiante para postular a proyectos.'**
  String get signUpIntro;

  /// No description provided for @fullName.
  ///
  /// In es, this message translates to:
  /// **'Nombre completo'**
  String get fullName;

  /// No description provided for @institutionalEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo institucional'**
  String get institutionalEmail;

  /// No description provided for @institutionalEmailHint.
  ///
  /// In es, this message translates to:
  /// **'Usa el correo de tu universidad para obtener la insignia de estudiante verificado.'**
  String get institutionalEmailHint;

  /// No description provided for @email.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get email;

  /// No description provided for @password.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// No description provided for @passwordLength.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 8 caracteres.'**
  String get passwordLength;

  /// No description provided for @acceptTerms.
  ///
  /// In es, this message translates to:
  /// **'Acepto los'**
  String get acceptTerms;

  /// No description provided for @termsLink.
  ///
  /// In es, this message translates to:
  /// **'términos y condiciones'**
  String get termsLink;

  /// No description provided for @continueAction.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueAction;

  /// No description provided for @businessHint.
  ///
  /// In es, this message translates to:
  /// **'¿Tienes un negocio? Publica proyectos desde la aplicación web de Chambita.'**
  String get businessHint;

  /// No description provided for @validationRequired.
  ///
  /// In es, this message translates to:
  /// **'Este dato es obligatorio.'**
  String get validationRequired;

  /// No description provided for @validationEmail.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un correo válido.'**
  String get validationEmail;

  /// No description provided for @validationTerms.
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar los términos y condiciones.'**
  String get validationTerms;

  /// No description provided for @validationCycle.
  ///
  /// In es, this message translates to:
  /// **'Entre 1 y 14.'**
  String get validationCycle;

  /// No description provided for @validationSkills.
  ///
  /// In es, this message translates to:
  /// **'Agrega al menos una habilidad.'**
  String get validationSkills;

  /// No description provided for @validationCategories.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos una categoría.'**
  String get validationCategories;

  /// No description provided for @validationLink.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un enlace completo que empiece con https://'**
  String get validationLink;

  /// No description provided for @validationPrice.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un precio entre S/ 1 y S/ 99,999.'**
  String get validationPrice;

  /// No description provided for @validationDays.
  ///
  /// In es, this message translates to:
  /// **'Entre 1 y 180 días.'**
  String get validationDays;

  /// No description provided for @validationBudgetRange.
  ///
  /// In es, this message translates to:
  /// **'El mínimo no puede ser mayor que el máximo.'**
  String get validationBudgetRange;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In es, this message translates to:
  /// **'Verifica tu correo'**
  String get verifyEmailTitle;

  /// No description provided for @checkInbox.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu bandeja'**
  String get checkInbox;

  /// No description provided for @codeSentTo.
  ///
  /// In es, this message translates to:
  /// **'Enviamos un código de 6 dígitos a '**
  String get codeSentTo;

  /// No description provided for @verificationCode.
  ///
  /// In es, this message translates to:
  /// **'Código de verificación'**
  String get verificationCode;

  /// No description provided for @codeExpires.
  ///
  /// In es, this message translates to:
  /// **'El código vence en 15 minutos.'**
  String get codeExpires;

  /// No description provided for @codeIncomplete.
  ///
  /// In es, this message translates to:
  /// **'Ingresa los 6 dígitos del código.'**
  String get codeIncomplete;

  /// No description provided for @verify.
  ///
  /// In es, this message translates to:
  /// **'Verificar'**
  String get verify;

  /// No description provided for @resendCode.
  ///
  /// In es, this message translates to:
  /// **'Reenviar código'**
  String get resendCode;

  /// No description provided for @codeResent.
  ///
  /// In es, this message translates to:
  /// **'Te enviamos un código nuevo.'**
  String get codeResent;

  /// No description provided for @signIn.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get signIn;

  /// No description provided for @welcomeBack.
  ///
  /// In es, this message translates to:
  /// **'Hola de nuevo'**
  String get welcomeBack;

  /// No description provided for @signOut.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get signOut;

  /// No description provided for @invalidCredentials.
  ///
  /// In es, this message translates to:
  /// **'El correo o la contraseña no son correctos.'**
  String get invalidCredentials;

  /// No description provided for @clientsUseWeb.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta es de cliente. Publica y gestiona tus proyectos desde la aplicación web de Chambita.'**
  String get clientsUseWeb;

  /// No description provided for @completeProfileTitle.
  ///
  /// In es, this message translates to:
  /// **'Completa tu perfil'**
  String get completeProfileTitle;

  /// No description provided for @editProfile.
  ///
  /// In es, this message translates to:
  /// **'Editar perfil'**
  String get editProfile;

  /// No description provided for @verifiedStudent.
  ///
  /// In es, this message translates to:
  /// **'Estudiante verificado'**
  String get verifiedStudent;

  /// No description provided for @career.
  ///
  /// In es, this message translates to:
  /// **'Carrera'**
  String get career;

  /// No description provided for @cycle.
  ///
  /// In es, this message translates to:
  /// **'Ciclo'**
  String get cycle;

  /// No description provided for @skills.
  ///
  /// In es, this message translates to:
  /// **'Habilidades'**
  String get skills;

  /// No description provided for @skillHint.
  ///
  /// In es, this message translates to:
  /// **'Por ejemplo: Illustrator'**
  String get skillHint;

  /// No description provided for @serviceCategories.
  ///
  /// In es, this message translates to:
  /// **'Categorías de servicio'**
  String get serviceCategories;

  /// No description provided for @serviceCategoriesHint.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos una para recibir avisos de proyectos afines.'**
  String get serviceCategoriesHint;

  /// No description provided for @bioOptional.
  ///
  /// In es, this message translates to:
  /// **'Sobre ti (opcional)'**
  String get bioOptional;

  /// No description provided for @portfolio.
  ///
  /// In es, this message translates to:
  /// **'Portafolio'**
  String get portfolio;

  /// No description provided for @addWork.
  ///
  /// In es, this message translates to:
  /// **'Agregar un trabajo'**
  String get addWork;

  /// No description provided for @portfolioCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 trabajo en tu portafolio} other{{count} trabajos en tu portafolio}}'**
  String portfolioCount(int count);

  /// No description provided for @saveAndSeeProjects.
  ///
  /// In es, this message translates to:
  /// **'Guardar y ver proyectos'**
  String get saveAndSeeProjects;

  /// No description provided for @noPortfolio.
  ///
  /// In es, this message translates to:
  /// **'Aún no agregas trabajos.'**
  String get noPortfolio;

  /// No description provided for @workTitle.
  ///
  /// In es, this message translates to:
  /// **'Título del trabajo'**
  String get workTitle;

  /// No description provided for @workDescription.
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get workDescription;

  /// No description provided for @workLink.
  ///
  /// In es, this message translates to:
  /// **'Enlace (Behance, Drive, GitHub…)'**
  String get workLink;

  /// No description provided for @removeWork.
  ///
  /// In es, this message translates to:
  /// **'Quitar {title}'**
  String removeWork(String title);

  /// No description provided for @categoryGraphicDesign.
  ///
  /// In es, this message translates to:
  /// **'Diseño gráfico'**
  String get categoryGraphicDesign;

  /// No description provided for @categorySoftware.
  ///
  /// In es, this message translates to:
  /// **'Desarrollo de software'**
  String get categorySoftware;

  /// No description provided for @categoryMarketing.
  ///
  /// In es, this message translates to:
  /// **'Marketing digital'**
  String get categoryMarketing;

  /// No description provided for @categoryCopywriting.
  ///
  /// In es, this message translates to:
  /// **'Redacción'**
  String get categoryCopywriting;

  /// No description provided for @tabProjects.
  ///
  /// In es, this message translates to:
  /// **'Proyectos'**
  String get tabProjects;

  /// No description provided for @tabMyWork.
  ///
  /// In es, this message translates to:
  /// **'Mis trabajos'**
  String get tabMyWork;

  /// No description provided for @tabProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get tabProfile;

  /// No description provided for @searchProjects.
  ///
  /// In es, this message translates to:
  /// **'Buscar proyectos'**
  String get searchProjects;

  /// No description provided for @category.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get category;

  /// No description provided for @allCategories.
  ///
  /// In es, this message translates to:
  /// **'Todas las categorías'**
  String get allCategories;

  /// No description provided for @budget.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto'**
  String get budget;

  /// No description provided for @budgetRange.
  ///
  /// In es, this message translates to:
  /// **'Rango de presupuesto'**
  String get budgetRange;

  /// No description provided for @minimum.
  ///
  /// In es, this message translates to:
  /// **'Mínimo'**
  String get minimum;

  /// No description provided for @maximum.
  ///
  /// In es, this message translates to:
  /// **'Máximo'**
  String get maximum;

  /// No description provided for @applyFilters.
  ///
  /// In es, this message translates to:
  /// **'Aplicar'**
  String get applyFilters;

  /// No description provided for @clearFilters.
  ///
  /// In es, this message translates to:
  /// **'Quitar filtros'**
  String get clearFilters;

  /// No description provided for @sortRecent.
  ///
  /// In es, this message translates to:
  /// **'Más recientes'**
  String get sortRecent;

  /// No description provided for @sortBudget.
  ///
  /// In es, this message translates to:
  /// **'Mayor presupuesto'**
  String get sortBudget;

  /// No description provided for @openProjects.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 proyecto abierto} other{{count} proyectos abiertos}}'**
  String openProjects(int count);

  /// No description provided for @noProjects.
  ///
  /// In es, this message translates to:
  /// **'No hay proyectos con estos filtros'**
  String get noProjects;

  /// No description provided for @widenFilters.
  ///
  /// In es, this message translates to:
  /// **'Prueba ampliar el rango de presupuesto o elegir otra categoría.'**
  String get widenFilters;

  /// No description provided for @noProjectsYet.
  ///
  /// In es, this message translates to:
  /// **'Pronto habrá nuevos proyectos. Te avisaremos.'**
  String get noProjectsYet;

  /// No description provided for @newBadge.
  ///
  /// In es, this message translates to:
  /// **'Nuevo'**
  String get newBadge;

  /// No description provided for @daysCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 día} other{{count} días}}'**
  String daysCount(int count);

  /// No description provided for @proposalsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{sin propuestas} =1{1 propuesta} other{{count} propuestas}}'**
  String proposalsCount(int count);

  /// No description provided for @project.
  ///
  /// In es, this message translates to:
  /// **'Proyecto'**
  String get project;

  /// No description provided for @deadline.
  ///
  /// In es, this message translates to:
  /// **'Plazo'**
  String get deadline;

  /// No description provided for @proposals.
  ///
  /// In es, this message translates to:
  /// **'Propuestas'**
  String get proposals;

  /// No description provided for @description.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get description;

  /// No description provided for @deliverables.
  ///
  /// In es, this message translates to:
  /// **'Entregables'**
  String get deliverables;

  /// No description provided for @requiredSkills.
  ///
  /// In es, this message translates to:
  /// **'Habilidades requeridas'**
  String get requiredSkills;

  /// No description provided for @protectedPaymentNotice.
  ///
  /// In es, this message translates to:
  /// **'Pago protegido. {client} paga al aceptar tu propuesta; el dinero queda retenido y se libera cuando aprueba tu entrega.'**
  String protectedPaymentNotice(String client);

  /// No description provided for @apply.
  ///
  /// In es, this message translates to:
  /// **'Postular'**
  String get apply;

  /// No description provided for @projectClosed.
  ///
  /// In es, this message translates to:
  /// **'Este proyecto ya no recibe propuestas'**
  String get projectClosed;

  /// No description provided for @alreadyApplied.
  ///
  /// In es, this message translates to:
  /// **'Ya enviaste una propuesta'**
  String get alreadyApplied;

  /// No description provided for @sendProposal.
  ///
  /// In es, this message translates to:
  /// **'Enviar propuesta'**
  String get sendProposal;

  /// No description provided for @yourPrice.
  ///
  /// In es, this message translates to:
  /// **'Tu precio (S/)'**
  String get yourPrice;

  /// No description provided for @yourPriceShort.
  ///
  /// In es, this message translates to:
  /// **'Tu precio'**
  String get yourPriceShort;

  /// No description provided for @deadlineDays.
  ///
  /// In es, this message translates to:
  /// **'Plazo (días)'**
  String get deadlineDays;

  /// No description provided for @messageFor.
  ///
  /// In es, this message translates to:
  /// **'Mensaje para {client}'**
  String messageFor(String client);

  /// No description provided for @proposalPayoutNotice.
  ///
  /// In es, this message translates to:
  /// **'Se envían tu perfil y tu portafolio. Recibirás {amount}: la comisión la paga el cliente.'**
  String proposalPayoutNotice(String amount);

  /// No description provided for @proposalSentTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Listo! Tu propuesta fue enviada.'**
  String get proposalSentTitle;

  /// No description provided for @proposalSentText.
  ///
  /// In es, this message translates to:
  /// **'{client} recibirá un aviso. Te avisaremos cuando responda.'**
  String proposalSentText(String client);

  /// No description provided for @status.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get status;

  /// No description provided for @proposalNotChosenNotice.
  ///
  /// In es, this message translates to:
  /// **'Si {client} elige otra propuesta, te avisaremos para que sigas postulando.'**
  String proposalNotChosenNotice(String client);

  /// No description provided for @seeInMyWork.
  ///
  /// In es, this message translates to:
  /// **'Ver en Mis trabajos'**
  String get seeInMyWork;

  /// No description provided for @keepExploring.
  ///
  /// In es, this message translates to:
  /// **'Seguir explorando proyectos'**
  String get keepExploring;

  /// No description provided for @inProgressCount.
  ///
  /// In es, this message translates to:
  /// **'En curso ({count})'**
  String inProgressCount(int count);

  /// No description provided for @proposalsTabCount.
  ///
  /// In es, this message translates to:
  /// **'Propuestas ({count})'**
  String proposalsTabCount(int count);

  /// No description provided for @finishedCount.
  ///
  /// In es, this message translates to:
  /// **'Terminados ({count})'**
  String finishedCount(int count);

  /// No description provided for @noActiveWork.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes trabajos en curso. Postula a un proyecto para empezar.'**
  String get noActiveWork;

  /// No description provided for @noProposals.
  ///
  /// In es, this message translates to:
  /// **'No tienes propuestas en espera.'**
  String get noProposals;

  /// No description provided for @noFinishedWork.
  ///
  /// In es, this message translates to:
  /// **'Aún no terminas trabajos.'**
  String get noFinishedWork;

  /// No description provided for @waitingClientPayment.
  ///
  /// In es, this message translates to:
  /// **'Esperando el pago protegido del cliente'**
  String get waitingClientPayment;

  /// No description provided for @paymentHeldAmount.
  ///
  /// In es, this message translates to:
  /// **'Pago protegido: {amount} retenido'**
  String paymentHeldAmount(String amount);

  /// No description provided for @waitingClientReview.
  ///
  /// In es, this message translates to:
  /// **'Entregado: el cliente está revisando'**
  String get waitingClientReview;

  /// No description provided for @paymentReleasedAmount.
  ///
  /// In es, this message translates to:
  /// **'Pago liberado: {amount}'**
  String paymentReleasedAmount(String amount);

  /// No description provided for @engagementCancelled.
  ///
  /// In es, this message translates to:
  /// **'La contratación fue cancelada antes del pago.'**
  String get engagementCancelled;

  /// No description provided for @deliverInDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Entrega hoy} =1{Entrega en 1 día} other{Entrega en {count} días}}'**
  String deliverInDays(int count);

  /// No description provided for @deadlinePassed.
  ///
  /// In es, this message translates to:
  /// **'El plazo de entrega venció'**
  String get deadlinePassed;

  /// No description provided for @engagement.
  ///
  /// In es, this message translates to:
  /// **'Contratación'**
  String get engagement;

  /// No description provided for @clientName.
  ///
  /// In es, this message translates to:
  /// **'Cliente: {client}'**
  String clientName(String client);

  /// No description provided for @engagementProgress.
  ///
  /// In es, this message translates to:
  /// **'Estado de la contratación'**
  String get engagementProgress;

  /// No description provided for @stepPaid.
  ///
  /// In es, this message translates to:
  /// **'Pagada'**
  String get stepPaid;

  /// No description provided for @stepInProgress.
  ///
  /// In es, this message translates to:
  /// **'En curso'**
  String get stepInProgress;

  /// No description provided for @stepInReview.
  ///
  /// In es, this message translates to:
  /// **'En revisión'**
  String get stepInReview;

  /// No description provided for @stepCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completada'**
  String get stepCompleted;

  /// No description provided for @waitingPaymentNotice.
  ///
  /// In es, this message translates to:
  /// **'{client} aceptó tu propuesta. Empieza a trabajar cuando confirme el pago protegido.'**
  String waitingPaymentNotice(String client);

  /// No description provided for @inReviewNotice.
  ///
  /// In es, this message translates to:
  /// **'Entregaste el trabajo. {client} tiene 7 días para revisarlo; si no responde, se aprueba solo.'**
  String inReviewNotice(String client);

  /// No description provided for @completedNotice.
  ///
  /// In es, this message translates to:
  /// **'Contratación completada. Cuando el cliente te califique, recibirás tu certificado en Perfil.'**
  String get completedNotice;

  /// No description provided for @amountHeld.
  ///
  /// In es, this message translates to:
  /// **'{amount} retenido'**
  String amountHeld(String amount);

  /// No description provided for @amountReleased.
  ///
  /// In es, this message translates to:
  /// **'{amount} liberado'**
  String amountReleased(String amount);

  /// No description provided for @heldHint.
  ///
  /// In es, this message translates to:
  /// **'Se libera cuando {client} apruebe tu entrega.'**
  String heldHint(String client);

  /// No description provided for @releasedHint.
  ///
  /// In es, this message translates to:
  /// **'El pago se liberó a tu favor.'**
  String get releasedHint;

  /// No description provided for @deliveries.
  ///
  /// In es, this message translates to:
  /// **'Entregas'**
  String get deliveries;

  /// No description provided for @noDeliveries.
  ///
  /// In es, this message translates to:
  /// **'Aún no envías tu entrega.'**
  String get noDeliveries;

  /// No description provided for @delivery.
  ///
  /// In es, this message translates to:
  /// **'Entrega'**
  String get delivery;

  /// No description provided for @approved.
  ///
  /// In es, this message translates to:
  /// **'Aprobada'**
  String get approved;

  /// No description provided for @deliverWork.
  ///
  /// In es, this message translates to:
  /// **'Entregar trabajo'**
  String get deliverWork;

  /// No description provided for @deliveryIntro.
  ///
  /// In es, this message translates to:
  /// **'Adjunta el trabajo final. {client} tendrá 7 días para revisarlo; si no responde, la entrega se aprueba sola.'**
  String deliveryIntro(String client);

  /// No description provided for @files.
  ///
  /// In es, this message translates to:
  /// **'Archivos'**
  String get files;

  /// No description provided for @removeFile.
  ///
  /// In es, this message translates to:
  /// **'Quitar archivo'**
  String get removeFile;

  /// No description provided for @uploadFile.
  ///
  /// In es, this message translates to:
  /// **'Subir archivo'**
  String get uploadFile;

  /// No description provided for @uploading.
  ///
  /// In es, this message translates to:
  /// **'Subiendo…'**
  String get uploading;

  /// No description provided for @pasteLink.
  ///
  /// In es, this message translates to:
  /// **'Pegar enlace'**
  String get pasteLink;

  /// No description provided for @deliveryLink.
  ///
  /// In es, this message translates to:
  /// **'Enlace de la entrega'**
  String get deliveryLink;

  /// No description provided for @commentFor.
  ///
  /// In es, this message translates to:
  /// **'Comentario para {client}'**
  String commentFor(String client);

  /// No description provided for @releaseOnApproval.
  ///
  /// In es, this message translates to:
  /// **'Al aprobar la entrega se liberan tus {amount}.'**
  String releaseOnApproval(String amount);

  /// No description provided for @sendDelivery.
  ///
  /// In es, this message translates to:
  /// **'Enviar entrega'**
  String get sendDelivery;

  /// No description provided for @deliveryEmpty.
  ///
  /// In es, this message translates to:
  /// **'Adjunta un archivo o pega un enlace para entregar.'**
  String get deliveryEmpty;

  /// No description provided for @deliverySent.
  ///
  /// In es, this message translates to:
  /// **'Entrega enviada. Avisamos a {client}.'**
  String deliverySent(String client);

  /// No description provided for @myCertificates.
  ///
  /// In es, this message translates to:
  /// **'Mis certificados'**
  String get myCertificates;

  /// No description provided for @noCertificatesYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes certificados. Los recibes al completar proyectos calificados.'**
  String get noCertificatesYet;

  /// No description provided for @certificateStatusHint.
  ///
  /// In es, this message translates to:
  /// **'Un certificado pasa de «En proceso» a «Emitido» cuando queda registrado en blockchain. Tócalo para abrir su página de verificación.'**
  String get certificateStatusHint;

  /// No description provided for @newOnChambita.
  ///
  /// In es, this message translates to:
  /// **'Nuevo en Chambita'**
  String get newOnChambita;

  /// No description provided for @ratingSummary.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{{rating} · 1 proyecto} other{{rating} · {count} proyectos}}'**
  String ratingSummary(int count, String rating);

  /// No description provided for @cycleLabel.
  ///
  /// In es, this message translates to:
  /// **'{cycle}.º ciclo'**
  String cycleLabel(int cycle);

  /// No description provided for @scoreOutOfFive.
  ///
  /// In es, this message translates to:
  /// **'{score} de 5'**
  String scoreOutOfFive(int score);

  /// No description provided for @statusWaiting.
  ///
  /// In es, this message translates to:
  /// **'En espera'**
  String get statusWaiting;

  /// No description provided for @statusAccepted.
  ///
  /// In es, this message translates to:
  /// **'Aceptada'**
  String get statusAccepted;

  /// No description provided for @statusNotChosen.
  ///
  /// In es, this message translates to:
  /// **'No elegida'**
  String get statusNotChosen;

  /// No description provided for @statusPendingPayment.
  ///
  /// In es, this message translates to:
  /// **'Pendiente de pago'**
  String get statusPendingPayment;

  /// No description provided for @statusActive.
  ///
  /// In es, this message translates to:
  /// **'Activa'**
  String get statusActive;

  /// No description provided for @statusInReview.
  ///
  /// In es, this message translates to:
  /// **'En revisión'**
  String get statusInReview;

  /// No description provided for @statusCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completada'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelada'**
  String get statusCancelled;

  /// No description provided for @statusIssued.
  ///
  /// In es, this message translates to:
  /// **'Emitido'**
  String get statusIssued;

  /// No description provided for @statusFailed.
  ///
  /// In es, this message translates to:
  /// **'Con error'**
  String get statusFailed;

  /// No description provided for @statusRevoked.
  ///
  /// In es, this message translates to:
  /// **'Revocado'**
  String get statusRevoked;

  /// No description provided for @statusInProcess.
  ///
  /// In es, this message translates to:
  /// **'En proceso'**
  String get statusInProcess;

  /// No description provided for @aiSuggested.
  ///
  /// In es, this message translates to:
  /// **'Sugerido por IA'**
  String get aiSuggested;

  /// No description provided for @reviewWithAi.
  ///
  /// In es, this message translates to:
  /// **'Revisar con el coach de IA'**
  String get reviewWithAi;

  /// No description provided for @reviewingWithAi.
  ///
  /// In es, this message translates to:
  /// **'Revisando tu propuesta…'**
  String get reviewingWithAi;

  /// No description provided for @coachTitle.
  ///
  /// In es, this message translates to:
  /// **'Coach de propuestas'**
  String get coachTitle;

  /// No description provided for @priceBelowRange.
  ///
  /// In es, this message translates to:
  /// **'Tu precio está muy por debajo del presupuesto: valora tu trabajo.'**
  String get priceBelowRange;

  /// No description provided for @priceWithinRange.
  ///
  /// In es, this message translates to:
  /// **'Tu precio está dentro del presupuesto del cliente.'**
  String get priceWithinRange;

  /// No description provided for @priceAboveRange.
  ///
  /// In es, this message translates to:
  /// **'Tu precio supera el presupuesto: justifícalo o ajústalo.'**
  String get priceAboveRange;

  /// No description provided for @coversDeliverables.
  ///
  /// In es, this message translates to:
  /// **'Tu mensaje cubre los entregables del proyecto.'**
  String get coversDeliverables;

  /// No description provided for @missingDeliverables.
  ///
  /// In es, this message translates to:
  /// **'Tu mensaje no menciona todos los entregables del proyecto.'**
  String get missingDeliverables;

  /// No description provided for @assistantUnavailable.
  ///
  /// In es, this message translates to:
  /// **'El asistente no está disponible en este momento. Puedes continuar sin él.'**
  String get assistantUnavailable;

  /// No description provided for @notChosenTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu propuesta no fue elegida'**
  String get notChosenTitle;

  /// No description provided for @coachFeedbackTitle.
  ///
  /// In es, this message translates to:
  /// **'Recomendaciones para tu próxima postulación'**
  String get coachFeedbackTitle;

  /// No description provided for @feedbackNotReady.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay recomendaciones para esta propuesta. Vuelve a revisar en unos minutos.'**
  String get feedbackNotReady;

  /// No description provided for @viewProject.
  ///
  /// In es, this message translates to:
  /// **'Ver proyecto'**
  String get viewProject;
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
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

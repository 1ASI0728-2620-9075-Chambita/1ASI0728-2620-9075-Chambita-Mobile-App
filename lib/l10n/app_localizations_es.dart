// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Chambita';

  @override
  String get language => 'Idioma';

  @override
  String get retry => 'Reintentar';

  @override
  String get wait => 'Un momento…';

  @override
  String get close => 'Cerrar';

  @override
  String get save => 'Guardar';

  @override
  String get add => 'Agregar';

  @override
  String get remove => 'Quitar';

  @override
  String get done => 'Listo';

  @override
  String get optional => '(opcional)';

  @override
  String get errorNetwork =>
      'No pudimos conectarnos con Chambita. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get errorUnexpected =>
      'Ocurrió un error inesperado. Inténtalo de nuevo.';

  @override
  String get welcomeTagline =>
      'Tu primera experiencia profesional, verificable.';

  @override
  String get welcomeBenefitProjects =>
      'Proyectos reales de emprendedores de Lima';

  @override
  String get welcomeBenefitPayment =>
      'Pago protegido hasta que el cliente apruebe tu entrega';

  @override
  String get welcomeBenefitCertificates =>
      'Certificados de experiencia verificables en blockchain';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get haveAccount => 'Ya tengo cuenta';

  @override
  String signUpStep(int step) {
    return 'Paso $step de 3';
  }

  @override
  String get signUpIntro =>
      'Regístrate como estudiante para postular a proyectos.';

  @override
  String get fullName => 'Nombre completo';

  @override
  String get institutionalEmail => 'Correo institucional';

  @override
  String get institutionalEmailHint =>
      'Usa el correo de tu universidad para obtener la insignia de estudiante verificado.';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get passwordLength => 'Mínimo 8 caracteres.';

  @override
  String get acceptTerms => 'Acepto los';

  @override
  String get termsLink => 'términos y condiciones';

  @override
  String get continueAction => 'Continuar';

  @override
  String get businessHint =>
      '¿Tienes un negocio? Publica proyectos desde la aplicación web de Chambita.';

  @override
  String get validationRequired => 'Este dato es obligatorio.';

  @override
  String get validationEmail => 'Ingresa un correo válido.';

  @override
  String get validationTerms => 'Debes aceptar los términos y condiciones.';

  @override
  String get validationCycle => 'Entre 1 y 14.';

  @override
  String get validationSkills => 'Agrega al menos una habilidad.';

  @override
  String get validationCategories => 'Elige al menos una categoría.';

  @override
  String get validationLink =>
      'Ingresa un enlace completo que empiece con https://';

  @override
  String get validationPrice => 'Ingresa un precio entre S/ 1 y S/ 99,999.';

  @override
  String get validationDays => 'Entre 1 y 180 días.';

  @override
  String get validationBudgetRange =>
      'El mínimo no puede ser mayor que el máximo.';

  @override
  String get verifyEmailTitle => 'Verifica tu correo';

  @override
  String get checkInbox => 'Revisa tu bandeja';

  @override
  String get codeSentTo => 'Enviamos un código de 6 dígitos a ';

  @override
  String get verificationCode => 'Código de verificación';

  @override
  String get codeExpires => 'El código vence en 15 minutos.';

  @override
  String get codeIncomplete => 'Ingresa los 6 dígitos del código.';

  @override
  String get verify => 'Verificar';

  @override
  String get resendCode => 'Reenviar código';

  @override
  String get codeResent => 'Te enviamos un código nuevo.';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get welcomeBack => 'Hola de nuevo';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get invalidCredentials =>
      'El correo o la contraseña no son correctos.';

  @override
  String get clientsUseWeb =>
      'Tu cuenta es de cliente. Publica y gestiona tus proyectos desde la aplicación web de Chambita.';

  @override
  String get completeProfileTitle => 'Completa tu perfil';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get verifiedStudent => 'Estudiante verificado';

  @override
  String get career => 'Carrera';

  @override
  String get cycle => 'Ciclo';

  @override
  String get skills => 'Habilidades';

  @override
  String get skillHint => 'Por ejemplo: Illustrator';

  @override
  String get serviceCategories => 'Categorías de servicio';

  @override
  String get serviceCategoriesHint =>
      'Elige al menos una para recibir avisos de proyectos afines.';

  @override
  String get bioOptional => 'Sobre ti (opcional)';

  @override
  String get portfolio => 'Portafolio';

  @override
  String get addWork => 'Agregar un trabajo';

  @override
  String portfolioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trabajos en tu portafolio',
      one: '1 trabajo en tu portafolio',
    );
    return '$_temp0';
  }

  @override
  String get saveAndSeeProjects => 'Guardar y ver proyectos';

  @override
  String get noPortfolio => 'Aún no agregas trabajos.';

  @override
  String get workTitle => 'Título del trabajo';

  @override
  String get workDescription => 'Descripción (opcional)';

  @override
  String get workLink => 'Enlace (Behance, Drive, GitHub…)';

  @override
  String removeWork(String title) {
    return 'Quitar $title';
  }

  @override
  String get categoryGraphicDesign => 'Diseño gráfico';

  @override
  String get categorySoftware => 'Desarrollo de software';

  @override
  String get categoryMarketing => 'Marketing digital';

  @override
  String get categoryCopywriting => 'Redacción';

  @override
  String get tabProjects => 'Proyectos';

  @override
  String get tabMyWork => 'Mis trabajos';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get searchProjects => 'Buscar proyectos';

  @override
  String get category => 'Categoría';

  @override
  String get allCategories => 'Todas las categorías';

  @override
  String get budget => 'Presupuesto';

  @override
  String get budgetRange => 'Rango de presupuesto';

  @override
  String get minimum => 'Mínimo';

  @override
  String get maximum => 'Máximo';

  @override
  String get applyFilters => 'Aplicar';

  @override
  String get clearFilters => 'Quitar filtros';

  @override
  String get sortRecent => 'Más recientes';

  @override
  String get sortBudget => 'Mayor presupuesto';

  @override
  String openProjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proyectos abiertos',
      one: '1 proyecto abierto',
    );
    return '$_temp0';
  }

  @override
  String get noProjects => 'No hay proyectos con estos filtros';

  @override
  String get widenFilters =>
      'Prueba ampliar el rango de presupuesto o elegir otra categoría.';

  @override
  String get noProjectsYet => 'Pronto habrá nuevos proyectos. Te avisaremos.';

  @override
  String get newBadge => 'Nuevo';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String proposalsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count propuestas',
      one: '1 propuesta',
      zero: 'sin propuestas',
    );
    return '$_temp0';
  }

  @override
  String get project => 'Proyecto';

  @override
  String get deadline => 'Plazo';

  @override
  String get proposals => 'Propuestas';

  @override
  String get description => 'Descripción';

  @override
  String get deliverables => 'Entregables';

  @override
  String get requiredSkills => 'Habilidades requeridas';

  @override
  String protectedPaymentNotice(String client) {
    return 'Pago protegido. $client paga al aceptar tu propuesta; el dinero queda retenido y se libera cuando aprueba tu entrega.';
  }

  @override
  String get apply => 'Postular';

  @override
  String get projectClosed => 'Este proyecto ya no recibe propuestas';

  @override
  String get alreadyApplied => 'Ya enviaste una propuesta';

  @override
  String get sendProposal => 'Enviar propuesta';

  @override
  String get yourPrice => 'Tu precio (S/)';

  @override
  String get yourPriceShort => 'Tu precio';

  @override
  String get deadlineDays => 'Plazo (días)';

  @override
  String messageFor(String client) {
    return 'Mensaje para $client';
  }

  @override
  String proposalPayoutNotice(String amount) {
    return 'Se envían tu perfil y tu portafolio. Recibirás $amount: la comisión la paga el cliente.';
  }

  @override
  String get proposalSentTitle => '¡Listo! Tu propuesta fue enviada.';

  @override
  String proposalSentText(String client) {
    return '$client recibirá un aviso. Te avisaremos cuando responda.';
  }

  @override
  String get status => 'Estado';

  @override
  String proposalNotChosenNotice(String client) {
    return 'Si $client elige otra propuesta, te avisaremos para que sigas postulando.';
  }

  @override
  String get seeInMyWork => 'Ver en Mis trabajos';

  @override
  String get keepExploring => 'Seguir explorando proyectos';

  @override
  String inProgressCount(int count) {
    return 'En curso ($count)';
  }

  @override
  String proposalsTabCount(int count) {
    return 'Propuestas ($count)';
  }

  @override
  String finishedCount(int count) {
    return 'Terminados ($count)';
  }

  @override
  String get noActiveWork =>
      'Aún no tienes trabajos en curso. Postula a un proyecto para empezar.';

  @override
  String get noProposals => 'No tienes propuestas en espera.';

  @override
  String get noFinishedWork => 'Aún no terminas trabajos.';

  @override
  String get waitingClientPayment => 'Esperando el pago protegido del cliente';

  @override
  String paymentHeldAmount(String amount) {
    return 'Pago protegido: $amount retenido';
  }

  @override
  String get waitingClientReview => 'Entregado: el cliente está revisando';

  @override
  String paymentReleasedAmount(String amount) {
    return 'Pago liberado: $amount';
  }

  @override
  String get engagementCancelled =>
      'La contratación fue cancelada antes del pago.';

  @override
  String deliverInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Entrega en $count días',
      one: 'Entrega en 1 día',
      zero: 'Entrega hoy',
    );
    return '$_temp0';
  }

  @override
  String get deadlinePassed => 'El plazo de entrega venció';

  @override
  String get engagement => 'Contratación';

  @override
  String clientName(String client) {
    return 'Cliente: $client';
  }

  @override
  String get engagementProgress => 'Estado de la contratación';

  @override
  String get stepPaid => 'Pagada';

  @override
  String get stepInProgress => 'En curso';

  @override
  String get stepInReview => 'En revisión';

  @override
  String get stepCompleted => 'Completada';

  @override
  String waitingPaymentNotice(String client) {
    return '$client aceptó tu propuesta. Empieza a trabajar cuando confirme el pago protegido.';
  }

  @override
  String inReviewNotice(String client) {
    return 'Entregaste el trabajo. $client tiene 7 días para revisarlo; si no responde, se aprueba solo.';
  }

  @override
  String get completedNotice =>
      'Contratación completada. Cuando el cliente te califique, recibirás tu certificado en Perfil.';

  @override
  String amountHeld(String amount) {
    return '$amount retenido';
  }

  @override
  String amountReleased(String amount) {
    return '$amount liberado';
  }

  @override
  String heldHint(String client) {
    return 'Se libera cuando $client apruebe tu entrega.';
  }

  @override
  String get releasedHint => 'El pago se liberó a tu favor.';

  @override
  String get deliveries => 'Entregas';

  @override
  String get noDeliveries => 'Aún no envías tu entrega.';

  @override
  String get delivery => 'Entrega';

  @override
  String get approved => 'Aprobada';

  @override
  String get deliverWork => 'Entregar trabajo';

  @override
  String deliveryIntro(String client) {
    return 'Adjunta el trabajo final. $client tendrá 7 días para revisarlo; si no responde, la entrega se aprueba sola.';
  }

  @override
  String get files => 'Archivos';

  @override
  String get removeFile => 'Quitar archivo';

  @override
  String get uploadFile => 'Subir archivo';

  @override
  String get uploading => 'Subiendo…';

  @override
  String get pasteLink => 'Pegar enlace';

  @override
  String get deliveryLink => 'Enlace de la entrega';

  @override
  String commentFor(String client) {
    return 'Comentario para $client';
  }

  @override
  String releaseOnApproval(String amount) {
    return 'Al aprobar la entrega se liberan tus $amount.';
  }

  @override
  String get sendDelivery => 'Enviar entrega';

  @override
  String get deliveryEmpty =>
      'Adjunta un archivo o pega un enlace para entregar.';

  @override
  String deliverySent(String client) {
    return 'Entrega enviada. Avisamos a $client.';
  }

  @override
  String get myCertificates => 'Mis certificados';

  @override
  String get noCertificatesYet =>
      'Aún no tienes certificados. Los recibes al completar proyectos calificados.';

  @override
  String get certificateStatusHint =>
      'Un certificado pasa de «En proceso» a «Emitido» cuando queda registrado en blockchain. Tócalo para abrir su página de verificación.';

  @override
  String get newOnChambita => 'Nuevo en Chambita';

  @override
  String ratingSummary(int count, String rating) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$rating · $count proyectos',
      one: '$rating · 1 proyecto',
    );
    return '$_temp0';
  }

  @override
  String cycleLabel(int cycle) {
    return '$cycle.º ciclo';
  }

  @override
  String scoreOutOfFive(int score) {
    return '$score de 5';
  }

  @override
  String get statusWaiting => 'En espera';

  @override
  String get statusAccepted => 'Aceptada';

  @override
  String get statusNotChosen => 'No elegida';

  @override
  String get statusPendingPayment => 'Pendiente de pago';

  @override
  String get statusActive => 'Activa';

  @override
  String get statusInReview => 'En revisión';

  @override
  String get statusCompleted => 'Completada';

  @override
  String get statusCancelled => 'Cancelada';

  @override
  String get statusIssued => 'Emitido';

  @override
  String get statusFailed => 'Con error';

  @override
  String get statusRevoked => 'Revocado';

  @override
  String get statusInProcess => 'En proceso';

  @override
  String get aiSuggested => 'Sugerido por IA';

  @override
  String get reviewWithAi => 'Revisar con el coach de IA';

  @override
  String get reviewingWithAi => 'Revisando tu propuesta…';

  @override
  String get coachTitle => 'Coach de propuestas';

  @override
  String get priceBelowRange =>
      'Tu precio está muy por debajo del presupuesto: valora tu trabajo.';

  @override
  String get priceWithinRange =>
      'Tu precio está dentro del presupuesto del cliente.';

  @override
  String get priceAboveRange =>
      'Tu precio supera el presupuesto: justifícalo o ajústalo.';

  @override
  String get coversDeliverables =>
      'Tu mensaje cubre los entregables del proyecto.';

  @override
  String get missingDeliverables =>
      'Tu mensaje no menciona todos los entregables del proyecto.';

  @override
  String get assistantUnavailable =>
      'El asistente no está disponible en este momento. Puedes continuar sin él.';

  @override
  String get notChosenTitle => 'Tu propuesta no fue elegida';

  @override
  String get coachFeedbackTitle =>
      'Recomendaciones para tu próxima postulación';

  @override
  String get feedbackNotReady =>
      'Aún no hay recomendaciones para esta propuesta. Vuelve a revisar en unos minutos.';

  @override
  String get viewProject => 'Ver proyecto';
}

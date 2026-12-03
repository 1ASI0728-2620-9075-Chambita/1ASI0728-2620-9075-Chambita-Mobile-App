// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Chambita';

  @override
  String get language => 'Language';

  @override
  String get retry => 'Try again';

  @override
  String get wait => 'Just a moment…';

  @override
  String get close => 'Close';

  @override
  String get save => 'Save';

  @override
  String get add => 'Add';

  @override
  String get remove => 'Remove';

  @override
  String get done => 'Done';

  @override
  String get optional => '(optional)';

  @override
  String get errorNetwork =>
      'We could not reach Chambita. Check your connection and try again.';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get welcomeTagline =>
      'Your first professional experience, verifiable.';

  @override
  String get welcomeBenefitProjects =>
      'Real projects from entrepreneurs in Lima';

  @override
  String get welcomeBenefitPayment =>
      'Protected payment until the client approves your delivery';

  @override
  String get welcomeBenefitCertificates =>
      'Work experience certificates verifiable on the blockchain';

  @override
  String get createAccount => 'Create account';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String signUpStep(int step) {
    return 'Step $step of 3';
  }

  @override
  String get signUpIntro => 'Sign up as a student to apply to projects.';

  @override
  String get fullName => 'Full name';

  @override
  String get institutionalEmail => 'University email';

  @override
  String get institutionalEmailHint =>
      'Use your university email to get the verified student badge.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordLength => 'At least 8 characters.';

  @override
  String get acceptTerms => 'I accept the';

  @override
  String get termsLink => 'terms and conditions';

  @override
  String get continueAction => 'Continue';

  @override
  String get businessHint =>
      'Do you have a business? Post projects from the Chambita web app.';

  @override
  String get validationRequired => 'This field is required.';

  @override
  String get validationEmail => 'Enter a valid email.';

  @override
  String get validationTerms => 'You must accept the terms and conditions.';

  @override
  String get validationCycle => 'Between 1 and 14.';

  @override
  String get validationSkills => 'Add at least one skill.';

  @override
  String get validationCategories => 'Choose at least one category.';

  @override
  String get validationLink => 'Enter a full link that starts with https://';

  @override
  String get validationPrice => 'Enter a price between S/ 1 and S/ 99,999.';

  @override
  String get validationDays => 'Between 1 and 180 days.';

  @override
  String get validationBudgetRange =>
      'The minimum cannot be greater than the maximum.';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String get checkInbox => 'Check your inbox';

  @override
  String get codeSentTo => 'We sent a 6-digit code to ';

  @override
  String get verificationCode => 'Verification code';

  @override
  String get codeExpires => 'The code expires in 15 minutes.';

  @override
  String get codeIncomplete => 'Enter the 6 digits of the code.';

  @override
  String get verify => 'Verify';

  @override
  String get resendCode => 'Resend code';

  @override
  String get codeResent => 'We sent you a new code.';

  @override
  String get signIn => 'Sign in';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get signOut => 'Sign out';

  @override
  String get invalidCredentials => 'The email or the password is not correct.';

  @override
  String get clientsUseWeb =>
      'Your account is a client account. Post and manage your projects from the Chambita web app.';

  @override
  String get completeProfileTitle => 'Complete your profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get verifiedStudent => 'Verified student';

  @override
  String get career => 'Degree';

  @override
  String get cycle => 'Term';

  @override
  String get skills => 'Skills';

  @override
  String get skillHint => 'For example: Illustrator';

  @override
  String get serviceCategories => 'Service categories';

  @override
  String get serviceCategoriesHint =>
      'Choose at least one to be notified of related projects.';

  @override
  String get bioOptional => 'About you (optional)';

  @override
  String get portfolio => 'Portfolio';

  @override
  String get addWork => 'Add a work';

  @override
  String portfolioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count works in your portfolio',
      one: '1 work in your portfolio',
    );
    return '$_temp0';
  }

  @override
  String get saveAndSeeProjects => 'Save and see projects';

  @override
  String get noPortfolio => 'You have not added any work yet.';

  @override
  String get workTitle => 'Work title';

  @override
  String get workDescription => 'Description (optional)';

  @override
  String get workLink => 'Link (Behance, Drive, GitHub…)';

  @override
  String removeWork(String title) {
    return 'Remove $title';
  }

  @override
  String get categoryGraphicDesign => 'Graphic design';

  @override
  String get categorySoftware => 'Software development';

  @override
  String get categoryMarketing => 'Digital marketing';

  @override
  String get categoryCopywriting => 'Copywriting';

  @override
  String get tabProjects => 'Projects';

  @override
  String get tabMyWork => 'My work';

  @override
  String get tabProfile => 'Profile';

  @override
  String get searchProjects => 'Search projects';

  @override
  String get category => 'Category';

  @override
  String get allCategories => 'All categories';

  @override
  String get budget => 'Budget';

  @override
  String get budgetRange => 'Budget range';

  @override
  String get minimum => 'Minimum';

  @override
  String get maximum => 'Maximum';

  @override
  String get applyFilters => 'Apply';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get sortRecent => 'Most recent';

  @override
  String get sortBudget => 'Highest budget';

  @override
  String openProjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open projects',
      one: '1 open project',
    );
    return '$_temp0';
  }

  @override
  String get noProjects => 'No projects match these filters';

  @override
  String get widenFilters => 'Try a wider budget range or another category.';

  @override
  String get noProjectsYet =>
      'New projects are coming soon. We will let you know.';

  @override
  String get newBadge => 'New';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String proposalsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proposals',
      one: '1 proposal',
      zero: 'no proposals',
    );
    return '$_temp0';
  }

  @override
  String get project => 'Project';

  @override
  String get deadline => 'Deadline';

  @override
  String get proposals => 'Proposals';

  @override
  String get description => 'Description';

  @override
  String get deliverables => 'Deliverables';

  @override
  String get requiredSkills => 'Required skills';

  @override
  String protectedPaymentNotice(String client) {
    return 'Protected payment. $client pays when accepting your proposal; the money is held and released when they approve your delivery.';
  }

  @override
  String get apply => 'Apply';

  @override
  String get projectClosed => 'This project no longer receives proposals';

  @override
  String get alreadyApplied => 'You already sent a proposal';

  @override
  String get sendProposal => 'Send proposal';

  @override
  String get yourPrice => 'Your price (S/)';

  @override
  String get yourPriceShort => 'Your price';

  @override
  String get deadlineDays => 'Deadline (days)';

  @override
  String messageFor(String client) {
    return 'Message for $client';
  }

  @override
  String proposalPayoutNotice(String amount) {
    return 'Your profile and portfolio are sent. You will receive $amount: the client pays the fee.';
  }

  @override
  String get proposalSentTitle => 'Done! Your proposal was sent.';

  @override
  String proposalSentText(String client) {
    return '$client will be notified. We will let you know when they answer.';
  }

  @override
  String get status => 'Status';

  @override
  String proposalNotChosenNotice(String client) {
    return 'If $client chooses another proposal, we will let you know so you keep applying.';
  }

  @override
  String get seeInMyWork => 'See in My work';

  @override
  String get keepExploring => 'Keep exploring projects';

  @override
  String inProgressCount(int count) {
    return 'In progress ($count)';
  }

  @override
  String proposalsTabCount(int count) {
    return 'Proposals ($count)';
  }

  @override
  String finishedCount(int count) {
    return 'Finished ($count)';
  }

  @override
  String get noActiveWork =>
      'You have no work in progress yet. Apply to a project to start.';

  @override
  String get noProposals => 'You have no proposals waiting.';

  @override
  String get noFinishedWork => 'You have not finished any work yet.';

  @override
  String get waitingClientPayment =>
      'Waiting for the client\'s protected payment';

  @override
  String paymentHeldAmount(String amount) {
    return 'Protected payment: $amount held';
  }

  @override
  String get waitingClientReview => 'Delivered: the client is reviewing';

  @override
  String paymentReleasedAmount(String amount) {
    return 'Payment released: $amount';
  }

  @override
  String get engagementCancelled =>
      'The engagement was cancelled before the payment.';

  @override
  String deliverInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delivery in $count days',
      one: 'Delivery in 1 day',
      zero: 'Delivery today',
    );
    return '$_temp0';
  }

  @override
  String get deadlinePassed => 'The delivery deadline has passed';

  @override
  String get engagement => 'Engagement';

  @override
  String clientName(String client) {
    return 'Client: $client';
  }

  @override
  String get engagementProgress => 'Engagement status';

  @override
  String get stepPaid => 'Paid';

  @override
  String get stepInProgress => 'In progress';

  @override
  String get stepInReview => 'In review';

  @override
  String get stepCompleted => 'Completed';

  @override
  String waitingPaymentNotice(String client) {
    return '$client accepted your proposal. Start working once they confirm the protected payment.';
  }

  @override
  String inReviewNotice(String client) {
    return 'You delivered the work. $client has 7 days to review it; without an answer it is approved automatically.';
  }

  @override
  String get completedNotice =>
      'Engagement completed. When the client rates you, you will receive your certificate in Profile.';

  @override
  String amountHeld(String amount) {
    return '$amount held';
  }

  @override
  String amountReleased(String amount) {
    return '$amount released';
  }

  @override
  String heldHint(String client) {
    return 'It is released when $client approves your delivery.';
  }

  @override
  String get releasedHint => 'The payment was released to you.';

  @override
  String get deliveries => 'Deliveries';

  @override
  String get noDeliveries => 'You have not sent your delivery yet.';

  @override
  String get delivery => 'Delivery';

  @override
  String get approved => 'Approved';

  @override
  String get deliverWork => 'Deliver work';

  @override
  String deliveryIntro(String client) {
    return 'Attach the final work. $client will have 7 days to review it; without an answer the delivery is approved automatically.';
  }

  @override
  String get files => 'Files';

  @override
  String get removeFile => 'Remove file';

  @override
  String get uploadFile => 'Upload file';

  @override
  String get uploading => 'Uploading…';

  @override
  String get pasteLink => 'Paste link';

  @override
  String get deliveryLink => 'Delivery link';

  @override
  String commentFor(String client) {
    return 'Comment for $client';
  }

  @override
  String releaseOnApproval(String amount) {
    return 'When the delivery is approved, your $amount is released.';
  }

  @override
  String get sendDelivery => 'Send delivery';

  @override
  String get deliveryEmpty => 'Attach a file or paste a link to deliver.';

  @override
  String deliverySent(String client) {
    return 'Delivery sent. We notified $client.';
  }

  @override
  String get myCertificates => 'My certificates';

  @override
  String get noCertificatesYet =>
      'You have no certificates yet. You receive them when you complete rated projects.';

  @override
  String get certificateStatusHint =>
      'A certificate goes from “In process” to “Issued” when it is registered on the blockchain. Tap it to open its verification page.';

  @override
  String get newOnChambita => 'New on Chambita';

  @override
  String ratingSummary(int count, String rating) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$rating · $count projects',
      one: '$rating · 1 project',
    );
    return '$_temp0';
  }

  @override
  String cycleLabel(int cycle) {
    return 'Term $cycle';
  }

  @override
  String scoreOutOfFive(int score) {
    return '$score out of 5';
  }

  @override
  String get statusWaiting => 'Waiting';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusNotChosen => 'Not chosen';

  @override
  String get statusPendingPayment => 'Pending payment';

  @override
  String get statusActive => 'Active';

  @override
  String get statusInReview => 'In review';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusIssued => 'Issued';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusRevoked => 'Revoked';

  @override
  String get statusInProcess => 'In process';

  @override
  String get aiSuggested => 'Suggested by AI';

  @override
  String get reviewWithAi => 'Review with the AI coach';

  @override
  String get reviewingWithAi => 'Reviewing your proposal…';

  @override
  String get coachTitle => 'Proposal coach';

  @override
  String get priceBelowRange =>
      'Your price is far below the budget: value your work.';

  @override
  String get priceWithinRange =>
      'Your price is within the budget of the client.';

  @override
  String get priceAboveRange =>
      'Your price is above the budget: justify it or adjust it.';

  @override
  String get coversDeliverables =>
      'Your message covers the deliverables of the project.';

  @override
  String get missingDeliverables =>
      'Your message does not mention all the deliverables of the project.';

  @override
  String get assistantUnavailable =>
      'The assistant is not available right now. You can continue without it.';

  @override
  String get notChosenTitle => 'Your proposal was not chosen';

  @override
  String get coachFeedbackTitle => 'Recommendations for your next proposal';

  @override
  String get feedbackNotReady =>
      'There are no recommendations for this proposal yet. Check again in a few minutes.';

  @override
  String get viewProject => 'View project';
}

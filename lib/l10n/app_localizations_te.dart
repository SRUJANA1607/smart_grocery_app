// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'స్మార్ట్ గ్రోసరీ';

  @override
  String get welcomeBack => 'మళ్లీ స్వాగతం!';

  @override
  String get signInToContinue => 'కొనసాగడానికి సైన్ ఇన్ చేయండి';

  @override
  String get email => 'ఇమెయిల్';

  @override
  String get pleaseEnterEmail => 'దయచేసి మీ ఇమెయిల్ నమోదు చేయండి';

  @override
  String get pleaseEnterValidEmail => 'దయచేసి సరైన ఇమెయిల్ నమోదు చేయండి';

  @override
  String get password => 'పాస్వర్డ్';

  @override
  String get pleaseEnterPassword => 'దయచేసి మీ పాస్వర్డ్ నమోదు చేయండి';

  @override
  String get passwordTooShort => 'పాస్వర్డ్ కనీసం 6 అక్షరాలు ఉండాలి';

  @override
  String get signIn => 'సైన్ ఇన్';

  @override
  String get dontHaveAccount => 'ఖాతా లేదా? ';

  @override
  String get signUp => 'సైన్ అప్';

  @override
  String get continueAsGuest => 'గెస్ట్‌గా కొనసాగండి';

  @override
  String get loginFailed => 'లాగిన్ విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get guestLoginFailed =>
      'గెస్ట్ లాగిన్ విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get splashSubtitle => 'తాజా కూరగాయలు మీ ఇంటి వద్దకు';

  @override
  String get loadingProducts => 'ఉత్పత్తులు లోడ్ అవుతున్నాయి...';

  @override
  String get failedToLoadProducts =>
      'ఉత్పత్తులు లోడ్ కాలేకపోయాం. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get retry => 'రీట్రై';

  @override
  String get featuredProducts => 'ప్రత్యేక ఉత్పత్తులు';

  @override
  String get allProducts => 'అన్ని ఉత్పత్తులు';

  @override
  String deliverTo(Object address) {
    return 'ఇక్కడకు పంపండి: $address';
  }

  @override
  String get selectAddress => 'చిరునామా ఎంచుకోండి';

  @override
  String get tapToSelectAddress =>
      'డెలివరీ చిరునామాను ఎంచుకోవడానికి ట్యాప్ చేయండి';

  @override
  String get freshGroceries => 'తాజా కిరాణా';

  @override
  String get deliveredToYourDoor => 'మీ ఇంటి వద్దకు డెలివరీ';

  @override
  String get shopNow => 'ఇప్పుడే కొనండి';

  @override
  String get browseProductsBelow => 'క్రింద మా అద్భుతమైన ఉత్పత్తులను చూడండి!';

  @override
  String get deals => 'ఆఫర్లు';

  @override
  String get quickOrder => 'వేగంగా ఆర్డర్';

  @override
  String get favorites => 'ఇష్టాలు';

  @override
  String get support => 'సపోర్ట్';

  @override
  String productAddedToCart(Object productName) {
    return '$productName కార్ట్‌లోకి జోడించబడింది';
  }

  @override
  String get shoppingCart => 'షాపింగ్ కార్ట్';

  @override
  String get cartEmpty => 'మీ కార్ట్ ఖాళీగా ఉంది';

  @override
  String get cartAddProducts => 'ప్రారంభించడానికి కొన్ని ఉత్పత్తులను జోడించండి';

  @override
  String get total => 'మొత్తం:';

  @override
  String get proceedToCheckout => 'చెకౌట్‌కు కొనసాగండి';

  @override
  String get checkoutComingSoon => 'చెకౌట్ త్వరలో అందుబాటులోకి వస్తుంది!';

  @override
  String get profile => 'ప్రొఫైల్';

  @override
  String get personalInformation => 'వ్యక్తిగత సమాచారం';

  @override
  String get manageProfileDetails => 'మీ ప్రొఫైల్ వివరాలను నిర్వహించండి';

  @override
  String get deliveryAddresses => 'డెలివరీ చిరునామాలు';

  @override
  String get manageDeliveryAddresses => 'మీ డెలివరీ చిరునామాలను నిర్వహించండి';

  @override
  String get orderHistory => 'ఆర్డర్ చరిత్ర';

  @override
  String get viewPastOrders => 'మీ గత ఆర్డర్‌లను చూడండి';

  @override
  String get notifications => 'నోటిఫికేషన్లు';

  @override
  String get manageNotifications => 'మీ నోటిఫికేషన్లను నిర్వహించండి';

  @override
  String get helpSupport => 'సహాయం & సపోర్ట్';

  @override
  String get getHelp => 'సహాయం పొందండి మరియు సపోర్ట్‌ను సంప్రదించండి';

  @override
  String get logout => 'లాగ్ అవుట్';

  @override
  String get logoutConfirm => 'మీరు నిజంగా లాగ్ అవుట్ కావాలనుకుంటున్నారా?';

  @override
  String get cancel => 'రద్దు';

  @override
  String get save => 'సేవ్';

  @override
  String get editProfile => 'ప్రొఫైల్ ఎడిట్';

  @override
  String get name => 'పేరు';

  @override
  String get phone => 'ఫోన్';

  @override
  String get profileUpdated => 'ప్రొఫైల్ అప్‌డేట్ అయ్యింది';

  @override
  String get profileUpdateFailed => 'ప్రొఫైల్ అప్‌డేట్ విఫలమైంది';

  @override
  String get faqs => 'ప్రశ్నలు';

  @override
  String get faqLoadError => 'ప్రస్తుతం ప్రశ్నలను లోడ్ చేయలేకపోయాం.';

  @override
  String get faqCheckConnection =>
      'దయచేసి మీ కనెక్షన్‌ను తనిఖీ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get noFaqs => 'ప్రస్తుతం ఎలాంటి ప్రశ్నలు లేవు.';

  @override
  String get chatbot => 'చాట్‌బాట్';

  @override
  String get thinking => 'ఆలోచిస్తోంది...';

  @override
  String get chatbotError =>
      'క్షమించండి, సమాధానం పొందలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String get alerts => 'అలర్ట్స్';

  @override
  String get alertsLoadError => 'ప్రస్తుతం అలర్ట్స్ లోడ్ కాలేదు.';

  @override
  String get alertsCheckConnection =>
      'దయచేసి కనెక్షన్‌ని తనిఖీ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get noAlerts => 'ప్రస్తుతం అలర్ట్స్ లేవు.';
}

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const supportedLocales = <Locale>[Locale('en'), Locale('ar')];

  static AppLocalizations of(BuildContext context) {
    final value = Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(value != null, 'AppLocalizations not found in widget tree');
    return value!;
  }

  bool get isArabic => locale.languageCode.toLowerCase() == 'ar';

  String _t(String key) => (isArabic ? _ar : _en)[key] ?? _en[key] ?? key;

  // Common
  String get appName => _t('appName');
  String get smartBank => _t('smartBank');
  String get loading => _t('loading');
  String get cancel => _t('cancel');
  String get logoutBtn => _t('logoutBtn');
  String get home => _t('home');
  String get cards => _t('cards');
  String get activity => _t('activity');
  String get profile => _t('profile');
  String get seeAll => _t('seeAll');

  // Login
  String get welcomeBack => _t('welcomeBack');
  String get loginSubtitle => _t('loginSubtitle');
  String get emailAddress => _t('emailAddress');
  String get password => _t('password');
  String get forgotPassword => _t('forgotPassword');
  String get login => _t('login');
  String get loginHeroSubtitle => _t('loginHeroSubtitle');
  String get protectedNote => _t('protectedNote');

  // Home
  String get welcomeBackShort => _t('welcomeBackShort');
  String get userFallback => _t('userFallback');
  String get yourMainCard => _t('yourMainCard');
  String get quickActions => _t('quickActions');
  String get manageCards => _t('manageCards');
  String get transfer => _t('transfer');
  String get sendMoney => _t('sendMoney');
  String get transactions => _t('transactions');
  String get analytics => _t('analytics');
  String get insights => _t('insights');
  String get recentTransactions => _t('recentTransactions');
  String get noTransactionsYet => _t('noTransactionsYet');

  // Cards
  String get myCards => _t('myCards');
  String get newCard => _t('newCard');
  String get virtualVisaCards => _t('virtualVisaCards');
  String get virtualVisaCardsDesc => _t('virtualVisaCardsDesc');
  String get cardOverview => _t('cardOverview');
  String get totalCards => _t('totalCards');
  String get activeCards => _t('activeCards');
  String get status => _t('status');
  String get frozen => _t('frozen');
  String get activeStatus => _t('activeStatus');
  String get visibility => _t('visibility');
  String get shown => _t('shown');
  String get hidden => _t('hidden');

  // Create Card
  String get createCard => _t('createCard');
  String get cardHolderName => _t('cardHolderName');
  String get name => _t('name');
  String get spendingLimit => _t('spendingLimit');
  String get oneTimeCard => _t('oneTimeCard');
  String get oneTimeCardSubtitle => _t('oneTimeCardSubtitle');
  String get issueVirtualVisa => _t('issueVirtualVisa');

  // Card Details
  String get cardDetails => _t('cardDetails');
  String get cardNotFound => _t('cardNotFound');
  String get cardInformation => _t('cardInformation');
  String get cardHolder => _t('cardHolder');
  String get cardNumber => _t('cardNumber');
  String get expiryDate => _t('expiryDate');
  String get cvv => _t('cvv');
  String get cardControls => _t('cardControls');
  String get cardStatus => _t('cardStatus');
  String get dataVisibility => _t('dataVisibility');
  String get hideCardData => _t('hideCardData');
  String get showCardData => _t('showCardData');
  String get unfreezeCard => _t('unfreezeCard');
  String get freezeCard => _t('freezeCard');
  String get deleteCard => _t('deleteCard');

  // Analytics
  String get income => _t('income');
  String get expenses => _t('expenses');
  String get subscriptions => _t('subscriptions');
  String get food => _t('food');
  String get transfers => _t('transfers');

  // Transfer
  String get transferMoney => _t('transferMoney');
  String get transferSuccessful => _t('transferSuccessful');
  String get insufficientBalance => _t('insufficientBalance');
  String get receiverName => _t('receiverName');
  String get receiver => _t('receiver');
  String get amount => _t('amount');
  String get transferNote => _t('transferNote');
  String get availableBalance => _t('availableBalance');
  String get quickTransfer => _t('quickTransfer');
  String get quickTransferDesc => _t('quickTransferDesc');
  String get recentRecipients => _t('recentRecipients');

  // Transactions screen
  String get transactionsTitle => _t('transactionsTitle');

  // Transactions search/filter
  String get searchTransactions => _t('searchTransactions');
  String get all => _t('all');
  String get shopping => _t('shopping');

  // Cards empty state
  String get noCardsYet => _t('noCardsYet');
  String get noCardsYetDesc => _t('noCardsYetDesc');
  String get createVirtualCard => _t('createVirtualCard');

  // Notifications
  String get notifications => _t('notifications');
  String get markAllRead => _t('markAllRead');
  String get noNotificationsYet => _t('noNotificationsYet');

  // PIN screens
  String get setAppPin => _t('setAppPin');
  String get pinSetupDescription => _t('pinSetupDescription');
  String get pin => _t('pin');
  String get confirmPin => _t('confirmPin');
  String get savePin => _t('savePin');
  String get unlock => _t('unlock');
  String get pinEnterMessage => _t('pinEnterMessage');
  String get pinMustBe4Digits => _t('pinMustBe4Digits');
  String get pinDoNotMatch => _t('pinDoNotMatch');
  String get wrongPin => _t('wrongPin');
  String get tooManyAttempts => _t('tooManyAttempts');
  String get logoutAndLoginAgain => _t('logoutAndLoginAgain');

  // Language picker labels
  String get english => _t('english');
  String get arabic => _t('arabic');

  // Card widgets labels
  String get expiry => _t('expiry');
  String get visible => _t('visible');
  String get secure => _t('secure');
  String get currentBalance => _t('currentBalance');
  String get spent => _t('spent');

  // Create card preview
  String get cardType => _t('cardType');
  String get usageMode => _t('usageMode');
  String get oneTimeUse => _t('oneTimeUse');
  String get reusable => _t('reusable');
  String get security => _t('security');
  String get virtualProtectionEnabled => _t('virtualProtectionEnabled');
  String get createCardHeaderDesc => _t('createCardHeaderDesc');
  String get tapToFlipBack => _t('tapToFlipBack');
  String get securityCode => _t('securityCode');
  String get paidWithVirtualCard => _t('paidWithVirtualCard');
  String get expense => _t('expense');

  // Notifications content helpers
  String notificationCardCreatedTitle() =>
      isArabic ? 'تم إنشاء البطاقة' : 'Card Created';

  String notificationCardCreatedBody(String last4) => isArabic
      ? 'بطاقتك الافتراضية •••• $last4 جاهزة الآن.'
      : 'Your virtual card •••• $last4 is ready.';

  String notificationCardFrozenTitle({required bool frozen}) => isArabic
      ? (frozen ? 'تم تجميد البطاقة' : 'تم إلغاء تجميد البطاقة')
      : (frozen ? 'Card Frozen' : 'Card Unfrozen');

  String notificationCardFrozenBody({
    required String last4,
    required bool frozen,
  }) => isArabic
      ? 'البطاقة •••• $last4 أصبحت ${frozen ? 'مجمّدة' : 'نشطة'}.'
      : 'Card •••• $last4 is now ${frozen ? 'frozen' : 'active'}.';

  String notificationTransferCompleteTitle() =>
      isArabic ? 'اكتمل التحويل' : 'Transfer Complete';

  String notificationTransferCompleteBody({
    required String receiver,
    required String amount,
  }) => isArabic
      ? 'تم إرسال $amount إلى $receiver.'
      : 'Sent $amount to $receiver.';

  // Profile
  String get noUserDataFound => _t('noUserDataFound');
  String get accountNumber => _t('accountNumber');
  String get personalInformation => _t('personalInformation');
  String get fullName => _t('fullName');
  String get email => _t('email');
  String get phoneNumber => _t('phoneNumber');
  String get settings => _t('settings');
  String get darkMode => _t('darkMode');
  String get enableDarkAppearance => _t('enableDarkAppearance');
  String get language => _t('language');
  String get logout => _t('logout');
  String get signOut => _t('signOut');

  static const Map<String, String> _en = {
    'appName': 'Smart Bank App',
    'smartBank': 'Smart Bank',
    'loading': 'Loading...',
    'cancel': 'Cancel',
    'logoutBtn': 'Logout',
    'home': 'Home',
    'cards': 'Cards',
    'activity': 'Activity',
    'profile': 'Profile',
    'seeAll': 'See all',
    'welcomeBack': 'Welcome Back',
    'loginSubtitle': 'Login to access your bank account securely.',
    'emailAddress': 'Email address',
    'password': 'Password',
    'forgotPassword': 'Forgot Password?',
    'login': 'Login',
    'loginHeroSubtitle':
        'Secure digital banking for cards, transfers, and analytics.',
    'protectedNote':
        'Protected with encrypted login and secure account access.',
    'welcomeBackShort': 'Welcome back',
    'userFallback': 'User',
    'yourMainCard': 'Your Main Card',
    'quickActions': 'Quick Actions',
    'manageCards': 'Manage cards',
    'transfer': 'Transfer',
    'sendMoney': 'Send money',
    'transactions': 'Transactions',
    'analytics': 'Analytics',
    'insights': 'Insights',
    'recentTransactions': 'Recent Transactions',
    'noTransactionsYet': 'No transactions yet',
    'myCards': 'My Cards',
    'newCard': 'New Card',
    'virtualVisaCards': 'Virtual Visa Cards',
    'virtualVisaCardsDesc':
        'Create and manage your secure virtual cards for online shopping and subscriptions.',
    'cardOverview': 'Card Overview',
    'totalCards': 'Total Cards',
    'activeCards': 'Active',
    'status': 'Status',
    'frozen': 'Frozen',
    'activeStatus': 'Active',
    'visibility': 'Visibility',
    'shown': 'Shown',
    'hidden': 'Hidden',
    'createCard': 'Create Card',
    'cardHolderName': 'Card Holder Name',
    'name': 'Name',
    'spendingLimit': 'Spending Limit',
    'oneTimeCard': 'One-Time Card',
    'oneTimeCardSubtitle': 'Card can be used for one payment session only',
    'issueVirtualVisa': 'Issue Virtual Visa',
    'cardDetails': 'Card Details',
    'cardNotFound': 'Card not found',
    'cardInformation': 'Card Information',
    'cardHolder': 'Card Holder',
    'cardNumber': 'Card Number',
    'expiryDate': 'Expiry Date',
    'cvv': 'CVV',
    'cardControls': 'Card Controls',
    'cardStatus': 'Card Status',
    'dataVisibility': 'Data Visibility',
    'hideCardData': 'Hide Card Data',
    'showCardData': 'Show Card Data',
    'unfreezeCard': 'Unfreeze Card',
    'freezeCard': 'Freeze Card',
    'deleteCard': 'Delete Card',
    'income': 'Income',
    'expenses': 'Expenses',
    'subscriptions': 'Subscriptions',
    'food': 'Food',
    'transfers': 'Transfers',
    'transferMoney': 'Transfer Money',
    'transferSuccessful': 'Transfer successful',
    'insufficientBalance': 'Insufficient balance',
    'receiverName': 'Receiver Name',
    'receiver': 'Receiver',
    'amount': 'Amount',
    'transferNote': 'Transfer Note',
    'availableBalance': 'Available Balance',
    'quickTransfer': 'Quick Transfer',
    'quickTransferDesc':
        'Send money securely to your contacts with a fast and simple transfer flow.',
    'recentRecipients': 'Recent Recipients',
    'transactionsTitle': 'Transactions',
    'searchTransactions': 'Search transactions',
    'all': 'All',
    'transferSingle': 'Transfer',
    'shopping': 'Shopping',
    'notifications': 'Notifications',
    'markAllRead': 'Mark all read',
    'noNotificationsYet': 'No notifications yet',
    'noCardsYet': 'No Cards Yet',
    'noCardsYetDesc':
        'Create your first virtual visa card to start secure online payments and card management.',
    'createVirtualCard': 'Create Virtual Card',
    'expiry': 'Expiry',
    'visible': 'Visible',
    'secure': 'Secure',
    'currentBalance': 'Current Balance',
    'spent': 'Spent',
    'cardType': 'Card Type',
    'usageMode': 'Usage Mode',
    'oneTimeUse': 'One-Time Use',
    'reusable': 'Reusable',
    'security': 'Security',
    'virtualProtectionEnabled': 'Virtual Protection Enabled',
    'createCardHeaderDesc':
        'Use it for safer online purchases, subscriptions, and controlled spending.',
    'tapToFlipBack': 'Tap to flip back',
    'securityCode': 'Security Code',
    'paidWithVirtualCard': 'Paid with virtual card',
    'expense': 'Expense',
    'setAppPin': 'Set App PIN',
    'pinSetupDescription':
        'Create a 4-digit PIN. You will use it to unlock the app.',
    'pin': 'PIN',
    'confirmPin': 'Confirm PIN',
    'savePin': 'Save PIN',
    'unlock': 'Unlock',
    'pinEnterMessage': 'Enter your 4-digit PIN to continue.',
    'pinMustBe4Digits': 'PIN must be 4 digits',
    'pinDoNotMatch': 'PINs do not match',
    'wrongPin': 'Wrong PIN',
    'tooManyAttempts': 'Too many attempts',
    'logoutAndLoginAgain': 'You can logout and login again.',
    'english': 'English',
    'arabic': 'Arabic',
    'noUserDataFound': 'No user data found',
    'accountNumber': 'Account Number',
    'personalInformation': 'Personal Information',
    'fullName': 'Full Name',
    'email': 'Email',
    'phoneNumber': 'Phone Number',
    'settings': 'Settings',
    'darkMode': 'Dark Mode',
    'enableDarkAppearance': 'Enable dark appearance',
    'language': 'Language',
    'logout': 'Logout',
    'signOut': 'Sign out',
  };

  static const Map<String, String> _ar = {
    'appName': 'تطبيق البنك الذكي',
    'smartBank': 'البنك الذكي',
    'loading': 'جارٍ التحميل...',
    'cancel': 'إلغاء',
    'logoutBtn': 'تسجيل الخروج',
    'home': 'الرئيسية',
    'cards': 'البطاقات',
    'activity': 'النشاط',
    'profile': 'الملف الشخصي',
    'seeAll': 'عرض الكل',
    'welcomeBack': 'مرحبًا بعودتك',
    'loginSubtitle': 'سجّل الدخول للوصول إلى حسابك البنكي بأمان.',
    'emailAddress': 'البريد الإلكتروني',
    'password': 'كلمة المرور',
    'forgotPassword': 'نسيت كلمة المرور؟',
    'login': 'دخول',
    'loginHeroSubtitle':
        'خدمات مصرفية رقمية آمنة للبطاقات والتحويلات والتحليلات.',
    'protectedNote': 'محمي بتسجيل دخول مشفّر ووصول آمن للحساب.',
    'welcomeBackShort': 'مرحبًا',
    'userFallback': 'مستخدم',
    'yourMainCard': 'بطاقتك الأساسية',
    'quickActions': 'إجراءات سريعة',
    'manageCards': 'إدارة البطاقات',
    'transfer': 'تحويل',
    'sendMoney': 'إرسال أموال',
    'transactions': 'المعاملات',
    'analytics': 'التحليلات',
    'insights': 'ملخّص',
    'recentTransactions': 'آخر المعاملات',
    'noTransactionsYet': 'لا توجد معاملات بعد',
    'myCards': 'بطاقاتي',
    'newCard': 'بطاقة جديدة',
    'virtualVisaCards': 'بطاقات فيزا افتراضية',
    'virtualVisaCardsDesc':
        'أنشئ وأدر بطاقات افتراضية آمنة للتسوق عبر الإنترنت والاشتراكات.',
    'cardOverview': 'نظرة عامة على البطاقات',
    'totalCards': 'إجمالي البطاقات',
    'activeCards': 'النشطة',
    'status': 'الحالة',
    'frozen': 'مجمّدة',
    'activeStatus': 'نشطة',
    'visibility': 'إظهار البيانات',
    'shown': 'مُظهرة',
    'hidden': 'مخفية',
    'createCard': 'إنشاء بطاقة',
    'cardHolderName': 'اسم حامل البطاقة',
    'name': 'الاسم',
    'spendingLimit': 'حد الصرف',
    'oneTimeCard': 'بطاقة لمرة واحدة',
    'oneTimeCardSubtitle': 'يمكن استخدام البطاقة لعملية دفع واحدة فقط',
    'issueVirtualVisa': 'إصدار فيزا افتراضية',
    'cardDetails': 'تفاصيل البطاقة',
    'cardNotFound': 'لم يتم العثور على البطاقة',
    'cardInformation': 'معلومات البطاقة',
    'cardHolder': 'حامل البطاقة',
    'cardNumber': 'رقم البطاقة',
    'expiryDate': 'تاريخ الانتهاء',
    'cvv': 'CVV',
    'cardControls': 'التحكم بالبطاقة',
    'cardStatus': 'حالة البطاقة',
    'dataVisibility': 'إظهار/إخفاء البيانات',
    'hideCardData': 'إخفاء بيانات البطاقة',
    'showCardData': 'إظهار بيانات البطاقة',
    'unfreezeCard': 'إلغاء تجميد البطاقة',
    'freezeCard': 'تجميد البطاقة',
    'deleteCard': 'حذف البطاقة',
    'income': 'الدخل',
    'expenses': 'المصروفات',
    'subscriptions': 'الاشتراكات',
    'food': 'الطعام',
    'transfers': 'التحويلات',
    'transferMoney': 'تحويل أموال',
    'transferSuccessful': 'تم التحويل بنجاح',
    'insufficientBalance': 'الرصيد غير كافٍ',
    'receiverName': 'اسم المستفيد',
    'receiver': 'المستفيد',
    'amount': 'المبلغ',
    'transferNote': 'ملاحظة التحويل',
    'availableBalance': 'الرصيد المتاح',
    'quickTransfer': 'تحويل سريع',
    'quickTransferDesc':
        'أرسل الأموال بأمان إلى جهات الاتصال عبر تحويل سريع وبسيط.',
    'recentRecipients': 'المستفيدون الأخيرون',
    'transactionsTitle': 'المعاملات',
    'searchTransactions': 'ابحث عن المعاملات',
    'all': 'الكل',
    'transferSingle': 'تحويل',
    'shopping': 'التسوق',
    'notifications': 'الإشعارات',
    'markAllRead': 'تحديد الكل كمقروء',
    'noNotificationsYet': 'لا توجد إشعارات بعد',
    'noCardsYet': 'لا توجد بطاقات بعد',
    'noCardsYetDesc':
        'أنشئ أول بطاقة فيزا افتراضية للبدء بالمدفوعات الآمنة وإدارة البطاقات.',
    'createVirtualCard': 'إنشاء بطاقة افتراضية',
    'expiry': 'الانتهاء',
    'visible': 'مرئية',
    'secure': 'آمن',
    'currentBalance': 'الرصيد الحالي',
    'spent': 'المصروف',
    'cardType': 'نوع البطاقة',
    'usageMode': 'وضع الاستخدام',
    'oneTimeUse': 'استخدام لمرة واحدة',
    'reusable': 'قابلة لإعادة الاستخدام',
    'security': 'الأمان',
    'virtualProtectionEnabled': 'حماية افتراضية مفعلة',
    'createCardHeaderDesc':
        'استخدمها لشراء أكثر أمانًا عبر الإنترنت والاشتراكات والتحكم بالإنفاق.',
    'tapToFlipBack': 'اضغط للعودة للوجه الأمامي',
    'securityCode': 'رمز الأمان',
    'paidWithVirtualCard': 'تم الدفع ببطاقة افتراضية',
    'expense': 'مصروف',
    'setAppPin': 'تعيين رمز PIN للتطبيق',
    'pinSetupDescription':
        'أنشئ رمز PIN مكوّن من 4 أرقام. ستستخدمه لفتح التطبيق.',
    'pin': 'PIN',
    'confirmPin': 'تأكيد رمز PIN',
    'savePin': 'حفظ رمز PIN',
    'unlock': 'فتح',
    'pinEnterMessage': 'أدخل رمز PIN المكوّن من 4 أرقام للمتابعة.',
    'pinMustBe4Digits': 'يجب أن يكون رمز PIN 4 أرقام',
    'pinDoNotMatch': 'رمزا PIN غير متطابقين',
    'wrongPin': 'رمز PIN غير صحيح',
    'tooManyAttempts': 'عدد محاولات كبير جدًا',
    'logoutAndLoginAgain': 'يمكنك تسجيل الخروج وتسجيل الدخول مرة أخرى.',
    'english': 'الإنجليزية',
    'arabic': 'العربية',
    'noUserDataFound': 'لا توجد بيانات للمستخدم',
    'accountNumber': 'رقم الحساب',
    'personalInformation': 'المعلومات الشخصية',
    'fullName': 'الاسم الكامل',
    'email': 'البريد الإلكتروني',
    'phoneNumber': 'رقم الهاتف',
    'settings': 'الإعدادات',
    'darkMode': 'الوضع الداكن',
    'enableDarkAppearance': 'تفعيل المظهر الداكن',
    'language': 'اللغة',
    'logout': 'تسجيل الخروج',
    'signOut': 'خروج',
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any(
    (l) => l.languageCode == locale.languageCode,
  );

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

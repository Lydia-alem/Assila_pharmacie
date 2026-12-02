import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const supportedLocales = [
    Locale('en'),
    Locale('fr'),
    Locale('ar'),
  ];

  static const LocalizationsDelegate<AppLocalizations> delegate =
  _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _strings = {
    'en': {
      // -------- General --------
      'app_name': 'Assila Pharmacy',
      'welcome': 'Welcome',
      'client': 'Client',
      'dashboard': 'Dashboard',
      'save': 'Save',
      'saving': 'Saving...',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'edit': 'Edit',
      'update': 'Update',
      'create': 'Create',
      'confirm': 'Confirm',
      'close': 'Close',
      'loading': 'Loading...',
      'error_generic': 'Something went wrong',
      'retry': 'Retry',
      'required': 'Required',
      'invalid_number': 'Invalid number',
      'invalid_email': 'Invalid email',
      'password_short': 'Password too short',
      'min_4_chars': 'Min 4 chars',
      'name_required': 'Name required',

      // -------- Auth --------
      'login': 'Login',
      'register': 'Register',
      'logout': 'Logout',
      'email': 'Email',
      'password': 'Password',
      'full_name': 'Full name',
      'new_password_hint': 'New password (leave empty to keep)',
      'no_account': "Don't have an account? Register",
      'have_account': 'Already have an account? Login',
      'create_account': 'Create Account',
      'account_created': 'Account created! Please login.',
      'connection_error': 'Connection error',
      'invalid_credentials': 'Invalid credentials',
      'email_used': 'Email already used',

      // -------- Home / Browse --------
      'search_hint': 'Search medicines...',
      'no_products': 'No products found',
      'no_products_yet': 'No products yet. Add your first one!',
      'in_stock': 'In stock',
      'out_of_stock': 'Out of stock',
      'available': 'Available',
      'price': 'Price',
      'quantity': 'Quantity',
      'status': 'Status',
      'qty_short': 'Qty',

      // -------- Product --------
      'product_name': 'Name',
      'product_description': 'Description',
      'product_price_da': 'Price (DA)',
      'product_quantity': 'Quantity',
      'product_photo_choose': 'Choose product photo',
      'product_photo_change': 'Change photo',
      'new_product': 'New Product',
      'edit_product': 'Edit Product',
      'delete_product': 'Delete product?',
      'remove_confirm': 'Remove "{name}" from store?',
      'could_not_save': 'Could not save product',

      // -------- Cart --------
      'my_cart': 'My Cart',
      'add_to_cart': 'Add to cart',
      'empty_cart': 'Your cart is empty',
      'total': 'Total',
      'place_order': 'Place Order',
      'placing_order': 'Placing order...',
      'order_placed': 'Order #{id} placed successfully!',
      'checkout_failed': 'Checkout failed',
      'each': 'each',
      'added_to_cart': '{name} added to cart',

      // -------- Orders --------
      'my_orders': 'My Orders',
      'order_history': 'Order History',
      'no_orders': 'No orders yet',
      'order_number': 'Order #{id}',
      'date': 'Date',
      'items': 'Items',
      'not_logged_in': 'Not logged in',

      // -------- Settings --------
      'settings': 'Settings',
      'language': 'Language',
      'english': 'English',
      'french': 'French',
      'arabic': 'Arabic',
      'dark_mode': 'Dark Mode',
      'light_mode': 'Light Mode',
      'system_theme': 'System',

      // -------- Profile --------
      'profile': 'Profile',
      'profile_updated': 'Profile updated',
      'choose_address': 'Choose address on map',
      'pinned_location': 'Pinned location',
      'pinned_on_map': 'Pinned on map',
      'pick_location': 'Pick your location',
      'tap_map_hint': 'Tap the map to place the pin',
      'confirm_address': 'Confirm this address',

      // -------- Errors --------
      'error_prefix': 'Error',
    },

    'fr': {
      'app_name': 'Pharmacie Assila',
      'welcome': 'Bienvenue',
      'client': 'Client',
      'dashboard': 'Tableau de bord',
      'save': 'Enregistrer',
      'saving': 'Enregistrement...',
      'cancel': 'Annuler',
      'delete': 'Supprimer',
      'edit': 'Modifier',
      'update': 'Mettre à jour',
      'create': 'Créer',
      'confirm': 'Confirmer',
      'close': 'Fermer',
      'loading': 'Chargement...',
      'error_generic': 'Une erreur est survenue',
      'retry': 'Réessayer',
      'required': 'Obligatoire',
      'invalid_number': 'Nombre invalide',
      'invalid_email': 'Email invalide',
      'password_short': 'Mot de passe trop court',
      'min_4_chars': 'Min 4 caractères',
      'name_required': 'Nom requis',

      'login': 'Connexion',
      'register': "S'inscrire",
      'logout': 'Déconnexion',
      'email': 'Email',
      'password': 'Mot de passe',
      'full_name': 'Nom complet',
      'new_password_hint': 'Nouveau mot de passe (vide pour garder)',
      'no_account': "Pas de compte ? S'inscrire",
      'have_account': 'Déjà un compte ? Connexion',
      'create_account': 'Créer un compte',
      'account_created': 'Compte créé ! Connectez-vous.',
      'connection_error': 'Erreur de connexion',
      'invalid_credentials': 'Identifiants invalides',
      'email_used': 'Email déjà utilisé',

      'search_hint': 'Rechercher des médicaments...',
      'no_products': 'Aucun produit trouvé',
      'no_products_yet': 'Aucun produit. Ajoutez le premier !',
      'in_stock': 'En stock',
      'out_of_stock': 'Rupture',
      'available': 'Disponible',
      'price': 'Prix',
      'quantity': 'Quantité',
      'status': 'Statut',
      'qty_short': 'Qté',

      'product_name': 'Nom',
      'product_description': 'Description',
      'product_price_da': 'Prix (DA)',
      'product_quantity': 'Quantité',
      'product_photo_choose': 'Choisir une photo',
      'product_photo_change': 'Changer la photo',
      'new_product': 'Nouveau produit',
      'edit_product': 'Modifier le produit',
      'delete_product': 'Supprimer le produit ?',
      'remove_confirm': 'Retirer "{name}" du magasin ?',
      'could_not_save': 'Impossible d\'enregistrer',

      'my_cart': 'Mon Panier',
      'add_to_cart': 'Ajouter au panier',
      'empty_cart': 'Votre panier est vide',
      'total': 'Total',
      'place_order': 'Commander',
      'placing_order': 'Commande en cours...',
      'order_placed': 'Commande #{id} passée avec succès !',
      'checkout_failed': 'Échec de la commande',
      'each': 'chacun',
      'added_to_cart': '{name} ajouté au panier',

      'my_orders': 'Mes Commandes',
      'order_history': 'Historique des commandes',
      'no_orders': 'Aucune commande',
      'order_number': 'Commande #{id}',
      'date': 'Date',
      'items': 'Articles',
      'not_logged_in': 'Non connecté',

      'settings': 'Paramètres',
      'language': 'Langue',
      'english': 'Anglais',
      'french': 'Français',
      'arabic': 'Arabe',
      'dark_mode': 'Mode Sombre',
      'light_mode': 'Mode Clair',
      'system_theme': 'Système',

      'profile': 'Profil',
      'profile_updated': 'Profil mis à jour',
      'choose_address': 'Choisir l\'adresse sur la carte',
      'pinned_location': 'Position épinglée',
      'pinned_on_map': 'Épinglé sur la carte',
      'pick_location': 'Choisir votre position',
      'tap_map_hint': 'Appuyez sur la carte pour placer l\'épingle',
      'confirm_address': 'Confirmer cette adresse',

      'error_prefix': 'Erreur',
    },

    'ar': {
      'app_name': 'صيدلية أصيلة',
      'welcome': 'مرحبا',
      'client': 'عميل',
      'dashboard': 'لوحة التحكم',
      'save': 'حفظ',
      'saving': 'جاري الحفظ...',
      'cancel': 'إلغاء',
      'delete': 'حذف',
      'edit': 'تعديل',
      'update': 'تحديث',
      'create': 'إنشاء',
      'confirm': 'تأكيد',
      'close': 'إغلاق',
      'loading': 'جاري التحميل...',
      'error_generic': 'حدث خطأ ما',
      'retry': 'إعادة المحاولة',
      'required': 'مطلوب',
      'invalid_number': 'رقم غير صالح',
      'invalid_email': 'بريد إلكتروني غير صالح',
      'password_short': 'كلمة المرور قصيرة',
      'min_4_chars': '4 أحرف على الأقل',
      'name_required': 'الاسم مطلوب',

      'login': 'تسجيل الدخول',
      'register': 'إنشاء حساب',
      'logout': 'تسجيل الخروج',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'full_name': 'الاسم الكامل',
      'new_password_hint': 'كلمة مرور جديدة (اتركها فارغة للإبقاء)',
      'no_account': 'ليس لديك حساب؟ سجّل',
      'have_account': 'لديك حساب؟ سجّل الدخول',
      'create_account': 'إنشاء حساب',
      'account_created': 'تم إنشاء الحساب! سجّل الدخول.',
      'connection_error': 'خطأ في الاتصال',
      'invalid_credentials': 'بيانات غير صحيحة',
      'email_used': 'البريد مستخدم بالفعل',

      'search_hint': 'ابحث عن الأدوية...',
      'no_products': 'لا توجد منتجات',
      'no_products_yet': 'لا توجد منتجات بعد. أضف الأول!',
      'in_stock': 'متوفر',
      'out_of_stock': 'غير متوفر',
      'available': 'متاح',
      'price': 'السعر',
      'quantity': 'الكمية',
      'status': 'الحالة',
      'qty_short': 'الكمية',

      'product_name': 'الاسم',
      'product_description': 'الوصف',
      'product_price_da': 'السعر (دج)',
      'product_quantity': 'الكمية',
      'product_photo_choose': 'اختر صورة المنتج',
      'product_photo_change': 'تغيير الصورة',
      'new_product': 'منتج جديد',
      'edit_product': 'تعديل المنتج',
      'delete_product': 'حذف المنتج؟',
      'remove_confirm': 'إزالة "{name}" من المتجر؟',
      'could_not_save': 'تعذّر الحفظ',

      'my_cart': 'سلتي',
      'add_to_cart': 'أضف إلى السلة',
      'empty_cart': 'سلتك فارغة',
      'total': 'المجموع',
      'place_order': 'إتمام الطلب',
      'placing_order': 'جاري الطلب...',
      'order_placed': 'تم الطلب #{id} بنجاح!',
      'checkout_failed': 'فشل الطلب',
      'each': 'للوحدة',
      'added_to_cart': '{name} أضيف إلى السلة',

      'my_orders': 'طلباتي',
      'order_history': 'سجل الطلبات',
      'no_orders': 'لا توجد طلبات',
      'order_number': 'طلب #{id}',
      'date': 'التاريخ',
      'items': 'العناصر',
      'not_logged_in': 'غير مسجل الدخول',

      'settings': 'الإعدادات',
      'language': 'اللغة',
      'english': 'الإنجليزية',
      'french': 'الفرنسية',
      'arabic': 'العربية',
      'dark_mode': 'الوضع الداكن',
      'light_mode': 'الوضع الفاتح',
      'system_theme': 'النظام',

      'profile': 'الملف الشخصي',
      'profile_updated': 'تم تحديث الملف',
      'choose_address': 'اختر العنوان على الخريطة',
      'pinned_location': 'موقع مثبّت',
      'pinned_on_map': 'مثبّت على الخريطة',
      'pick_location': 'اختر موقعك',
      'tap_map_hint': 'اضغط على الخريطة لوضع الدبوس',
      'confirm_address': 'تأكيد هذا العنوان',

      'error_prefix': 'خطأ',
    },
  };

  /// Translate a key, with optional `{name}` placeholder replacement.
  String t(String key, {Map<String, String>? args}) {
    var value = _strings[locale.languageCode]?[key] ??
        _strings['en']![key] ??
        key;
    if (args != null) {
      args.forEach((k, v) => value = value.replaceAll('{$k}', v));
    }
    return value;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales
          .any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
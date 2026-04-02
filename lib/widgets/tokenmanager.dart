// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';

//////////// Token Manager ////////////
class TokenManager {
  static final TokenManager _instance = TokenManager._internal();

  factory TokenManager() {
    return _instance;
  }

  TokenManager._internal();

  String _token = '';

  String get token => _token;

  Future<void> setToken(String token) async {
    _token = token;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('token', token);
  }

  Future<void> loadToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token') ?? '';
  }
}

//////////// Id Manager ////////////
class IdManager {
  static final IdManager _instanceid = IdManager._internal();

  factory IdManager() {
    return _instanceid;
  }

  IdManager._internal();

  String _id = '';

  String get id => _id;

  Future<void> setId(String id) async {
    _id = id;
    SharedPreferences prefsid = await SharedPreferences.getInstance();
    prefsid.setString('id', id);
  }

  Future<void> loadId() async {
    SharedPreferences prefsid = await SharedPreferences.getInstance();
    _id = prefsid.getString('id') ?? '';
  }
}

//////////// Email Manager ////////////
class EmailManager {
  static final EmailManager _instanceEmail = EmailManager._internal();

  factory EmailManager() {
    return _instanceEmail;
  }

  EmailManager._internal();

  String _email = '';

  String get email => _email;

  Future<void> setEmail(String email) async {
    _email = email;
    SharedPreferences prefsemail = await SharedPreferences.getInstance();
    prefsemail.setString('email', email);
  }

  Future<void> loadEmail() async {
    SharedPreferences prefsemail = await SharedPreferences.getInstance();
    _email = prefsemail.getString('email') ?? '';
  }
}

//////////// Phone Manager ////////////
class PhoneManager {
  static final PhoneManager _instancePhone = PhoneManager._internal();

  factory PhoneManager() {
    return _instancePhone;
  }

  PhoneManager._internal();

  String _phone = '';

  String get phone => _phone;

  Future<void> setPhone(String phone) async {
    _phone = phone;
    SharedPreferences prefsphone = await SharedPreferences.getInstance();
    prefsphone.setString('phone', phone);
  }

  Future<void> loadPhone() async {
    SharedPreferences prefsphone = await SharedPreferences.getInstance();
    _phone = prefsphone.getString('phone') ?? '';
  }
}

//////////// Namezip Manager ////////////
class NamezipManager {
  static final NamezipManager _instanceNamezip = NamezipManager._internal();

  factory NamezipManager() {
    return _instanceNamezip;
  }

  NamezipManager._internal();

  String _namezip = '';

  String get namezip => _namezip;

  Future<void> setNamezip(String namezip) async {
    _namezip = namezip;
    SharedPreferences prefsnamezip = await SharedPreferences.getInstance();
    prefsnamezip.setString('namezip', namezip);
  }

  Future<void> loadNamezip() async {
    SharedPreferences prefsnamezip = await SharedPreferences.getInstance();
    _namezip = prefsnamezip.getString('namezip') ?? '';
  }
}

//////////// Region Manager ////////////
class RegionManager {
  static final RegionManager _instanceRegion = RegionManager._internal();

  factory RegionManager() {
    return _instanceRegion;
  }

  RegionManager._internal();

  String _region = '';

  String get region => _region;

  Future<void> setRegion(String region) async {
    _region = region;
    SharedPreferences prefsregion = await SharedPreferences.getInstance();
    prefsregion.setString('region', region);
  }

  Future<void> loadRegion() async {
    SharedPreferences prefsregion = await SharedPreferences.getInstance();
    _region = prefsregion.getString('region') ?? '';
  }
}

//////////// Image Manager ////////////
class ImageManager {
  static final ImageManager _instanceImage = ImageManager._internal();

  factory ImageManager() {
    return _instanceImage;
  }

  ImageManager._internal();

  String _image = '';

  String get image => _image;

  Future<void> setImage(String image) async {
    _image = image;
    SharedPreferences prefsimage = await SharedPreferences.getInstance();
    prefsimage.setString('image', image);
  }

  Future<void> loadImage() async {
    SharedPreferences prefsimage = await SharedPreferences.getInstance();
    _image = prefsimage.getString('image') ?? '';
  }
}

//////////// Nameuser Manager ////////////
class NameuserManager {
  static final NameuserManager _instanceNameuser = NameuserManager._internal();

  factory NameuserManager() {
    return _instanceNameuser;
  }

  NameuserManager._internal();

  String _nameuser = '';

  String get nameuser => _nameuser;

  Future<void> setNameuser(String nameuser) async {
    _nameuser = nameuser;
    SharedPreferences prefsnameuser = await SharedPreferences.getInstance();
    prefsnameuser.setString('nameuser', nameuser);
  }

  Future<void> loadNameuser() async {
    SharedPreferences prefsnameuser = await SharedPreferences.getInstance();
    _nameuser = prefsnameuser.getString('nameuser') ?? '';
  }
}

//////////// uCoins Manager ////////////
class UcoinsManager {
  static final UcoinsManager _instanceUcoins = UcoinsManager._internal();

  factory UcoinsManager() {
    return _instanceUcoins;
  }

  UcoinsManager._internal();

  String _ucoins = '';

  String get ucoins => _ucoins;

  Future<void> setUcoins(String ucoins) async {
    _ucoins = ucoins;
    SharedPreferences prefsucoins = await SharedPreferences.getInstance();
    prefsucoins.setString('ucoins', ucoins);
  }

  Future<void> loadUcoins() async {
    SharedPreferences prefsucoins = await SharedPreferences.getInstance();
    _ucoins = prefsucoins.getString('ucoins') ?? '';
  }
}

//////////// Devise Manager ////////////
class DeviseManager {
  static final DeviseManager _instanceDevise = DeviseManager._internal();

  factory DeviseManager() {
    return _instanceDevise;
  }

  DeviseManager._internal();

  String _devise = '';

  String get devise => _devise;

  Future<void> setDevise(String devise) async {
    _devise = devise;
    SharedPreferences prefsdevise = await SharedPreferences.getInstance();
    prefsdevise.setString('devise', _devise);
  }

  Future<void> loadDevise() async {
    SharedPreferences prefsdevise = await SharedPreferences.getInstance();
    _devise = prefsdevise.getString('devise') ?? '';
  }
}

//////////// ActiveBalance Manager ////////////
class ActiveBalanceManager {
  static final ActiveBalanceManager _instanceActiveBalance =
      ActiveBalanceManager._internal();

  factory ActiveBalanceManager() {
    return _instanceActiveBalance;
  }

  ActiveBalanceManager._internal();

  String _activeBalance = '';

  String get activeBalance => _activeBalance;

  Future<void> setActiveBalance(String activeBalance) async {
    _activeBalance = activeBalance;
    SharedPreferences prefsactiveBalance =
        await SharedPreferences.getInstance();
    prefsactiveBalance.setString('activeBalance', _activeBalance);
  }

  Future<void> loadActiveBalance() async {
    SharedPreferences prefsactiveBalance =
        await SharedPreferences.getInstance();
    _activeBalance = prefsactiveBalance.getString('activeBalance') ?? '';
  }
}

////////////  Cin Manager ////////////
class CinManager {
  static final CinManager _instanceCin = CinManager._internal();

  factory CinManager() {
    return _instanceCin;
  }

  CinManager._internal();

  String _cin = '';

  String get cin => _cin;

  Future<void> setCin(String cin) async {
    _cin = cin;
    SharedPreferences prefscin = await SharedPreferences.getInstance();
    prefscin.setString('cin', cin);
  }

  Future<void> loadCin() async {
    SharedPreferences prefscin = await SharedPreferences.getInstance();
    _cin = prefscin.getString('cin') ?? '';
  }
}

class FirstAuthManager {
  static final FirstAuthManager _instanceFirstAuth =
      FirstAuthManager._internal();

  factory FirstAuthManager() {
    return _instanceFirstAuth;
  }

  FirstAuthManager._internal();

  int _firstAuth = 0;
  int get firstAuth => _firstAuth;

  Future<void> setFirstAuth(int firstAuth) async {
    _firstAuth = firstAuth;
    SharedPreferences prefsFirstAuth = await SharedPreferences.getInstance();
    prefsFirstAuth.setInt('firstAuth', firstAuth);

    // Print the value after saving
    print('FirstAuth value saved: $_firstAuth');
  }

  Future<void> updateFirstAuth(int newFirstAuth) async {
    _firstAuth = newFirstAuth;
    SharedPreferences prefsFirstAuth = await SharedPreferences.getInstance();
    await prefsFirstAuth.setInt('firstAuth', newFirstAuth);

    // Print the updated value
    print('FirstAuth value updated: $_firstAuth');
  }

  Future<void> loadFirstAuth() async {
    SharedPreferences prefsFirstAuth = await SharedPreferences.getInstance();
    _firstAuth = prefsFirstAuth.getInt('firstAuth') ?? 1;
  }
}

// Example of setting the first login

class FirstManager {
  static final FirstManager _instanceFirst = FirstManager._internal();

  factory FirstManager() {
    return _instanceFirst;
  }

  FirstManager._internal();

  int _first = 0;

  int get first => _first;

  Future<void> setFirst(int first) async {
    _first = first;
    SharedPreferences prefsFirst = await SharedPreferences.getInstance();
    prefsFirst.setInt('first', first);

    // Print the value after saving
    print('First value saved: $_first');
  }

  Future<void> updateFirst(int newValue) async {
    _first = newValue;
    SharedPreferences prefsFirst = await SharedPreferences.getInstance();
    await prefsFirst.setInt('first', newValue);

    // Print the updated value
    print('First value updated: $_first');
  }

  Future<void> loadFirst() async {
    SharedPreferences prefsfirst = await SharedPreferences.getInstance();
    _first = prefsfirst.getInt('first') ?? 1;
  }
}

class AppTourManager {
  static final AppTourManager _instance = AppTourManager._internal();

  factory AppTourManager() {
    return _instance;
  }

  AppTourManager._internal();

  bool _appTour = true;

  bool get appTour => _appTour;

  Future<void> setAppTour(bool appTour) async {
    _appTour = appTour;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('app_tour', appTour);

    // Print the value after saving
    print('AppTour value saved from backend: $_appTour');
  }

  Future<void> updateAppTour(bool newValue) async {
    _appTour = newValue;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('app_tour', newValue);

    // Print the updated value
    print('AppTour value updated: $_appTour');
  }

  Future<void> loadAppTour() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _appTour = prefs.getBool('app_tour') ?? false;
  }
}

class CurrentLevelManager {
  static final CurrentLevelManager _instanceCurrentLevel =
      CurrentLevelManager._internal();

  factory CurrentLevelManager() {
    return _instanceCurrentLevel;
  }

  CurrentLevelManager._internal();

  int _current_level = 0;

  int get current_level => _current_level;

  Future<void> set_Current_Level(int current_level) async {
    _current_level = current_level;
    SharedPreferences prefs_current_level =
        await SharedPreferences.getInstance();
    prefs_current_level.setInt('current_level', _current_level);
  }

  Future<void> update_Current_Level(int newValue) async {
    _current_level = newValue;
    SharedPreferences prefsFirst = await SharedPreferences.getInstance();
    await prefsFirst.setInt('current_level', newValue);
  }

  Future<void> load_Current_Level() async {
    SharedPreferences prefs_current_level =
        await SharedPreferences.getInstance();
    _current_level = prefs_current_level.getInt('current_level') ?? 1;
  }
}
// // Example of setting the token
// TokenManager().setToken('your_token_here');

// // Example of getting the token
// String token = TokenManager().token;

// // Example of loading the token
// await TokenManager().loadToken();

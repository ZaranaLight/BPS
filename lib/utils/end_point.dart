class EndPoints {
  /// base url
  static const String baseUrl = "https://d1kmkoh8zbojmu.cloudfront.net";
  static const String v1User = "$baseUrl/v1/user";
  static const String v1 = "$baseUrl/v1";

  static const register = "$v1User/register";
  static const verify = "$v1User/verify";
  static const resend = "$v1User/resend";
  static const pin = "$v1User/pin";
  static const login = "$v1User/login";
  static const loginOtp = "$v1User/login/otp";
  static const loginPin = "$v1User/login/pin";
  static const supports =
      "$v1User/supports"; // this api is for get list of all ticket
  static const support = "$v1User/support"; // this api is for create ticket
  static const kyc = "$v1User/kyc";
  static const changePin = "$v1User/change-pin";
  static const biometric = "$v1User/biometric";
  static const forgotPin = "$v1User/forgot-pin";
  static const loginBiometric = "$v1User/login/biometric";
  static const deleteAccount = "$v1User/delete";

  /// --------------------------------- vault ---------------------------------
  static const vaultKyc = "$v1/vault/kyc";
  static const userProfile = "$v1/vault/user-profile";
  static const currencyPairList = "$v1/pair/pairs";
  static const getFavouritePairs = "$v1/pair/favourite-pairs";
  static const setFavouritePair = "$v1/pair/favourite-pair";

  /// -------------------------------------------------------------------

  static const addNewKid = "$v1/kid/create";
  static const updateKid = "$v1/kid/update";
  static const getKidList = "$v1/kid/kids";

  static const pairDetail = "$v1/pair";

  ///---------------------------asset---------------------------------------
  static const smartWalletBalanceApi = "$v1/vault/balance";
  static const userDetailAPI = "$v1/vault/user-details";

  /// -------------------------------------------------------------------

  static const blockchainCurrency = "$v1/vault/blockchain-currency";
  static const tradeHistory = "$v1/exchange/vault-exchange-list";
  static const quickBuy = "$v1/exchange/create-exchange?dryRun=true";
/// -------------------------------------------------------------------

}

import 'package:encrypt/encrypt.dart';
import 'package:pointycastle/asymmetric/api.dart'; // For RSAKeyParser

const publicKeyPem = '''
-----BEGIN PUBLIC KEY-----
MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAoxmChjTp6cc/JEHsORTd
2hXkHCZb6qoaVf5WFf5upxMhi9SKL0g+VR8DCN8fMuypcRpNm/59tsOZjbCMcVq5
T1QycKDqJeSTeyLtBSg62HqdmCExrAOfwFi3pO2gLXxq6pMRq6/fdGbLnB6iU7yv
w7wRPfRv87f3EG+t8G9EgLhYht2GrKTd3u+kEZTPpX4QTWIglHL98sjS83b2cxdo
fxTlwlgVpDoazaLFPK8Yrjb0zFpUpTP8nFZPMsedtpShZDBSU3khAvRYcYf8qe6d
6CbP2Jzvnh+jxfOKYZCFPtkh6I281Z88IwoOGQPjvj/YcjgKb04n5s0gXRqT3wIl
1iCRgV+h+SqzGNJHj1JUGbgmb0AnCyPbt6s+cBYSyU0rfz8AG9LvBEeeFDFfre2L
0/IIi63yBVBOd5a7gtif9WTA4oW8FlowE/sU+tHfK53xgBoBwr7NcUctGYsZc3E3
X6TL7Yp9CtlTi7WJJVs8l0/q2lwpvDXEYKxQzP0PQrcSK2NrUc4PVwB31s65GTQT
+y4RCNC3MnpWAb5aGQlAnhiHHV7GBlDEos9ASYajsV2C2eME0VRQwZ4BATpfBJT5
X8PdZ9NC9mNMSn8syg9Q+AKoOzVzg/TyQe/ZQptzRcOI0CIiFpFKyZXJpoyz1xeP
ulDkSWLhtoEnrf7mxCb80uECAwEAAQ==
-----END PUBLIC KEY-----''';

RSAPublicKey parsePublicKeyFromPem(String pem) {
  final publicKey = RSAKeyParser().parse(pem) as RSAPublicKey;
  return publicKey;
}

String encryptText(String text) {
  final publicKey = parsePublicKeyFromPem(publicKeyPem);
  final encrypter = Encrypter(RSA(publicKey: publicKey, encoding: RSAEncoding.OAEP));
  final encrypted = encrypter.encrypt(text);
  return encrypted.base64;
}
import 'package:password_manager/src/domain/services/cryptor/decrytor.dart';
import 'package:password_manager/src/domain/services/cryptor/encryptor.dart';

class CryptorService {
  final Encryptor encryptor;
  final Decryptor decryptor;

  CryptorService({required this.encryptor, required this.decryptor});
}

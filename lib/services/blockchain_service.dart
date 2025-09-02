import 'dart:math';

class BlockchainService {
  static final BlockchainService _instance = BlockchainService._internal();
  factory BlockchainService() => _instance;
  BlockchainService._internal();

  final Random _random = Random();

  Future<String> storeCertificate({
    required String studentId,
    required String ipfsHash,
    required DateTime issuedDate,
  }) async {
    await Future.delayed(Duration(seconds: 1 + _random.nextInt(2)));
    if (_random.nextDouble() < 0.05) {
      throw Exception('Transaction failed: Network error');
    }
    return _generateTransactionHash();
  }

  Future<bool> verifyCertificate({
    required String certificateId,
    required String blockchainHash,
  }) async {
    await Future.delayed(Duration(seconds: 1 + _random.nextInt(2)));
    return _random.nextDouble() < 0.95;
  }

  String _generateTransactionHash() {
    const chars = '0123456789abcdef';
    return '0x' +
        List.generate(64, (_) => chars[_random.nextInt(chars.length)]).join();
  }

  String generateWalletAddress() {
    const chars = '0123456789abcdef';
    return '0x' +
        List.generate(40, (_) => chars[_random.nextInt(chars.length)]).join();
  }

  // **Ensure this exists**:
  String generateIPFSHash() {
    const chars =
        '123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz';
    return 'Qm' +
        List.generate(44, (_) => chars[_random.nextInt(chars.length)]).join();
  }
}

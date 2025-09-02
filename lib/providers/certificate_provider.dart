import 'package:flutter/material.dart';
import '../models/certificate_model.dart';
import '../services/storage_service.dart';
import '../services/blockchain_service.dart';

class CertificateProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService.instance;
  final BlockchainService _blockchainService = BlockchainService();

  List<Certificate> _certificates = [];
  bool _isLoading = false;
  String? _errorMessage;
  Map<String, int> _stats = {};

  List<Certificate> get certificates => _certificates;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Map<String, int> get stats => _stats;

  List<Certificate> get recentCertificates {
    final sorted = List<Certificate>.from(_certificates)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(5).toList();
  }

  Future<void> initialize() async {
    await loadCertificates();
    await _loadMockData();
    await loadStats();
  }

  Future<void> loadCertificates() async {
    setLoading(true);
    clearError();
    try {
      _certificates = await _storageService.getCertificates();
    } catch (e) {
      setError('Failed to load: $e');
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  Future<void> _loadMockData() async {
    if (_certificates.isEmpty) {
      final mockCerts = [
        Certificate(
          id: 'cert_001',
          studentName: 'John Doe',
          institutionName: 'Flutter University',
          courseTitle: 'Advanced Mobile Development',
          issueDate: DateTime.now().subtract(const Duration(days: 30)),
          type: CertificateType.academic,
          ipfsHash: _blockchainService.generateIPFSHash(),
          blockchainHash: _blockchainService.generateWalletAddress(),
          status: CertificateStatus.verified,
          qrCode: 'https://example.com/verify/cert_001',
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
        ),
        // ... add 2 more mock entries similarly ...
      ];
      await _storageService.saveCertificates(mockCerts);
      _certificates = await _storageService.getCertificates();
      notifyListeners();
    }
  }

  Future<bool> verifyCertificate({
    required String certificateId,
    String? blockchainHash,
  }) async {
    try {
      return await _blockchainService.verifyCertificate(
        certificateId: certificateId,
        blockchainHash: blockchainHash ?? '',
      );
    } catch (e) {
      setError('Verification failed: $e');
      return false;
    }
  }

  Future<void> loadStats() async {
    _stats = {
      'total': _certificates.length,
      'verified': _certificates.where((c) => c.status == CertificateStatus.verified).length,
      'pending': _certificates.where((c) => c.status == CertificateStatus.pending).length,
      'rejected': _certificates.where((c) => c.status == CertificateStatus.rejected).length,
    };
    notifyListeners();
  }

  Future<void> refresh() async {
    await loadCertificates();
    await loadStats();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

class Certificate {
  final String id;
  final String studentName;
  final String institutionName;
  final String courseTitle;
  final DateTime issueDate;
  final CertificateType type;
  final String ipfsHash;
  final String blockchainHash;
  final CertificateStatus status;
  final String qrCode;
  final DateTime createdAt;

  Certificate({
    required this.id,
    required this.studentName,
    required this.institutionName,
    required this.courseTitle,
    required this.issueDate,
    required this.type,
    required this.ipfsHash,
    required this.blockchainHash,
    required this.status,
    required this.qrCode,
    required this.createdAt,
  });

  factory Certificate.fromJson(Map<String, dynamic> json) {
    return Certificate(
      id: json['id'] as String? ?? '',
      studentName: json['studentName'] as String? ?? '',
      institutionName: json['institutionName'] as String? ?? '',
      courseTitle: json['courseTitle'] as String? ?? '',
      issueDate: DateTime.tryParse(json['issueDate'] as String? ?? '') ?? DateTime.now(),
      type: CertificateType.values.firstWhere(
        (e) => e.name == (json['type'] as String? ?? ''),
        orElse: () => CertificateType.academic,
      ),
      ipfsHash: json['ipfsHash'] as String? ?? '',
      blockchainHash: json['blockchainHash'] as String? ?? '',
      status: CertificateStatus.values.firstWhere(
        (e) => e.name == (json['status'] as String? ?? ''),
        orElse: () => CertificateStatus.pending,
      ),
      qrCode: json['qrCode'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentName': studentName,
      'institutionName': institutionName,
      'courseTitle': courseTitle,
      'issueDate': issueDate.toIso8601String(),
      'type': type.name,
      'ipfsHash': ipfsHash,
      'blockchainHash': blockchainHash,
      'status': status.name,
      'qrCode': qrCode,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

enum CertificateType { academic, professional, training, achievement, completion }
enum CertificateStatus { pending, verified, rejected, expired }

extension CertificateTypeExtension on CertificateType {
  String get displayName {
    switch (this) {
      case CertificateType.academic: return 'Academic';
      case CertificateType.professional: return 'Professional';
      case CertificateType.training: return 'Training';
      case CertificateType.achievement: return 'Achievement';
      case CertificateType.completion: return 'Completion';
    }
  }
}

// **Required** for cert.status.name[0].toUpperCase():
extension CertificateStatusExtension on CertificateStatus {
  String get displayName {
    switch (this) {
      case CertificateStatus.pending: return 'Pending';
      case CertificateStatus.verified: return 'Verified';
      case CertificateStatus.rejected: return 'Rejected';
      case CertificateStatus.expired: return 'Expired';
    }
  }
}

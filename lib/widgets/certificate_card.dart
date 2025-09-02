import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/certificate_model.dart';
import '../utils/colors.dart';

class CertificateCard extends StatelessWidget {
  final Certificate certificate;
  final VoidCallback? onTap;
  final String subtitle;

  const CertificateCard({
    super.key,
    required this.certificate,
    this.onTap,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: _statusColor(),
          child: Icon(_statusIcon(), color: Colors.white),
        ),
        title: Text(certificate.courseTitle, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: Text(DateFormat('MMM dd').format(certificate.issueDate)),
      ),
    );
  }

  Color _statusColor() {
    switch (certificate.status) {
      case CertificateStatus.verified: return AppColors.success;
      case CertificateStatus.pending:  return AppColors.warning;
      case CertificateStatus.rejected: return AppColors.error;
      case CertificateStatus.expired:  return Colors.grey;
    }
  }

  IconData _statusIcon() {
    switch (certificate.status) {
      case CertificateStatus.verified: return Icons.check_circle;
      case CertificateStatus.pending:  return Icons.pending;
      case CertificateStatus.rejected: return Icons.error;
      case CertificateStatus.expired:  return Icons.schedule;
    }
  }
}

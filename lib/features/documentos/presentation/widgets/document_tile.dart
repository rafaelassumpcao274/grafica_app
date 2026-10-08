import 'package:flutter/material.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/theme.dart';

import '../../domain/entities/client_document.dart';
import '../../domain/entities/document_enums.dart';

String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

IconData iconForDocument(ClientDocument doc) {
  switch ((doc.extension ?? '').toLowerCase()) {
    case 'pdf':
      return Icons.picture_as_pdf_outlined;
    case 'png':
    case 'jpg':
    case 'jpeg':
    case 'gif':
    case 'webp':
    case 'bmp':
      return Icons.image_outlined;
    case 'doc':
    case 'docx':
    case 'txt':
    case 'odt':
      return Icons.description_outlined;
    case 'xls':
    case 'xlsx':
    case 'csv':
      return Icons.table_chart_outlined;
    case 'zip':
    case 'rar':
    case '7z':
      return Icons.folder_zip_outlined;
    default:
      return Icons.insert_drive_file_outlined;
  }
}

Color colorForStatus(DocumentSyncStatus status) {
  switch (status) {
    case DocumentSyncStatus.synced:
      return AppColors.success;
    case DocumentSyncStatus.uploading:
      return AppColors.primaryBlue;
    case DocumentSyncStatus.syncError:
      return AppColors.error;
    default:
      return AppColors.warning;
  }
}

/// Linha de um documento: ícone, nome, "TIPO · tamanho · origem" e selo de
/// sincronização. [trailing] e [onRetry] são opcionais.
class DocumentTile extends StatelessWidget {
  final ClientDocument document;
  final Widget? trailing;
  final VoidCallback? onRetry;
  final VoidCallback? onTap;

  const DocumentTile({
    super.key,
    required this.document,
    this.trailing,
    this.onRetry,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final status = document.syncStatus;
    final color = colorForStatus(status);
    final ext = (document.extension ?? '').toUpperCase();
    final info = [
      if (ext.isNotEmpty) ext,
      formatBytes(document.fileSize),
      document.source.label,
    ].join(' · ');

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(iconForDocument(document),
                color: AppColors.primaryBlue, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    document.storedName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  if (document.wasRenamed)
                    Text(
                      'Original: ${document.originalName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: AppColors.textGray, fontSize: 11),
                    ),
                  const SizedBox(height: 2),
                  Text(info,
                      style:
                          TextStyle(color: AppColors.textGray, fontSize: 12)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (status == DocumentSyncStatus.uploading)
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: SizedBox(
                                  width: 10,
                                  height: 10,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2, color: color),
                                ),
                              ),
                            Text(status.label,
                                style: TextStyle(
                                    color: color,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      if (onRetry != null &&
                          (status == DocumentSyncStatus.syncError ||
                              status == DocumentSyncStatus.retryPending))
                        TextButton(
                          onPressed: onRetry,
                          style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact),
                          child: const Text('Tentar novamente'),
                        ),
                    ],
                  ),
                  if (status == DocumentSyncStatus.syncError &&
                      document.lastError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(document.lastError!,
                          style: TextStyle(color: AppColors.error, fontSize: 11)),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

enum MaterialRequestStatus {
  awaitingReview('Aguardando análise'),
  clarificationRequested('Esclarecimento solicitado'),
  approved('Aprovada'),
  rejected('Recusada');

  const MaterialRequestStatus(this.label);
  final String label;

  /// Ainda depende de uma decisão do responsável pela obra.
  bool get isPending =>
      this == awaitingReview || this == clarificationRequested;
}

/// Pedido de materiais feito por um prestador para uma obra.
class MaterialRequest {
  const MaterialRequest({
    required this.code,
    required this.requesterName,
    required this.projectId,
    required this.projectName,
    required this.totalCents,
    required this.status,
    required this.createdAt,
  });

  final String code;
  final String requesterName;
  final String projectId;
  final String projectName;
  final int totalCents;
  final MaterialRequestStatus status;
  final DateTime createdAt;

  String get requesterFirstName => requesterName.split(' ').first;
}

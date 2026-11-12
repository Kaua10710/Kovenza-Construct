import 'material_request.dart';

/// Fonte das solicitações de materiais (dados de demonstração em memória).
class MaterialRequestsRepository {
  const MaterialRequestsRepository();

  List<MaterialRequest> fetchAll() {
    final now = DateTime.now();
    DateTime daysAgo(int d) => now.subtract(Duration(days: d, hours: 2));

    return [
      MaterialRequest(
        code: 'SOL-0001',
        requesterName: 'João Batista Silva',
        projectId: 'obra-1',
        projectName: 'Residencial Jardim das Acácias',
        totalCents: 310150,
        status: MaterialRequestStatus.awaitingReview,
        createdAt: daysAgo(6),
      ),
      MaterialRequest(
        code: 'SOL-0005',
        requesterName: 'André Souza',
        projectId: 'obra-1',
        projectName: 'Residencial Jardim das Acácias',
        totalCents: 158360,
        status: MaterialRequestStatus.awaitingReview,
        createdAt: daysAgo(6),
      ),
      MaterialRequest(
        code: 'SOL-0006',
        requesterName: 'João Batista Silva',
        projectId: 'obra-1',
        projectName: 'Residencial Jardim das Acácias',
        totalCents: 178850,
        status: MaterialRequestStatus.clarificationRequested,
        createdAt: daysAgo(7),
      ),
      MaterialRequest(
        code: 'SOL-0003',
        requesterName: 'Marcos Lima',
        projectId: 'obra-2',
        projectName: 'Reforma Comercial Centro',
        totalCents: 92040,
        status: MaterialRequestStatus.approved,
        createdAt: daysAgo(9),
      ),
    ];
  }

  List<MaterialRequest> fetchPending() =>
      fetchAll().where((r) => r.status.isPending).toList();

  /// Quantidade de solicitações pendentes por id de obra.
  Map<String, int> pendingCountByProject() {
    final map = <String, int>{};
    for (final r in fetchPending()) {
      map.update(r.projectId, (v) => v + 1, ifAbsent: () => 1);
    }
    return map;
  }
}

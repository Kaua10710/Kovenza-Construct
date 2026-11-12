enum ProjectStatus {
  inProgress('Em andamento'),
  paused('Pausada'),
  completed('Concluída');

  const ProjectStatus(this.label);
  final String label;
}

/// Uma obra acompanhada pelo responsável.
class Project {
  const Project({
    required this.id,
    required this.name,
    required this.address,
    required this.status,
    required this.providersCount,
    required this.spentCents,
  });

  final String id;
  final String name;
  final String address;
  final ProjectStatus status;
  final int providersCount;

  /// Total já gasto em materiais nesta obra, em centavos.
  final int spentCents;
}

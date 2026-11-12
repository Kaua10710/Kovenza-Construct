import 'project.dart';

/// Fonte das obras. Hoje devolve dados de demonstração em memória;
/// troque a implementação quando o backend estiver definido.
class ProjectsRepository {
  const ProjectsRepository();

  List<Project> fetchAll() => _demoProjects;
}

const _demoProjects = [
  Project(
    id: 'obra-1',
    name: 'Residencial Jardim das Acácias',
    address: 'Rua JA-12, Qd. 8, Lt. 14, Jardim das Acácias',
    status: ProjectStatus.inProgress,
    providersCount: 3,
    spentCents: 640200,
  ),
  Project(
    id: 'obra-2',
    name: 'Reforma Comercial Centro',
    address: 'Av. Anhanguera, 1450, Setor Central',
    status: ProjectStatus.inProgress,
    providersCount: 2,
    spentCents: 418750,
  ),
  Project(
    id: 'obra-3',
    name: 'Casa Vila Nova',
    address: 'Rua 210, nº 88, Vila Nova',
    status: ProjectStatus.inProgress,
    providersCount: 1,
    spentCents: 127390,
  ),
];

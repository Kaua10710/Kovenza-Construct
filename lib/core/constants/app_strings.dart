/// Textos fixos usados em várias partes do app.
abstract final class AppStrings {
  static const appName = 'Kovenza Construction';

  // Navegação principal
  static const tabHome = 'Início';
  static const tabProjects = 'Obras';
  static const tabCatalog = 'Catálogo';
  static const tabOrders = 'Pedidos';
  static const tabAccount = 'Conta';

  // Genéricos
  static const back = 'Voltar';
  static const seeAll = 'Ver todas';
  static const all = 'Todas';
  static const allMasc = 'Todos';
  static const comingSoon = 'Em breve';
  static const comingSoonMessage =
      'Esta funcionalidade estará disponível em breve.';
  static const cancel = 'Cancelar';
  static const cart = 'Carrinho';
  static const notifications = 'Notificações';

  // Início
  static const searchHint = 'Buscar materiais e comparar preços';
  static const statActiveProjects = 'Obras ativas';
  static const statToApprove = 'Para aprovar';
  static const statOpenOrders = 'Pedidos abertos';
  static const statPaidThisMonth = 'Pago no mês';
  static const sectionAwaitingApproval = 'Aguardando sua aprovação';
  static const sectionMyProjects = 'Minhas obras';
  static const sectionRecentOrders = 'Pedidos recentes';
  static const sectionNotifications = 'Notificações';
  static const noPendingRequests = 'Nenhuma solicitação aguardando aprovação.';
  static const noNotifications = 'Você não tem notificações.';

  // Obras
  static String pendingCount(int n) => '$n pendente(s)';
  static String providersCount(int n) => '$n prestador(es)';

  // Solicitações
  static const materialRequests = 'Solicitações de materiais';

  // Pedidos
  static const ordersInProgress = 'Em andamento';
  static const ordersCompleted = 'Concluídos';
  static const ordersRejected = 'Recusados';
  static const noOrders = 'Nenhum pedido por aqui.';

  // Carrinho
  static const clearCart = 'Esvaziar carrinho';
  static const clearCartQuestion = 'Remover todos os itens do carrinho?';
  static const clear = 'Esvaziar';
  static const emptyCart = 'Seu carrinho está vazio';
  static const emptyCartHint = 'Busque materiais no catálogo e compare preços.';
  static const products = 'Produtos';
  static const continueLabel = 'Continuar';
  static const itemRemoved = 'Item removido do carrinho';
  static const undo = 'Desfazer';
  static const decreaseQuantity = 'Diminuir quantidade';
  static const increaseQuantity = 'Aumentar quantidade';

  // Conta
  static const accountCategories = 'Categorias da conta';
  static const sameAccountNote =
      'Mesma conta e mesmo login — não é um novo cadastro.';
  static String enabledOn(String date) => 'Habilitada em $date';
  static const disabled = 'Desabilitada';
  static const roleUser = 'Usuário';
  static const roleSiteManager = 'Responsável pela Obra';
  static const linkedProviders = 'Prestadores vinculados';
  static const paymentMethods = 'Formas de pagamento';
  static const partnerCompanies = 'Empresas parceiras';
  static const preferences = 'Preferências';
  static const switchDemoScenario = 'Trocar cenário de demonstração';
  static const restoreDemoData = 'Restaurar dados demo';
  static const demoDataRestored = 'Dados de demonstração restaurados.';
  static const signOut = 'Sair';
}

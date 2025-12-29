-----------------------------------------------------------------------------------------------------------------------------------------
-- CONFIGURAÇÕES
-----------------------------------------------------------------------------------------------------------------------------------------
Config = {}

-- Permissão necessária para usar o painel
Config.AdminPermission = "Admin"

-- Comando para abrir o painel
Config.Command = "organizacoes"
Config.CommandAliases = { "orgs", "grupos" } -- Aliases alternativos (opcional)

-- Tecla de atalho (keybind)
Config.Keybind = {
	Enabled = false, -- Ativar/desativar tecla de atalho
	Key = "F7", -- Tecla padrão (veja: https://docs.fivem.net/docs/game-references/input-mapper-parameter-ids/keyboard/)
	Description = "Abrir Painel de Organizações" -- Descrição no menu de configurações
}

-- Configurações de UI
Config.UI = {
	-- Tamanho do painel
	Width = "90%", -- Largura do painel (pode ser "90%", "80rem", etc)
	MaxWidth = "80rem", -- Largura máxima
	Height = "85vh", -- Altura do painel
	MaxHeight = "52rem", -- Altura máxima
	
	-- Animações
	AnimationDuration = 300, -- Duração da animação em ms
	EnableAnimations = true, -- Ativar/desativar animações
	
	-- Atualização automática
	AutoRefresh = {
		Enabled = true, -- Ativar atualização automática
		Interval = 30000 -- Intervalo em milissegundos (30 segundos)
	}
}

-- Configurações de validação
Config.Validation = {
	-- Validar passaporte antes de adicionar
	ValidatePassport = true,
	
	-- Validar nível antes de adicionar
	ValidateLevel = true,
	
	-- Permitir adicionar membros mesmo se o grupo estiver cheio
	AllowOverMax = false,
	
	-- Verificar se o jogador está online antes de adicionar
	CheckPlayerOnline = false
}

-- Configurações de logs
Config.Logs = {
	Enabled = true, -- Ativar logs no Discord
	Webhook = "", -- Webhook do Discord (deixe vazio para usar o padrão do servidor)
	
	-- Eventos para logar
	LogAddMember = true, -- Logar quando adicionar membro
	LogRemoveMember = true, -- Logar quando remover membro
	LogOpenPanel = false -- Logar quando abrir o painel
}

-- Configurações de proteção
Config.Protection = {
	-- Proteção especial para grupo Admin
	AdminGroupProtection = true,
	AdminMinLevel = 2, -- Nível mínimo necessário para gerenciar Admin
	
	-- Bloquear edição de grupos específicos
	BlockedGroups = {}, -- Exemplo: { "Admin", "Booster" }
	
	-- Permitir apenas visualização (sem edição)
	ReadOnlyGroups = {} -- Exemplo: { "Ouro", "Prata" }
}

-- Configurações de exibição
Config.Display = {
	-- Ordenação dos grupos
	SortGroups = "name", -- Opções: "name", "members", "type" (ordena por nome, quantidade de membros ou tipo)
	SortOrder = "asc", -- Opções: "asc", "desc" (crescente ou decrescente)
	
	-- Exibir informações adicionais
	ShowGroupType = true, -- Mostrar tipo do grupo
	ShowMaxMembers = true, -- Mostrar máximo de membros
	ShowHierarchyCount = true, -- Mostrar quantidade de hierarquias
	ShowOnlineCount = true, -- Mostrar quantidade de membros online
	
	-- Formatação
	MemberIdPrefix = "ID:", -- Prefixo para ID do membro
	MemberSeparator = "•" -- Separador entre informações do membro
}

-- Configurações de notificações
Config.Notifications = {
	-- Tipo de notificação
	Type = "Notify", -- Opções: "Notify", "chat", "native"
	
	-- Duração padrão (em milissegundos)
	Duration = 5000,
	
	-- Cores
	SuccessColor = "verde",
	ErrorColor = "vermelho",
	WarningColor = "amarelo",
	InfoColor = "azul"
}

-- Mensagens
Config.Messages = {
	OpenPanel = "Painel de Organizações",
	NoPermission = "Você não tem permissão para usar este comando.",
	GroupNotFound = "Grupo não encontrado.",
	MemberAdded = "Membro adicionado com sucesso.",
	MemberRemoved = "Membro removido com sucesso.",
	InvalidPassport = "Passaporte inválido.",
	InvalidLevel = "Nível inválido.",
	GroupFull = "O grupo atingiu o limite máximo de membros.",
	PlayerNotFound = "Jogador não encontrado.",
	PlayerOffline = "O jogador está offline.",
	AlreadyMember = "O jogador já é membro deste grupo.",
	NotMember = "O jogador não é membro deste grupo.",
	GroupBlocked = "Este grupo está bloqueado para edição.",
	GroupReadOnly = "Este grupo está em modo somente leitura.",
	AdminProtection = "Você não tem permissão para gerenciar este grupo.",
	RefreshSuccess = "Dados atualizados com sucesso."
}


# 🏢 Node Organizações - Sistema de Gerenciamento de Grupos

<div align="center">

![Node Network](https://img.shields.io/badge/Node%20Network-Professional-blue?style=for-the-badge)
![Version](https://img.shields.io/badge/version-1.0.0-green?style=for-the-badge)
![vRP](https://img.shields.io/badge/vRP-Compatible-orange?style=for-the-badge)

**Sistema completo e profissional para gerenciamento de grupos e organizações em servidores FiveM**

[Características](#-características) • [Instalação](#-instalação) • [Configuração](#-configuração) • [Uso](#-como-usar)

</div>

---

## 📋 **SOBRE A NODE NETWORK**

A **Node Network** é uma empresa especializada no desenvolvimento de scripts profissionais para servidores FiveM. Nossos produtos são desenvolvidos com foco em qualidade, performance e facilidade de uso, sempre seguindo os mais altos padrões de desenvolvimento.

### **Por que escolher scripts Node Network?**
- ✅ Código otimizado e profissional
- ✅ Interface moderna e intuitiva
- ✅ Suporte contínuo e atualizações
- ✅ Documentação completa
- ✅ Compatibilidade garantida com vRP

---

## 🎯 **VISÃO GERAL**

O **Node Organizações** é um sistema completo que permite aos administradores gerenciarem todos os grupos da base vRP de forma intuitiva e eficiente. Com uma interface moderna, o sistema oferece controle total sobre grupos, membros e hierarquias.

### **Principais Benefícios:**
- 🎨 Interface moderna e responsiva
- ⚡ Performance otimizada
- 🔒 Sistema de proteções avançado
- 📊 Visualização em tempo real de membros online
- 🔄 Atualização automática de dados
- 📝 Sistema de logs completo
- ⚙️ Configurações extensivas

---

## ⚡ **CARACTERÍSTICAS**

### **Gerenciamento de Grupos**
- ✅ Detecção automática de todos os grupos do `Global.lua`
- ✅ Filtragem automática de grupos bloqueados (`Block = true`)
- ✅ Visualização de informações detalhadas:
  - Nome e ID do grupo
  - Quantidade total de membros
  - Membros online em tempo real
  - Limite máximo de membros (se configurado)
  - Quantidade de hierarquias
  - Tipo do grupo (Work, Service, etc.)
- ✅ Ordenação personalizável (por nome, membros ou tipo)
- ✅ Sistema de seleção visual

### **Gerenciamento de Membros**
- ✅ Visualização completa de todos os membros do grupo
- ✅ Informações detalhadas por membro:
  - Nome completo
  - Passaporte/ID
  - Hierarquia e nível
  - Status online/offline
- ✅ Adicionar novos membros com seleção de hierarquia
- ✅ Remover membros com confirmação
- ✅ Ordenação automática por nível de hierarquia

### **Interface Moderna (NUI)**
- ✅ Design baseado no padrão Node Network
- ✅ Animações suaves e transições
- ✅ Responsivo e adaptável
- ✅ Tema customizável
- ✅ Modais e confirmações intuitivas

### **Sistema de Proteções**
- ✅ Proteção especial para grupo Admin (nível mínimo configurável)
- ✅ Grupos bloqueados (sem edição)
- ✅ Grupos somente leitura (apenas visualização)
- ✅ Validação de passaportes
- ✅ Validação de níveis de hierarquia
- ✅ Verificação de limite de membros
- ✅ Verificação de jogadores online (opcional)

### **Configurações Avançadas**
- ✅ Comando customizável com aliases
- ✅ Tecla de atalho configurável (keybind)
- ✅ Atualização automática configurável
- ✅ Sistema de logs completo (Discord)
- ✅ Notificações customizáveis
- ✅ Exibição de informações configurável
- ✅ Ordenação e filtros personalizáveis

---

## 🚀 **INSTALAÇÃO**

### **Pré-requisitos:**
- ✅ Framework vRP instalado e configurado

### **Passos de Instalação:**

#### **1. Copiar o Script**
```
Copie a pasta [produtos]/node-organizacoes para seu servidor
```

#### **2. Adicionar ao server.cfg**
Adicione o recurso no seu `server.cfg`:

```cfg
ensure node-organizacoes
```

**Importante:** O script deve ser iniciado após o `vrp`:

```cfg
ensure vrp
ensure node-organizacoes
```

#### **4. Configuração Inicial**
Edite o arquivo `shared-side/config.lua` para personalizar:

```lua
-- Permissão necessária para usar o painel
Config.AdminPermission = "Admin"

-- Comando para abrir o painel
Config.Command = "organizacoes"

-- Tecla de atalho (opcional)
Config.Keybind = {
    Enabled = false, -- Ativar/desativar
    Key = "F7", -- Tecla padrão
    Description = "Abrir Painel de Organizações"
}
```

---

## ⚙️ **CONFIGURAÇÃO**

### **Configurações Básicas**

#### **Permissões**
```lua
Config.AdminPermission = "Admin" -- Permissão necessária para acessar
```

#### **Comando e Aliases**
```lua
Config.Command = "organizacoes" -- Comando principal
Config.CommandAliases = { "orgs", "grupos" } -- Aliases alternativos
```

#### **Tecla de Atalho**
```lua
Config.Keybind = {
    Enabled = true, -- Ativar/desativar
    Key = "F7", -- Tecla (veja: https://docs.fivem.net/docs/game-references/input-mapper-parameter-ids/keyboard/)
    Description = "Abrir Painel de Organizações"
}
```

### **Configurações de UI**

#### **Tamanho do Painel**
```lua
Config.UI = {
    Width = "90%",
    MaxWidth = "80rem",
    Height = "85vh",
    MaxHeight = "52rem"
}
```

#### **Atualização Automática**
```lua
Config.UI.AutoRefresh = {
    Enabled = true, -- Ativar atualização automática
    Interval = 30000 -- Intervalo em milissegundos (30 segundos)
}
```

### **Configurações de Validação**

```lua
Config.Validation = {
    ValidatePassport = true, -- Validar passaporte antes de adicionar
    ValidateLevel = true, -- Validar nível antes de adicionar
    AllowOverMax = false, -- Permitir adicionar mesmo se grupo estiver cheio
    CheckPlayerOnline = false -- Verificar se jogador está online
}
```

### **Configurações de Proteção**

```lua
Config.Protection = {
    AdminGroupProtection = true, -- Proteção especial para Admin
    AdminMinLevel = 2, -- Nível mínimo para gerenciar Admin
    BlockedGroups = {}, -- Grupos bloqueados (ex: { "Admin", "Booster" })
    ReadOnlyGroups = {} -- Grupos somente leitura (ex: { "Ouro", "Prata" })
}
```

### **Configurações de Logs**

```lua
Config.Logs = {
    Enabled = true, -- Ativar logs
    Webhook = "", -- Webhook do Discord (deixe vazio para usar padrão)
    LogAddMember = true, -- Logar adição de membros
    LogRemoveMember = true, -- Logar remoção de membros
    LogOpenPanel = false -- Logar abertura do painel
}
```

### **Configurações de Exibição**

```lua
Config.Display = {
    SortGroups = "name", -- Ordenação: "name", "members", "type"
    SortOrder = "asc", -- Ordem: "asc", "desc"
    ShowGroupType = true, -- Mostrar tipo do grupo
    ShowMaxMembers = true, -- Mostrar máximo de membros
    ShowHierarchyCount = true, -- Mostrar quantidade de hierarquias
    ShowOnlineCount = true -- Mostrar membros online
}
```

### **Configurações de Notificações**

```lua
Config.Notifications = {
    Type = "Notify", -- Tipo: "Notify", "chat", "native"
    Duration = 5000, -- Duração em milissegundos
    SuccessColor = "verde",
    ErrorColor = "vermelho",
    WarningColor = "amarelo",
    InfoColor = "azul"
}
```

---

## 📖 **COMANDOS**

### **Administradores**

| Comando | Descrição |
|---------|-----------|
| `/organizacoes` | Abre/fecha o painel de gerenciamento |
| `/orgs` | Alias alternativo (se configurado) |
| `/grupos` | Alias alternativo (se configurado) |

### **Tecla de Atalho**

Se habilitado nas configurações, você pode usar a tecla configurada (padrão: `F7`) para abrir/fechar o painel.

---

## 🎮 **COMO USAR**

### **Abrir o Painel**

1. Use o comando `/organizacoes` ou pressione a tecla de atalho configurada
2. O painel será aberto com a lista de grupos disponíveis

### **Visualizar Grupos**

1. Na aba **Grupos**, você verá todos os grupos disponíveis
2. Cada card mostra:
   - Nome do grupo
   - Quantidade de membros (total e online)
   - Limite máximo (se configurado)
   - Quantidade de hierarquias
   - Tipo do grupo
3. Clique em um grupo para selecioná-lo

### **Visualizar Membros**

1. Selecione um grupo na aba **Grupos**
2. Vá para a aba **Membros**
3. Você verá todos os membros do grupo selecionado com:
   - Nome completo
   - Passaporte/ID
   - Hierarquia e nível
   - Status online/offline

### **Adicionar Membro**

1. Selecione um grupo na aba **Grupos**
2. Vá para a aba **Membros**
3. Clique no botão **"Adicionar Membro"**
4. Preencha o formulário:
   - **Passaporte**: Digite o passaporte do jogador
   - **Nível**: Selecione o nível de hierarquia (1 = maior hierarquia)
5. Clique em **"Confirmar"**

**Validações:**
- Passaporte deve ser válido
- Nível deve estar dentro do range da hierarquia
- Jogador não pode já ser membro do grupo
- Grupo não pode estar cheio (se limite configurado)

### **Remover Membro**

1. Na aba **Membros**, encontre o membro desejado
2. Clique no botão **"Remover"** ao lado do membro
3. Confirme a remoção no modal de confirmação

**Proteções:**
- Grupo Admin requer nível mínimo de admin
- Grupos bloqueados não podem ser editados
- Grupos somente leitura não permitem edição

---

## 📁 **ESTRUTURA DE ARQUIVOS**

```
node-organizacoes/
├── client-side/
│   └── core.lua              # Lógica do cliente (NUI, eventos)
├── server-side/
│   └── core.lua              # Lógica do servidor (validações, permissões)
├── shared-side/
│   └── config.lua            # Configurações compartilhadas
├── nui/                      # Interface do usuário
│   ├── script.js            # JavaScript
│   ├── style.css            # Estilos CSS
│   └── index.html           # HTML principal
├── fxmanifest.lua           # Manifest do recurso
└── README.md                # Este arquivo
```

---

## 🔒 **PROTEÇÕES E SEGURANÇA**

### **Sistema de Permissões**
- Apenas administradores com a permissão configurada podem acessar o painel
- Todas as ações são validadas no servidor
- Verificação de permissões em cada operação

### **Proteção Especial para Admin**
- Grupo Admin requer nível mínimo de admin configurável
- Previne edição acidental de administradores
- Proteção contra escalação de privilégios

### **Validações**
- Passaportes são validados antes de adicionar
- Níveis são validados contra hierarquias do grupo
- Limites de membros são respeitados
- Verificação de duplicatas

### **Grupos Protegidos**
- Grupos bloqueados não podem ser editados
- Grupos somente leitura permitem apenas visualização
- Configuração flexível por grupo

---

## 📊 **SISTEMA DE LOGS**

O sistema possui um sistema completo de logs para auditoria:

### **Eventos Logados:**
- ✅ Adição de membros
- ✅ Remoção de membros
- ✅ Abertura do painel (opcional)

### **Informações nos Logs:**
- ID do administrador que executou a ação
- Passaporte do membro afetado
- Grupo envolvido
- Nível/hierarquia (ao adicionar)
- Timestamp automático

### **Configuração de Webhook:**
```lua
Config.Logs = {
    Enabled = true,
    Webhook = "SEU_WEBHOOK_DISCORD_AQUI"
}
```

---

## 🐛 **TROUBLESHOOTING**

### **NUI não abre:**
- ✅ Verifique se tem permissão de Admin configurada
- ✅ Verifique o console F8 para erros
- ✅ Certifique-se de que o recurso está iniciado após o `vrp`
- ✅ Verifique se os arquivos da pasta `nui/` estão presentes

### **Grupos não aparecem:**
- ✅ Verifique se os grupos no `Global.lua` não têm `Block = true`
- ✅ Verifique se o `Global.lua` está sendo carregado corretamente
- ✅ Verifique se o recurso `vrp` está iniciado antes

### **Erro ao adicionar/remover membro:**
- ✅ Verifique se o passaporte é válido
- ✅ Verifique se o nível está dentro do range da hierarquia
- ✅ Verifique se o grupo não está bloqueado ou somente leitura
- ✅ Verifique os logs do servidor para mais detalhes
- ✅ Verifique se o grupo não atingiu o limite máximo

### **Tecla de atalho não funciona:**
- ✅ Verifique se `Config.Keybind.Enabled = true`
- ✅ Verifique se a tecla está correta (veja documentação do FiveM)
- ✅ Reinicie o recurso após alterar configurações

---

## 📝 **NOTAS IMPORTANTES**

### **Detecção Automática de Grupos**
- O script detecta automaticamente todos os grupos do `Global.lua`
- Grupos com `Block = true` são automaticamente ignorados
- Não é necessário configurar grupos manualmente

### **Hierarquias**
- As hierarquias são exibidas corretamente baseadas na configuração do grupo
- O nível 1 sempre representa a maior hierarquia
- A hierarquia é exibida com o nome configurado no `Global.lua`

### **Atualização Automática**
- Se habilitado, os dados são atualizados automaticamente
- O intervalo padrão é de 30 segundos
- Pode ser desabilitado ou ajustado nas configurações

### **Performance**
- O código é minificado e otimizado para produção
- A interface é carregada apenas quando necessário
- Atualizações são feitas de forma eficiente

---

## 🔄 **ATUALIZAÇÕES**

### **Versão 1.0.0**
- ✅ Lançamento inicial
- ✅ Sistema completo de gerenciamento de grupos
- ✅ Sistema de proteções avançado
- ✅ Configurações extensivas
- ✅ Sistema de logs completo

---

## 📞 **SUPORTE**

Para suporte, dúvidas ou sugestões sobre este script ou outros produtos da **Node Network**, entre em contato através dos canais oficiais:

**Discord:** [https://discord.gg/EhPWJh9H4D](https://discord.gg/EhPWJh9H4D)

---

## 📄 **LICENÇA**

Este script é propriedade da **Node Network** e é fornecido para uso em servidores FiveM. 

**Uso não autorizado, redistribuição ou modificação sem permissão é estritamente proibido.**

---

<div align="center">

**Desenvolvido com ❤️ pela Node Network**

![Node Network](https://img.shields.io/badge/Node%20Network-Professional-blue?style=for-the-badge)

</div>

fx_version "bodacious"
game "gta5"
lua54 "yes"

author "Node Scripts"
description "Sistema de Gerenciamento de Organizações - Node Organizações"
version "1.0.0"

-- SHARED
shared_scripts {
	"@vrp/config/Item.lua",
	"@vrp/config/Global.lua",
	"shared-side/*"
}

-- CLIENT
client_scripts {
	"@vrp/config/Global.lua",
	"@vrp/lib/Utils.lua",
	"client-side/*"
}

-- SERVER
server_scripts {
	"@vrp/lib/Utils.lua",
	"server-side/*"
}

files {
	"nui/**/*"
}

ui_page "nui/index.html"

dependencies {
	"vrp"
}


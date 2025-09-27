fx_version "adamant"
game "gta5"

client_scripts {
	"@vrp/lib/utils.lua",
	"client-side/events/*.lua",
	"client-side/functions/*.lua",
	"client-side/threads/*.lua",
	"configs/*.lua",

}

shared_scripts {
	"configs/*.lua",
}
server_scripts {
	"@vrp/lib/utils.lua",
	"server-side/events/*.lua",
	"server-side/functions/*.lua",
	"server-side/threads/*.lua",
	"configs/*.lua",
} 
fx_version 'cerulean'
game 'gta5'

author 'GreG_GGPL'
description 'Item Menu z integracją ox_inventory i drag-and-drop'
version '1.0.0'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/client.lua'
}

server_scripts {
    'server/server.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}
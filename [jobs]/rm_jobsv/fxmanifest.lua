fx_version 'cerulean'
game "gta5"

lua54 'yes'
version '1.1.4'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/*.lua',
    'shared/jobs/*.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'bridge/frameworks/server/*.lua',
    'bridge/vehiclekeys/server/*.lua',
    'server/editable/*.lua',
    'server/*.lua',
    'server/jobs/*.lua',
}

client_scripts {
    'bridge/frameworks/client/*.lua',
    'bridge/fuel/*.lua',
    'bridge/vehiclekeys/*.lua',
    'bridge/targets/*.lua',
    'client/*.lua',
    'client/jobs/*.lua',
}

ui_page 'web/dist/index.html'

files {
    'web/dist/index.html',
    'web/dist/images/*.*',
    'web/dist/*.png',
    'web/dist/assets/*.*',
    'web/dist/sounds/*.*',
    'web/dist/fonts/*.*',
    'web/dist/*.js',
}

dependency 'rm_jobsv_assets'

escrow_ignore {
    'assets',
    'bridge/frameworks/client/*.lua',
    'bridge/frameworks/server/*.lua',
    'bridge/fuel/*.lua',
    'bridge/vehiclekeys/*.lua',
    'bridge/vehiclekeys/server/*.lua',
    'bridge/targets/*.lua',
    'shared/*.lua',
    'shared/jobs/*.lua',
    'server/discord_log.lua',
    'server/editable/*.lua',
    'job_overrides.json',
}

dependency '/assetpacks'
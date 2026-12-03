fx_version 'adamant'
game "gta5"

author "ANTUNES"
version "1.0.0"
description "First-Person FOV Adjustments for Karma Visuals Overhaul"

lua54 "yes"
use_experimental_fxv2_oal "yes"

files {
	"server.lua"
}

server_script "server.lua"
dependency '/assetpacks'
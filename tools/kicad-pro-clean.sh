#!/bin/sh
# Git clean filter for KiCad project files. Wired up in .gitattributes.
#
# KiCad rewrites the "used_designators" value in the .kicad_pro every time parts are
# added or removed on any sheet. This blanks that one value in what git stores, so the
# project file stops showing as modified and stops conflicting between people.
# Everything else in the file passes through unchanged.
#
# Enable once per clone:
#   git config filter.kicadpro.clean "sh tools/kicad-pro-clean.sh"
exec sed -E 's/("used_designators": )"[^"]*"/\1""/'

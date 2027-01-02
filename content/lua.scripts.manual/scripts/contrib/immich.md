---
title: immich
id: immich
weight: 195
draft: false
author: "people"
---

## Name

immich.lua - Upload selection to an Immich server

## Description

This plugin allows you to upload selected photos to an Immich server (https://immich.app/).
Each image is tracked with darktable tags so re-exporting is safe and cheap:
* an "immich|asset|\<id\>" tag remembers the uploaded asset id for that image
* an "immich|change|\<timestamp\>" tag remembers the darktable change timestamp at export time
If an image's change timestamp still matches the cached tag and "Skip unchanged" is
enabled, the export is skipped locally without contacting the Immich server at all.
Otherwise the plugin looks up the cached asset on the server; if it no longer exists
there, or has been trashed, it is treated as gone and the image is uploaded fresh.
When the cached asset is still present, the "Re-export Behavior" option controls what
happens to it: delete/trash it, stack the new upload with it, both, or leave it alone
and upload the image as a new, separate asset.

Album assignment is controlled by the "Album mode" option:
* No album: exported assets are not added to any album
* Custom / Copy existing + Custom: assets are added to the album named in the "Album Title" field
* Copy albums from existing asset: assets are added to whatever albums the previous
  version of the asset already belonged to on the server
* Use Album Title: same as Custom, using the "Album Title" field as the album name
The "Album Title" field is prefilled with the folder name of the exported image when
a title-based mode is selected, but can be edited freely.

In the lua options you must specify:
* the hostname of the server immich
* an api key generated in the Account settings - API Keys menu of the immich server
The lua options also let you set the defaults for "Album mode", "Skip unchanged", and
"Re-export Behavior" shown above, so the export panel opens with your preferred choices.
An "Immich debug logging" option is also available there to log every request/response
to the darktable debug log, which is useful when troubleshooting a failed upload.

### API KEY PERMISSIONS
When creating the API key on the Immich server, grant it these permissions:
* asset.read       - look up a previously uploaded asset's status
* asset.upload     - upload exported images
* asset.update     - required by the server when stacking a new upload with an existing asset
* asset.delete     - delete/trash the previous asset when "Re-export Behavior" removes it
* album.read       - find existing albums by name, and look up an asset's albums
* album.create     - create the album when it doesn't already exist
* albumAsset.create - add uploaded assets to an album
* stack.create     - stack a new upload with an existing asset

### INSTALL
* download and install luasec, cjson, and luasocket for darktable's Lua version \(currently 5.4\) on your system. Luarocks can be used to install the dependencies.
* if darktable can't find them (common on macOS/Windows, where it bundles its own
  Lua), set the "immich: Lua module install prefix" preference in the lua options
  to the folder containing share/lua/\<ver\> and lib/lua/\<ver\>, then restart

## Additional Software Required

* immich - https://immich.app

## Limitations


## Author

* Giorgio Massussi
* Colin Holzman




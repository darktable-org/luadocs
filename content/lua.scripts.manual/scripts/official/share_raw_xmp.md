---
title: share_raw_xmp
id: share_raw_xmp
weight: 97
draft: false
author: "people"
---

## Name

share_raw_xmp.lua - regenerate mipmap cache for selected images

## Description

share_raw_xmp creates a zip archive of raws and their accompanying xmp
files then appends a .txt file extension so that the archive may be 
uploaded to an issue or pull request.  The resulting zip archive is placed
in the Downloads directory

## Usage

* configure what to export, raw, xmp, or raw + xmp
* configure force xmp write for configurations where xmp files are not enabled
* select images to include in the archive
* press the share raw xmp button to create the archive
* go to the Downloads folder to get the archive

## Additional Software Required

* zip - file compression and archive for Linux and MacOS
* tar.exe - file compression and archive for Windows

## Limitations

## Author

Bill Ferguson - wpferguson@gmail.com

## Change Log

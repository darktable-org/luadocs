---
title: scheduler
id: scheduler
weight: 105
draft: false
author: "people"
---

## Name

scheduler.lua - provide scheduler services for multitasking

## Description

scheduler implements a simple first in first out \(FIFO\) scheduler 
necessary for lua script multitasking.

Scripts voluntarily yield to the scheduler and they are placed at 
the end of the run queue.  The first item in the run queue is told
to resume.

## Usage

* start this script from script manager
* scheduler uses [darktable.util.message](../../../lua.api.manual/darktable/darktable.util.md) to communicate with
scripts.  The script sends a message to the scheduler then goes to sleep waiting to receive the message back from the
scheduler.  The message sent to the scheduler tells the sending script where to resume exectution.

## Additional Software Required


## Limitations


## Author

Bill Ferguson - wpferguson@gmail.com

## Change Log

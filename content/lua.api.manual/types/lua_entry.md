---
title: lua_entry
id: lua_entry
weight: 540
draft: false
author: "people"
---

`dt_type`

A widget in which the user can input text.  Auto completion is supported.

Attributes:

* [has_tostring](../attributes#has_tostring)
* [parent](../attributes#parent) : [types.lua_widget](../types/lua_widget)

# lua_entry.\_\_call
see [types.lua_widget.As a function](../types/lua_widget#lua_widgetas-a-function)

# lua_entry.extra registration parameters
This widget has no extra registration parameters

# lua_entry.text

`string`

The content of the entry

Attributes:

* [write](../attributes#write)

# lua_entry.placeholder

`string`

The text to display when the entry is empty

Attributes:

* [write](../attributes#write)

# lua_entry.is_password

`boolean`

True if the text content should be hidden

Attributes:

* [write](../attributes#write)

# lua_entry.editable

`boolean`

False if the entry should be read-only

Attributes:

* [write](../attributes#write)

# lua_entry.completion

`table of strings`

Possible completion values for the entry field

Attributes:

* [write](../attributes#write)

# lua_entry.changed_callback
```
function(
  widget : types.lua_widget
)
```
A function to call when the text field changes \(character entered\)

* **widget** - _[types.lua_widget](../types/lua_widget)_ - The widget that triggered the callback

Attributes:

* [write](../attributes#write)

# lua_entry.activate_callback
```
function(
  widget : types.lua_widget
)
```
A function to call when a string is chosen from the completion values

* **widget** - _[types.lua_widget](../types/lua_widget)_ - The widget that triggered the callback

Attributes:

* [write](../attributes#write)

A complete example of entry completion is in the [entry_widget_completion_example.lua](../../../lua.scripts.manual/scripts/examples/entry_widget_completion_example.md) script
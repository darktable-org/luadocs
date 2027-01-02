---
title: darktable.metadata
id: darktable.metadata
weight: 105
draft: false
author: "people"
---

Allows creating a metadata field and checking if metadata fields exist.

# darktable.metadata.exists

Check if a metadata field exists.

```
function(
  name : string
) : boolean
```

* **name** - _string_ - the metadata name to check
* **return** - _boolean_ - true if the metadata exists


# darktable.metadata.register

Create a script specific metadata field for attaching metadata to images.

```
function(
  script_name : string
  field_name : string
)
```

Creates a duplicate of an image and returns it.

* **script_name** - _string_ - the name of the script used to create the metadata field
* **field_name** - _string_ - the name of the metadata field



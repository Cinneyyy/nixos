# statusBar
- get -> bool
- set (bool)
- toggle
- getHeight -> int
- setHeight (int)
- getAtBottom -> bool
- setAtBottom (bool)

# caffeine
- get -> bool
- set (bool)
- toggle

# doNotDisturb
- get -> bool
- set (bool)
- toggle

# volumeMixer
- get -> bool
- set (bool)
- toggle
- getWidth -> int
- setWidth (int)
- getMargin -> int
- setMargin (int)
- getAnchorIndex -> int
- setAnchorIndex (int)

# powerMenu
- get -> bool
- set (bool)
- toggle
- getMargin -> int
- setMargin (int)
- getAnchorIndex -> int
- setAnchorIndex (int)

# networkMenu 
- get -> bool
- set (bool)
- toggle
- getMargin -> int
- setMargin (int)
- getAnchorIndex -> int
- setAnchorIndex (int)

(note: the status bar widget does not automatically sync up when setting dnd here, for that see doNotDisturb)
# notifications
- dismissAll
- dndGet -> bool
- dndSet (bool)
- dndToggle

# time
- setTimeStr (string)
- setDateStr (string)
- resetTimeStr
- resetDateStr

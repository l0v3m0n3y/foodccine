# foodccine
api for foodccine.com android app for geting food recipe
# Example
```nim
import asyncdispatch, foodccine, json, strutils

let data = waitFor get_languages()
echo data
```

# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```

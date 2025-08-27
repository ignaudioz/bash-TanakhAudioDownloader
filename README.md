# Tanakh Chapter Audio Downloader (Mechon Mamre)

This Bash script downloads audio chapters of the Tanakh (Hebrew Bible) from [mechon-mamre.org](https://mechon-mamre.org/).

---

## Features

- Supports both **English** and **Hebrew** book names as input.
- Allows downloading a **specific chapter** or **the entire book**.

---

## Requirements

- **bash** 
- **wget** 
- **grep** 
- Network connection to `https://mechon-mamre.org/mp3/`

---

## Installation
   ```bash
   # Clone the repo or just install the program manually from the web 
   git clone ${url}
   # Make it executable
   chmod +x tanakh-downloader.sh
   # Copy to bin to execute it where-ever (optional) 
   cp tanakh-downloader.sh ~/.local/bin/sh/
```

### Usage
```bash
    ./tanakh-downloader.sh Exodus 5
  # or for instance
    ./tanakh-downloader שמות ה
  # or use without arguments
  [~] > ./tanakh-downloader.sh
  Credits to mechon-mamre.org
  Enter book's name (e.g Exodus/שמות): Exodus 
  Enter chapter's number(e.g 10/י or ALL): 5
```

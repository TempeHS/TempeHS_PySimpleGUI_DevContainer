# PySimpleGUI Template

A starting point for building desktop apps in Python with [PySimpleGUI](https://github.com/PySimpleGUI/PySimpleGUI). It has a starter program and a GitHub Codespace with a virtual screen, so you can see your windows in a browser tab.

## Quick start in a Codespace

1. Click **Use this template**, then **Create a new repository**.
2. In your new repository, click **Code**, then **Codespaces**, then **Create codespace on main**. The first build takes a few minutes.
3. Open the **Ports** tab, find **6080 (noVNC GUI Desktop)** and click the globe icon. Keep that browser tab open.
4. In the terminal, run:

    ```bash
    bash start.sh
    ```

The starter window appears in the browser tab. Its code is in [src/main.py](src/main.py). Change it, save it, and run it again.

To run a different file, add its name: `bash start.sh src/my_app.py`

For debugging and fixing problems, see the [Codespaces guide](docs/codespaces.md).

## Quick start on your own computer

You need Python 3 with tkinter. The Windows and Mac installers from [python.org](https://www.python.org/downloads/) include it.

```bash
python -m pip install -r requirements.txt
python src/main.py
```

## Where to find everything

| I want to... | Go to |
| --- | --- |
| Start from the beginning | [Getting started](https://docs.pysimplegui.com/documentation/quick_start/getting_started/) |
| Copy a working example | [Cookbook](https://docs.pysimplegui.com/cookbook/) |
| See every element (buttons, inputs, tables) | [Elements](https://docs.pysimplegui.com/documentation/module/elements/) |
| Arrange my window | [Layouts](https://docs.pysimplegui.com/documentation/module/layouts/) |
| Change the colours | [Themes](https://docs.pysimplegui.com/documentation/module/themes/) |
| Look up a function's options | [Call reference](https://docs.pysimplegui.com/call_reference/tkinter/) |
| Find ideas in pictures | [Demo screenshots](https://docs.pysimplegui.com/demo_screenshots/) |
| Get the code for a demo | [Official demo programs](https://github.com/PySimpleGUI/PySimpleGUI/tree/master/DemoPrograms) |

> [!NOTE]
> - Some official examples use `values[0]`, which gives `KeyError: 0` in PySimpleGUI 6.4 and 6.5. Give the input a key instead: `sg.Input(key='-NAME-')`, then `values['-NAME-']`.
> - Some official demos need extra packages, a webcam or Windows, and a few are out of date. If a demo doesn't work, the problem may not be yours.

## What is in this template

| File | Purpose |
| --- | --- |
| [src/main.py](src/main.py) | The starter program. Your code goes in `src`. |
| [requirements.txt](requirements.txt) | The Python packages to install |
| [start.sh](start.sh) | Opens the virtual screen and runs your program |
| [docs/codespaces.md](docs/codespaces.md) | How the Codespace works, and how to fix common problems |

## Licence

PySimpleGUI is free to use under the [LGPL3 licence](license.txt).

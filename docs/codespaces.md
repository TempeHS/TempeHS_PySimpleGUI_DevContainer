# Codespaces GUI Desktop

A Codespace is a computer in the cloud with **no screen**. PySimpleGUI programs open windows, so this Codespace has a **virtual desktop** you view in a browser tab. Use it to build, run and test your own GUI programs.

## Quick start

1. Open this repo in a Codespace. The first build takes a few minutes.
2. Open the **Ports** tab, find **6080 (noVNC GUI Desktop)** and click the globe icon (*Open in Browser*). Keep this tab open while you work.
3. Run a program. Its window appears on the desktop:

    ```bash
    bash start.sh                  # the starter program, src/main.py
    bash start.sh src/my_app.py    # your own program
    ```

    The VS Code **Run** button (▷), **F5** to debug, and `python src/my_app.py` in a terminal also show their windows on the desktop.

4. To stop a program, close its window or press **Ctrl + C** in the terminal.

## Writing your own program

PySimpleGUI is already installed. Start by changing [src/main.py](../src/main.py), or make a new file in the `src` folder. The [readme](../README.md#where-to-find-everything) lists examples you can copy.

```python
import PySimpleGUI as sg

layout = [[sg.Text("What's your name?")], [sg.Input()], [sg.Button("Ok")]]
window = sg.Window("My App", layout)
event, values = window.read()
window.close()
```

> [!TIP]
> To debug, set a breakpoint and press **F5**, then choose **Python: Current File (GUI desktop)**. The program runs from its own folder, so it finds files next to it, such as images.

## How it works

```mermaid
flowchart LR
    A[Your program] --> B[Virtual screen<br/>Xvfb :99]
    B --> C[Window manager<br/>fluxbox]
    C --> D[Screen sharing<br/>x11vnc]
    D --> E[Web viewer<br/>noVNC]
    E --> F[Your browser<br/>port 6080]
```

| File | Purpose |
| --- | --- |
| `.devcontainer/devcontainer.json` | Codespace definition: Python 3.13, port 6080, `DISPLAY=:99`, VS Code settings and extensions |
| `.devcontainer/postCreate.sh` | Runs once when the Codespace is built: installs the desktop and the packages in `requirements.txt` |
| `.devcontainer/postStart.sh` | Runs every time the Codespace starts: starts the desktop (log: `/tmp/novnc-desktop.log`) |
| `.devcontainer/desktop.sh` | Installs anything missing, then starts each part of the desktop that isn't running |
| `requirements.txt` | The Python packages this project needs. Add your own here, one per line. |
| `.vscode/launch.json` | The **F5** debug setup for GUI programs |
| `start.sh` | Makes sure the desktop is running, then runs a program on it |

## Common problems

| Problem | Fix |
| --- | --- |
| Port 6080 isn't in the Ports tab, or the page won't load | Run `bash .devcontainer/desktop.sh`. It is safe to run at any time. |
| The page says "Disconnected" | Refresh the browser tab. |
| `No module named 'PySimpleGUI'` | Run `python -m pip install -r requirements.txt`. |
| `couldn't connect to display` | Run your program with `bash start.sh src/my_app.py`. If it keeps happening, run **Codespaces: Rebuild Container** from the Command Palette (Ctrl + Shift + P). |
| Typing doesn't reach the window | Click inside the window on the desktop first. |
| `KeyError: 0` from code that uses `values[0]` | Give the input a key, such as `sg.Input(key='-NAME-')`, then use `values['-NAME-']`. Some examples in the official docs use `values[0]`, which PySimpleGUI 6.4 and 6.5 don't support. |
| Another module is missing | Add its name to `requirements.txt`, then run `python -m pip install -r requirements.txt`. |
| An example needs a webcam or sound | A Codespace has neither. Run it on your own computer. |

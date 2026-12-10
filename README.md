# Whisk

Whisk is a GUI-based editor for [Dou Engine](https://github.com/BlidDev/dou_engine), a small C++ 3D game engine.

> [!NOTE]
> Whisk and Dou Engine are personal learning projects, not production-ready tools.

## Main Features

### Projects and Scenes

- Create new projects or open existing Dou projects
- Create, edit, and save scenes
- Configure project settings and the startup scene

### Scene Editing

- Browse scene entities and their hierarchy
- Edit entity components and scene resources
- Preview a scene in runtime mode

## Building From Source

Clone the repository and initialize its submodules:

```bash
git clone https://github.com/BlidDev/Whisk.git
cd Whisk
git submodule update --init --remote --recursive
```

The Dou Engine submodule tracks the latest commit on `origin/dev`, rather than the commit recorded in this repository.

Generate project files from the repository root. On Windows, generate the Visual Studio 2026 solution:

```powershell
.\utils\generate_windows.bat
```

On Linux, generate Makefiles:

```bash
bash utils/generate_linux.sh
```

Both scripts use the Premake binaries from the Dou Engine submodule and offer to generate `compile_commands.json`. Open `build/WhiskEditor.slnx` in Visual Studio 2026 on Windows, then build and run the `editor` project. Run it with the repository root as the working directory so it can find its resources and projects.

---
Have Fun! :D

# 🚀 colcon-fzf

A lightweight, interactive wrapper for ROS 2 `colcon build`. 

Tired of typing out long package names or copy-pasting from `colcon list`? **colcon-fzf** brings fuzzy-finding to your workspace. Select one or multiple packages using a visual interface and build them instantly.

---

## ✨ Features
* **Fuzzy Search:** Just start typing; no need for exact matches.
* **Multi-Select:** Press `TAB` to select multiple packages to build at once.
* **Symlink Support:** Use the `-s` flag for `--symlink-install`.
* **Double Aliased:** Use the full `fuzzybuildtool` command or the `fbt` shortcut.

---

## 📦 Installation Options

Choose the method that best fits your workflow. (Replace `YOUR_USERNAME` with your GitHub handle).

### Option 1: Permanent Install (Recommended)
Clone the repo and source it in your `.bashrc` so it's always available.

```bash
# 1. Clone the repository
git clone [https://github.com/YOUR_USERNAME/colcon-fzf.git](https://github.com/YOUR_USERNAME/colcon-fzf.git) ~/.colcon-fzf

# 2. Add to your bashrc
echo "source ~/.colcon-fzf/fuzzybuildtool.sh" >> ~/.bashrc

# 3. Reload bashrc
source ~/.bashrc
```

### Option 2: The "Try Before You Buy"
Download the script and source it manually in your current terminal session.

```bash
wget [https://raw.githubusercontent.com/YOUR_USERNAME/colcon-fzf/main/fuzzybuildtool.sh](https://raw.githubusercontent.com/YOUR_USERNAME/colcon-fzf/main/fuzzybuildtool.sh)
source fuzzybuildtool.sh
```

### Option 3: The Lazy One-Liner
Source the script directly from GitHub without downloading a file.

```bash
source /dev/stdin <<< "$(curl -sSL [https://raw.githubusercontent.com/YOUR_USERNAME/colcon-fzf/main/fuzzybuildtool.sh](https://raw.githubusercontent.com/YOUR_USERNAME/colcon-fzf/main/fuzzybuildtool.sh))"
```

## 🛠 Usage

Once installed, you can use either `fuzzybuildtool` or the shortcut `fbt`.

| Command | Action |
| :--- | :--- |
| `cb` | Opens the interactive picker for a **standard** build. |
| `cb -s` | Opens the interactive picker for a **symlink-install** build. |

### Shortcuts inside the picker:
* **`Type`**: Simply start typing to filter the list of packages.
* **`TAB`**: Select or deselect a package (allows building multiple).
* **`SHIFT + TAB`**: Move the selection highlight up.
* **`ENTER`**: Confirm your selection and execute the `colcon build`.
* **`CTRL + C`**: Exit the picker without building anything.

---

## ⚙️ Requirements

To use this script, you need the following installed on your system:

* **ROS 2** (Humble, Iron, Jazzy, or newer)
* **colcon-common-extensions** (The standard ROS 2 build tool)
* **fzf**: The command-line fuzzy finder.
  ```bash
  sudo apt install fzf
  ```

## 🤝 Contributing

This is a simple utility, but improvements are always welcome! Feel free to:

  - Open an issue if you find a bug.

  - Submit a pull request with new features (e.g., adding support for --packages-up-to).

  - Star the repo if this makes your ROS 2 development a little easier!


### 💡 One Last Tip for your Script
Since you are using the `-m` (multi-select) flag in `fzf`, your script is actually quite powerful. If you select 5 packages, it passes all 5 to `colcon` at once, which is a huge time-saver! 

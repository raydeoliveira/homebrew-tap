# Homebrew tools for displays, USB hardware, 3D printers, lighting and fitness equipment

Nine tools run on Apple Silicon with macOS 14 or later and on x86-64 Linux. GCodeGuard runs on macOS 11 or later (Intel and Apple Silicon) and on x86-64 and arm64 Linux. DutyBench needs Python 3.12 or later on macOS or Linux. Each tool includes a CLI and an MCP server.

## Would a 5 A USB-C cable help?

[Compare cables on a Xiaomi or Samsung charger](https://www.raymonddeoliveira.com/software/pdprobe?src=homebrew). The same calculation runs offline without a meter or a license key.

```sh
brew install raydeoliveira/tap/pdprobe
pdprobe audit --charger AD652G --at-mv 20000 --json
```

On a Xiaomi AD652G at 20 V, a 3 A cable limits USB-C to 60 W. A 5 A cable raises that limit to 65 W. Plug something into USB-A as well and both cables top out at 45 W. These figures come from the charger label. They don’t measure what your laptop draws.

## Can I press F2 through an HDMI capture card?

A USB capture card shows the boot screen. Keyboard input needs a separate CH9329 bridge. [Check the connections](https://www.raymonddeoliveira.com/software/uvcpipe?src=homebrew) or preview the F2 command without either device.

```sh
brew install raydeoliveira/tap/uvcpipe
uvcpipe key --keys f2 --sim --dry-run --json
```

The result includes `"tx_packets_written":0`. The preview sends no keystrokes.

## Check a pair of 3D glasses

[Open the stereo test](https://raydeoliveira.github.io/glassweave/?src=homebrew#en) and choose the same format on the glasses. Cover one eye at a time. You should see L with your left eye and R with your right. If a circle looks oval, check the format and the player’s scaling.

## Try a display calculation

This example checks whether a four-lane USB-C display link can carry a 3840 × 1080 side-by-side image at 60 Hz. It runs without a connected display or a license key.

```sh
brew install raydeoliveira/tap/stereoweave
stereoweave edid budget --width 3840 --height 1080 --hz 60 --link usbc-4lane --json
```

StereoWeave returned `"requiredGbps":6.271`, `"linkCapacityGbps":25.92` and `"fits":true` for this mode at 8 bits per component.

## Mac apps

These tools also come as apps with a window. They need an Apple Silicon Mac with macOS 14 or later.

| App | What it does | Price | Install |
|---|---|---|---|
| [DepthPipe Cinema](https://github.com/raydeoliveira/depthpipe#depthpipe-cinema-mac-app) | Turn an ordinary movie into 3D offline. | Red/cyan free, other formats $29 | `brew install --cask raydeoliveira/tap/depthpipe-cinema` |
| [EdidSmith](https://github.com/raydeoliveira/edidsmith#edidsmith-for-mac) | Read a display's EDID and check a signal against the cable. | Free | `brew install --cask raydeoliveira/tap/edidsmith-app` |
| [Ergctl Bridge](https://github.com/raydeoliveira/ergctl#ergctl-bridge-mac-app) | Share a Bluetooth trainer's or rower's numbers with a second app. | Free | `brew install --cask raydeoliveira/tap/ergctl-bridge` |
| [GCodeGuard](https://github.com/raydeoliveira/gcodeguard#gcodeguard-for-mac) | Check G-code files against several 3D printers. | Free | `brew install --cask raydeoliveira/tap/gcodeguard-app` |
| [GlassWeave Vista](https://github.com/raydeoliveira/glassweave#glassweave-vista-mac-app) | Turn a photo into a live wallpaper with depth. | Free, camera tracking $29 | `brew install --cask raydeoliveira/tap/glassweave-vista` |
| [StereoWeave Viewer](https://github.com/raydeoliveira/stereoweave#stereoweave-viewer-mac-app) | Show an enlarged live copy of one window. | Free | `brew install --cask raydeoliveira/tap/stereoweave-viewer` |
| [xrctl Head Tracker](https://github.com/raydeoliveira/xrctl#xrctl-head-tracker-mac-app) | Look around in X-Plane or OpenTrack with the camera or AR glasses. | Camera free, glasses $19 | `brew install --cask raydeoliveira/tap/xrctl-head-tracker` |

Apple has not notarized these apps, so macOS blocks the first launch. Open the app once, then choose **Open Anyway** under **System Settings → Privacy & Security**.

## Choose a tool

Install any entry with `brew install raydeoliveira/tap/<formula>`. The example in each row runs locally without attached hardware. Follow the product link for supported devices, paid features and MCP setup.

| Formula | When to use it | First command |
|---|---|---|
| [archivist-harness](https://github.com/raydeoliveira/archivist-harness) | Family history research with AI models: checks before risky steps, finds probable errors in a family tree, and keeps a log of readings. CLI and local MCP server. | `archivist playbook start_here` |
| [depthpipe](https://www.raymonddeoliveira.com/software?src=homebrew#depthpipe) | Render a stereo pair from a 2D image and depth map. Inspect a game's built-in depth settings. | `depthpipe profile --app 1091500 --json` |
| [dutybench](https://www.raymonddeoliveira.com/software?src=homebrew#dutybench) | Compare firmware power profiling runs from Joulescope CSVs or current summaries. | `dutybench --describe --json` |
| [edidsmith](https://www.raymonddeoliveira.com/software?src=homebrew#edidsmith) | Decode a monitor's EDID and check the timings it advertises. | `edidsmith edid inspect --fixture xreal-ar-glasses --json` |
| [ergctl](https://www.raymonddeoliveira.com/software?src=homebrew#ergctl) | Read a Concept2 PM5 or Bluetooth FTMS trainer and export workout data. | `ergctl probe --sim --json` |
| [gcodeguard](https://www.raymonddeoliveira.com/software?src=homebrew#gcodeguard) | Check a sliced G-code file before sending it to a 3D printer: travel limits, cold extrusion, commands that rewrite stored settings. | `gcodeguard check "$(brew --prefix)/share/gcodeguard/examples/wrong-printer.gcode" --machine ender3` |
| [glassweave](https://www.raymonddeoliveira.com/software?src=homebrew#glassweave) | Inspect a glasses-free 3D monitor and its eye-tracking camera. | `glassweave probe --fixture samsung-odyssey-3d --json` |
| [luxdmx](https://www.raymonddeoliveira.com/software?src=homebrew#luxdmx) | Calculate a gel look for an RGBWW light before sending DMX over Art-Net or sACN. | `luxdmx solve --gel L201 --dim 80 --fixture aputure-600c-rgbww --json` |
| [pdprobe](https://www.raymonddeoliveira.com/software/pdprobe?src=homebrew) | Compare USB-C cable ratings or read voltage and current with a Power-Z KM003C or FNIRSI FNB58 meter. | `pdprobe probe --sim --json` |
| [stereoweave](https://www.raymonddeoliveira.com/software?src=homebrew#stereoweave) | Check stereo display bandwidth or convert between side-by-side 3D and MV-HEVC spatial video. | `stereoweave edid budget --width 3840 --height 1080 --hz 60 --link usbc-4lane --json` |
| [uvcpipe](https://www.raymonddeoliveira.com/software/uvcpipe?src=homebrew) | View HDMI from a USB capture card in a local MJPEG viewer. | `uvcpipe probe --sim --json` |
| [xrctl](https://www.raymonddeoliveira.com/software?src=homebrew#xrctl) | Inspect AR glasses profiles and the display modes and sensors each profile defines. | `xrctl probe --fixture xreal-air --json` |

To remove a tool installed from this tap, run `brew uninstall raydeoliveira/tap/<formula>`. For an app, run `brew uninstall --cask raydeoliveira/tap/<app>`. For free and Pro editions, see the [software catalog and pricing](https://www.raymonddeoliveira.com/software?src=homebrew).

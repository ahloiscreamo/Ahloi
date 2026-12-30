# Sway/Scroll Environment Variables
# Tell QT, GDK and others to use the Wayland backend by default, X11 if not available
set -gx QT_QPA_PLATFORM "wayland;xcb"
set -gx GDK_BACKEND "wayland,x11"
set -gx SDL_VIDEODRIVER wayland
set -gx CLUTTER_BACKEND wayland

set -gx GSK_RENDERER vulkan

# XDG desktop variables to set scroll as the desktop
set -gx XDG_SESSION_TYPE wayland
if test "$XDG_CURRENT_DESKTOP" != ctxwm
    set -gx XDG_CURRENT_DESKTOP scroll
    set -gx XDG_SESSION_DESKTOP scroll
end

# Configure Electron to use Wayland instead of X11
set -gx ELECTRON_OZONE_PLATFORM_HINT wayland

set -gx QT_WAYLAND_DISABLE_WINDOWDECORATION 1 # Disables window decorations on Qt applications
set -gx QT_QPA_PLATFORMTHEME qt6ct
# This is to (temporarily) fix font rendering on QWebEngineView 6
# (qutebrowser, goldendict etc.)
# https://bugreports.qt.io/browse/QTBUG-113574
set -gx QT_SCALE_FACTOR_ROUNDING_POLICY RoundPreferFloor

# Bemenu
set -gx BEMENU_BACKEND wayland
set -gx BEMENU_OPTS "-b -H 34 --hp 10 --fn 'Maple Mono NF CN 12' -p 'run:' \
--tb '#232136' --tf '#ea9a97' \
--fb '#232136' --ff '#c8c8e5' \
--nb '#232136' --nf '#c8c8e5' \
--ab '#232136' --af '#c8c8e5' \
--sb '#393552' --sf '#f6c177' \
--hb '#393552' --hf '#f6c177' \
--fbb '#232136' --fbf '#eb6f92' \
--cb '#c8c8e5' --cf '#232136'"

# Ueberzug
set -gx UEBERZUG_LAYER_BACKEND wayland

# Ueberzugpp Wayland config
echo '{
  "layer": {
    "silent": true,
    "use-escape-codes": false,
    "output": "wayland",
    "origin-center": true
  }
}' > ~/.config/ueberzugpp/config.json

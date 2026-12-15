#!/bin/sh

# Gruvbox Slate theme Frame palette, shared with JankyBorders (borders/bordersrc). Variable names
# are the Theme spec's role names (#8); one hex can play several roles.
# Roles from docs/theme-spec.md, values from themes/gruvbox-slate.json
export frame_face="0xff2a323a"
export frame_highlight="0xff3d4852"   # outer top-left bevel
export frame_light="0xff343e47"       # inner top-left bevel; pushed-in button face
export frame_shadow="0xff171c21"      # inner bottom-right bevel
export frame_dark_shadow="0xff0e1215" # outer bottom-right bevel
export frame_text="0xffebdbb2"
export frame_gray_text="0xff8e99a3"
export frame_selection="0xfffe8019"
export frame_selection_text="0xff1f252b"

# Frame data colors: data on grey, where Work surface brights are unreadable.
export frame_data_red="0xfffb4934"
export frame_data_green="0xffb8bb26"
export frame_data_yellow="0xfffabd2f"
export frame_data_blue="0xff83a598"
export frame_data_magenta="0xffd3869b"
export frame_data_cyan="0xff8ec07c"
export frame_data_orange="0xfffe8019"

# JankyBorders: style from the radius rule, width and colors from the Theme's borders.
export border_style="round"
export border_width="2.0"
export border_active_color="$frame_selection"
export border_inactive_color="$frame_shadow"

# SketchyBar: the opacity and blur of a Theme's own bar (#169), from its source
# file's bar. The alpha is opacity as two hex digits, for 0xAARRGGBB colors.
# The bar wears the active window's ring (#183): JankyBorders' active color, and
# corners that curve like the ring's outline, the radius rule plus the width;
# square Themes stay square.
export bar_alpha="d9"
export bar_blur="20"
export bar_border_color="$frame_selection"
export bar_radius="12"

# The bar's height and fonts (#177), from its source file's bar: SF Symbols for
# the status icons, the label font in regular and bold, and the app font, which
# the front app's icon wears a size up.
export bar_height="28"
export bar_symbol_font="SF Pro:Regular:13.0"
export bar_label_font="JetBrainsMonoNL Nerd Font:Regular:13.0"
export bar_label_bold_font="JetBrainsMonoNL Nerd Font:Bold:13.0"
export bar_app_font="sketchybar-app-font:Regular:13.0"
export bar_front_app_font="sketchybar-app-font:Regular:15.0"

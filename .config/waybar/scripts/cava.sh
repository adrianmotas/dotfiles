#!/usr/bin/env bash
CONFIG="$HOME/.config/cava/waybar.conf"
CAVA_BIN="/usr/bin/cava"

# Choose a slim look (vertical bar glyphs) or height blocks:
glyphs=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)   # height-style (swap to: ▏ ▎ ▍ ▌ ▋ ▊ ▉ █ for slimmer columns)

gamma=2.0  # < 1.0 => more lively lows/mids; try 0.6–0.8

"$CAVA_BIN" -p "$CONFIG" | while IFS= read -r line; do
  IFS=';' read -r -a vals <<< "$line"
  # Build a space-separated list for awk
  in=""
  for v in "${vals[@]}"; do
    [[ -z "$v" || ! "$v" =~ ^[0-9]+$ ]] && continue
    in+="$v "
  done

  # Map each value with gamma using awk’s exp/log
  # Output integers 0..100
  mapped=$(awk -v g="$gamma" '
    {
      for (i=1;i<=NF;i++){
        x = $i/100.0; if (x < 0) x=0; if (x>1) x=1;
        # y = (x^g) via exp(g*log(x)); add tiny eps to avoid log(0)
        eps = 1e-9;
        y = (x<=0 ? 0 : exp(g*log(x+eps)));
        v = int(y*100 + 0.5);
        if (v<0) v=0; if (v>100) v=100;
        printf "%d%s", v, (i<NF?" ":"")
      }
    }
  ' <<< "$in")

  bars=""
  for m in $mapped; do
    idx=$(( m / 13 ))
    (( idx > 7 )) && idx=7
    bars+="${glyphs[$idx]}"
  done

  printf '{"text":"%s","tooltip":"Music Visualizer"}\n' "$bars"
done


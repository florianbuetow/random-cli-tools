snow() {
  trap 'printf "\033[?25h"; clear; return' INT

  printf "\033[?25l"
  clear
  typeset -A posY posX stepCount stepDir speed

  get_term_size() {
    LINES=$(tput lines)
    COLUMNS=$(tput cols)
  }

  get_term_size

  update_snow() {
    col=$1
    y=${posY[$col]:-0}
    x=${posX[$col]}
    steps=${stepCount[$col]}
    dir=${stepDir[$col]}
    spd=${speed[$col]}

    get_term_size

    [[ $y -gt 0 ]] && printf "\033[%s;%sH " $y $x

    steps=$((steps + 1))
    max_steps=$((RANDOM % 3 + 1))
    if [[ $steps -gt $max_steps ]]; then
      stepDir[$col]=$(((RANDOM % 3) - 1))
      stepCount[$col]=0
    fi

    new_x=$((x + dir))
    [[ $new_x -ge $COLUMNS ]] && new_x=$((COLUMNS - 2))
    [[ $new_x -lt 0 ]] && new_x=1
    new_y=$((y + spd))

    if [[ $new_y -ge $LINES ]]; then
      posY[$col]=0
      posX[$col]=$((RANDOM % ((COLUMNS > 40 ? COLUMNS - 20 : 20)) + 10))
      stepCount[$col]=stepDir[$col]=0
      speed[$col]=$(((RANDOM % 2) + 1))
      return
    fi

    posY[$col]=$new_y
    posX[$col]=$new_x
    stepCount[$col]=$steps

    flake_idx=$((RANDOM % 5))
    case $flake_idx in
      0) printf "\033[%s;%sH❄" $new_y $new_x ;;
      1) printf "\033[%s;%sH❅" $new_y $new_x ;;
      2) printf "\033[%s;%sH❆" $new_y $new_x ;;
      3) printf "\033[%s;%sH❇" $new_y $new_x ;;
      *) printf "\033[%s;%sH❈" $new_y $new_x ;;
    esac
  }

  while true; do
    get_term_size
    [[ $((RANDOM % 10)) -lt 2 ]] && {
      col=$((RANDOM % ((COLUMNS > 40 ? COLUMNS - 20 : 20)) + 10))
      posY[$col]=0 posX[$col]=$col stepCount[$col]=stepDir[$col]=0
      speed[$col]=$(((RANDOM % 2) + 1))
    }

    for col in ${(k)posY}; do update_snow $col; done
    sleep 0.18
  done
}

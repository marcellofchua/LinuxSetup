#!/bin/zsh

SESSION_NAME="Audio"

if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
    echo "Session $SESSION_NAME already exists."
    tmux attach-session -t "$SESSION_NAME"
else
    tmux new-session -d -s "$SESSION_NAME"

    # The original pane becomes the bottom-left yt-x pane.
    YTX_PANE=$(tmux display-message -p -t "$SESSION_NAME:" '#{pane_id}')

    # Create the right column.
    KEW_PANE=$(tmux split-window -h -l 20% \
        -t "$YTX_PANE" -P -F '#{pane_id}')

    # Give cava 30% of the right column's height.
    CAVA_PANE=$(tmux split-window -v -l 30% \
        -t "$KEW_PANE" -P -F '#{pane_id}')

    # Give pulsemixer 20% of the left column's height.
    PULSE_PANE=$(tmux split-window -v -b -l 20% \
        -t "$YTX_PANE" -P -F '#{pane_id}')

    tmux send-keys -t "$PULSE_PANE" pulsemixer ENTER
    tmux send-keys -t "$YTX_PANE" yt-x ENTER
    tmux send-keys -t "$KEW_PANE" kew ENTER
    tmux send-keys -t "$CAVA_PANE" cava ENTER

    tmux select-pane -t "$YTX_PANE"
    tmux attach-session -t "$SESSION_NAME"
fi

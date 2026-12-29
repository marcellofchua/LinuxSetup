#!/bin/zsh

SESSION_NAME="Audio"

### Check if the session already exists
if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
    echo "Session $SESSION_NAME already exists."
    tmux attach-session -t "$SESSION_NAME"
else
    ### Create the session
    tmux new-session -d -s "$SESSION_NAME"

    ### Configure panes
    # Right column: 20% of the width; left column: 80%.
    tmux split-window -h -l 20%

    # Split the right column between kew and cava.
    tmux split-window -v

    # Split the left column: pulsemixer gets 20%, yt-x gets 80%.
    tmux select-pane -t 0
    tmux split-window -v -l 80%

    ### Start programs
    tmux send-keys -t 0 pulsemixer ENTER
    tmux send-keys -t 1 yt-x ENTER
    tmux send-keys -t 2 kew ENTER
    tmux send-keys -t 3 cava ENTER

    ### Attach to the session
    tmux attach-session -t "$SESSION_NAME"
fi

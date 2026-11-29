#!/bin/bash

XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-~/.config}

# Allow users to override command-line options
if [[ -f $XDG_CONFIG_HOME/edge-flags.conf ]]; then
	EDGE_USER_FLAGS="$(grep -v '^#' $XDG_CONFIG_HOME/edge-flags.conf)"
fi

exec /opt/microsoft/msedge/msedge $EDGE_USER_FLAGS "$@"

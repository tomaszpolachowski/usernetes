#!/bin/bash
export U7S_BASE_DIR=$(realpath $(dirname $0)/..)
source $U7S_BASE_DIR/common/common.inc.sh
nsenter::main $0 $@

export KUBECONFIG="$XDG_CONFIG_HOME/usernetes/node/kube-network-policies.kubeconfig"

kubeapi::api_ready || exit 1

exec netpol \
	--kubeconfig="$XDG_CONFIG_HOME/usernetes/node/kube-network-policies.kubeconfig" \
	--hostname-override="$(hostname -s)" \
	--nfqueue-id=98 \
	--v=2 \
	--strict-mode=false \
	$@

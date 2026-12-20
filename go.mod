module github.com/angelnu/gateway-admision-controller

go 1.27.5

// No Multipath TCP listeners: nothing on the fleet dials MPTCP, and a listening
// MPTCP socket was the precondition of the CVE-2026-98432 host-kernel exploit.
godebug multipathtcp=0

require (
	github.com/alecthomas/kingpin/v2 v2.4.0
	github.com/oklog/run v1.2.0
	github.com/sirupsen/logrus v1.10.2
	github.com/slok/kubewebhook/v2 v2.7.0
	github.com/stretchr/testify v1.12.1
	k8s.io/api v0.38.0
	k8s.io/apimachinery v0.38.0
)

require (
	github.com/alecthomas/units v0.0.0-20240927000941-0f3dac36c52b // indirect
	github.com/fxamacker/cbor/v2 v2.9.4 // indirect
	github.com/go-logr/logr v1.4.4 // indirect
	github.com/x448/float16 v0.8.4 // indirect
	github.com/xhit/go-str2duration/v2 v2.2.0 // indirect
	go.yaml.in/yaml/v2 v2.4.4 // indirect
	go.yaml.in/yaml/v3 v3.0.6 // indirect
	golang.org/x/net v0.65.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
	golang.org/x/text v0.45.0 // indirect
	gomodules.xyz/jsonpatch/v2 v2.5.0 // indirect
	gopkg.in/inf.v0 v0.9.1 // indirect
	k8s.io/client-go v0.37.1 // indirect
	k8s.io/klog/v2 v2.140.0 // indirect
	k8s.io/utils v0.0.0-20260707023825-cf1189d6abe3 // indirect
	sigs.k8s.io/json v0.0.0-20260909141634-11ed52e25bc5 // indirect
	sigs.k8s.io/randfill v1.0.0 // indirect
	sigs.k8s.io/structured-merge-diff/v7 v7.0.1 // indirect
	sigs.k8s.io/yaml v1.6.0 // indirect
)

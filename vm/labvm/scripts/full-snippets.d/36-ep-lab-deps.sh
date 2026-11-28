#!/bin/bash
[[ -n "$__INSIDE_VM_RUNNER" ]] || { echo "Only call within VM runner!" >&2; return 1; }
# EP lab prerequisites (labs 03-07): monitoring, profiling, fuzzing
# (sysstat, gdb, valgrind, tcpdump, nmap, build-essential, zip & co. come from the framework)

# Lab 03 - CPU monitoring: stress workers, CPUID + MSR tools (rdmsr/wrmsr)
pkg_install --no-install-recommends stress cpuid msr-tools

# Lab 03/07 - perf (Debian ships it in linux-perf)
pkg_install --no-install-recommends linux-perf

# Lab 04 - KSM plotting (plot.py: matplotlib + PyQt5); KSM itself needs
# CONFIG_KSM=y in the kernel (enabled in Debian/Ubuntu stock kernels)
pkg_install --no-install-recommends python3-matplotlib

# Lab 05 - eBPF / bpftrace (needs the running kernel's headers)
pkg_install --no-install-recommends bpftrace linux-headers-$(uname -r)

# Lab 05 - no OpenGL inside the VM :(
pkg_install --no-install-recommends clang
#pkg_install --no-install-recommends libglfw3 libglfw3-dev

# Lab 06 - Network monitoring: throughput tests & one-shot NTP client
# (ntpdate was dropped from Debian; `ntpd -q <server>` is the equivalent)
pkg_install --no-install-recommends iperf3 openntpd ntpsec-ntpdate

# Lab 06 - pwru (cloned & built from source during the lab): its build deps
pkg_install --no-install-recommends libbpf-dev libelf-dev zlib1g-dev

# Lab 06 - iptables BPF match needs nfbpf_compile (not shipped by some distros)
if ! command -v nfbpf_compile >/dev/null; then
	pkg_install --no-install-recommends libpcap-dev
	wget -O /tmp/nfbpf_compile.c https://raw.githubusercontent.com/netgroup-polito/iptables/master/utils/nfbpf_compile.c
	gcc -o /usr/local/bin/nfbpf_compile /tmp/nfbpf_compile.c -lpcap
	rm -f /tmp/nfbpf_compile.c
fi

# Lab 06 - iptables impact plots (matplotlib comes from above)
pkg_install --no-install-recommends python3-pandas

# Lab 07 - Tracy profiler (cmake) & FlameGraph (perl)
pkg_install --no-install-recommends cmake perl

# Lab 07 - AFL plots
pkg_install --no-install-recommends gnuplot

# Allow ring3 access to perf PMCs without CAP_PERFMON (labs 03 & 07)
echo "kernel.perf_event_paranoid = -1" > /etc/sysctl.d/99-perf-event-paranoid.conf


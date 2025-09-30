#!/usr/bin/env python3
# scanner.py — simple ping sweep + TCP port check (fast, for local network)
import subprocess
import socket
import concurrent.futures
from ipaddress import ip_network
from rich import print
from rich.table import Table

# CONFIG
NETWORK = "192.168.1.0/24"   # <-- change to your target network
COMMON_PORTS = [22, 80, 443, 3306]  # ports to probe
PING_TIMEOUT = 1  # seconds
PORT_TIMEOUT = 0.6  # seconds
MAX_WORKERS = 60

def is_host_up(ip: str) -> bool:
    # Use system ping (works reliably in WSL)
    try:
        completed = subprocess.run(
            ["ping", "-c", "1", "-W", str(PING_TIMEOUT), ip],
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
        )
        return completed.returncode == 0
    except Exception:
        return False

def probe_port(ip: str, port: int) -> bool:
    try:
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
            s.settimeout(PORT_TIMEOUT)
            res = s.connect_ex((ip, port))
            return res == 0
    except Exception:
        return False

def scan_host(ip: str):
    ip = str(ip)
    up = is_host_up(ip)
    open_ports = []
    if up:
        for p in COMMON_PORTS:
            if probe_port(ip, p):
                open_ports.append(p)
    return ip, up, open_ports

def main():
    net = ip_network(NETWORK)
    ips = [str(ip) for ip in net.hosts()]

    print(f"[bold]Scanning network:[/bold] {NETWORK}  (hosts: {len(ips)})")
    results = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=MAX_WORKERS) as ex:
        for res in ex.map(scan_host, ips):
            results.append(res)

    # Pretty table
    table = Table("IP", "Up?", "Open Ports")
    for ip, up, ports in results:
        table.add_row(ip, "✅" if up else "❌", ", ".join(map(str, ports)) if ports else "-")
    print(table)

if __name__ == "__main__":
    main()

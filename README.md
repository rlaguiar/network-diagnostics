# Network Diagnostics Script (Windows)

A lightweight Windows batch script (`.bat`) that runs basic local network, external reachability, and DNS checks and saves the output to a local log file.

## Motivation

This tool was created after experiencing intermittent connection drops during two important video calls. When a call freezes, it is often unclear whether the bottleneck is the local router/Wi-Fi, DNS resolution, or the ISP's external route. I built this zero-dependency script to capture timestamped diagnostics in seconds—both for quick troubleshooting and to gather concrete evidence when reporting instability to an ISP.

## What It Checks

1. **Default Gateway Detection & Ping:** Identifies the IPv4 default gateway and runs a 4-packet `ping`.
2. **External Reachability (`1.1.1.1` and `8.8.8.8`):** Tests basic outbound connectivity and latency via `ping`.
3. **DNS & Reachability (`mail.google.com`):** Runs `nslookup` followed by a 4-packet `ping`.
4. **IP Configuration Summary:** Filters `ipconfig` output for IPv4, gateway, and DNS entries.

## Usage

1. Double-click the `.bat` script or run it from Command Prompt (`cmd.exe`).
2. Wait for the checks to finish.
3. Check the generated log file in the script directory (`diagnostics_YYYY-MM-DD_HH-MM-SS.log`).

## Compatibility & Testing

- Tested on **Windows 11** in **Portuguese (PT-BR)** and **English (EN)**.
- Keyword filters in the script (`Gateway`, `IPv4`, `DNS`) are geared toward PT-BR and EN Windows outputs and may not match non-English locales.

## Privacy Note

Generated `.log` files may contain local network details (such as computer name, local IP addresses, and DNS servers) and are excluded from version control via `.gitignore`.

## Scope & Limitations

This script collects raw diagnostic outputs to help isolate connectivity issues—it does not automatically interpret the results or fix network settings. If every check fails (including default gateway detection), the issue is likely local to the device, network adapter, Wi-Fi/cable link, or Windows network stack rather than the ISP.

## AI Assistance

This script and its documentation were developed and refined with the assistance of **Google Gemini**, with manual testing, validation, and adjustments performed on Windows 11.

## License

This project is licensed under the [MIT License](LICENSE).
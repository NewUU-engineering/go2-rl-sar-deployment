# Go2 Jetson Orin — Environment Specs

Recorded December 2026 from our lab's Go2.

## Access

- **SSH:** `ssh unitree@192.168.123.18`
- **Password:** `123`
- **Requires:** Ethernet connection to Go2 (192.168.123.x subnet)

## System

| Field | Value |
|-------|-------|
| Board | Jetson Orin (t186ref) |
| Release | R35, REVISION 3.1 |
| JetPack | 5.1.1 |
| OS | Ubuntu 20.04.5 LTS (Focal Fossa) |
| Architecture | aarch64 |
| CUDA | 11.4 |
| Python | 3.9.5 |
| nvidia-l4t | 35.3.1-20230319081403 |

## Raw Output

```
# cat /etc/nv_tegra_release
# R35 (release), REVISION: 3.1, GCID: 32827747, BOARD: t186ref, EABI: aarch64, DATE: Sun Mar 19 15:19:21 UTC 2023
```

## Notes

- Python dev headers (`python3.9-dev`) are NOT installed by default — must install before building rl_sar
- ONNX Runtime is disabled on Jetson hardware builds (LibTorch only)
- The `IS_JETSON` environment variable must be set manually before building rl_sar (bug in rl_sar scripts)

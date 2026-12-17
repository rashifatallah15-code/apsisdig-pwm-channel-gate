# pwm_channel_gate — RTL to Synthesis, FPGA, and GDSII

Implementasi modul penyeleksi kanal PWM (`pwm_channel_gate`) menggunakan alur simulasi RTL, sintesis FPGA, dan implementasi fisik ASIC.

## Toolchain & Lingkungan
- **Simulasi RTL:** Questa Altera Starter FPGA Edition-64 2025.2 (`pwm_channel_gate.v`, `tb_pwm_channel_gate.v`)
- **Implementasi FPGA:** Intel Quartus Prime Lite Edition 25.1std (`pwm_channel_gate.bdf`, Cyclone V `5CGXFC7C7F23C8`)
- **ASIC RTL-to-GDSII:** LibreLane 3.0.17 / PDK `sky130A` di WSL2 Ubuntu + Docker Desktop (`RUN_2026-12-17_07-15-37`)

## Ringkasan Metrik ASIC (LibreLane)
- Die / Core Area: 10.000 / 6.761,48 µm² (100 × 100 µm)
- Sel Logika & Buffer: 3 sel (32,53 µm²) + 6 buffer (60,06 µm²)
- Fill / Tap & Utilisasi: 1.805 fill, 90 tap (non-fill 3,03%)
- Wirelength: 146 µm detailed (262 µm global)
- Worst Slack: Setup +3,80 ns (`max_ss`), Hold +4,23 ns (`min_ff`)
- Daya Total (`tt`, 1,80 V): 4,31 µW
- DRC / LVS / Antenna: Passed (0 error)

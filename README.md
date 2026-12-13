# EGO1 Lab 1：七段顯示器譯碼器實作（AND-OR / OR-AND 雙架構）

本專案為 **EGO1（Xilinx Artix-7 `xc7a35tcsg324-1`）** FPGA 開發板之七段顯示器實作，於 **Vivado 2019.1** 中使用純 `XUP_LIB` 邏輯閘元件分別以 **AND-OR（積之和）** 與 **OR-AND（和之積）** 兩種布林代數架構實作 4-bit 撥碼開關至七段顯示器譯碼電路。

## 檔案清單

- `LAB1_7_SEGMENT.xpr`：Vivado 2019.1 專案檔。
- `LAB1_7_SEGMENT.srcs/sources_1/bd/design_and_or/`：AND-OR 架構 Block Design。
- `LAB1_7_SEGMENT.srcs/sources_1/bd/design_or_and/`：OR-AND 架構 Block Design。
- `LAB1_7_SEGMENT.srcs/sources_1/new/design_and_or_top.v`：AND-OR 頂層模組（含 `seg0` 致能）。
- `LAB1_7_SEGMENT.srcs/sources_1/new/design_or_and_top.v`：OR-AND 頂層模組（含 `seg0` 致能）。
- `LAB1_7_SEGMENT.srcs/constrs_1/new/lab1.xdc`：EGO1 腳位約束檔。
- `LAB1_7_SEGMENT.srcs/sim_1/new/lab1_tb.v`：行為模擬 Testbench。
- `create_and_or.tcl` / `fix_1010.tcl`：Vivado Tcl 建置與修正腳本。
- `design_and_or_top.bit`：已編譯完成可直接燒錄至 EGO1 的 Bitstream 檔案。

---

## EGO1 腳位對照（`lab1.xdc`）

| 硬體元件 | 埠名 | EGO1 腳位 | 功能說明 |
| :--- | :--- | :--- | :--- |
| 撥碼開關（MSB → LSB） | `sw0`、`sw1`、`sw2`、`sw3` | `R2`、`M4`、`N4`、`R1` | 4-bit 輸入數值（`0000`～`1001`） |
| 右側七段顯示器段選 `a`～`g` | `y_0`～`y_6` | `D4`、`E3`、`D3`、`F4`、`F3`、`E2`、`D2` | 七段顯示器筆畫輸出（高電位點亮） |
| 最右側七段顯示器位選 | `seg0` | `G6` | 固定輸出 `1'b1` 致能最右側數位管 |

---

## 在 Vivado 2019.1 使用與燒錄

### 檢視或重新編譯
1. 使用 **Vivado 2019.1** 開啟 `LAB1_7_SEGMENT.xpr`（建議置於純英文路徑，並確認 `XUP_LIB` IP Repository 路徑正確）。
2. 於 **Sources** 視窗可切換 `design_and_or_top` 或 `design_or_and_top` 作為 Top Module，或執行 `lab1_tb.v` 進行功能模擬。
3. 執行 **Generate Bitstream** 即可重新產出 `.bit` 檔。

### 直接燒錄至 EGO1
1. 以 USB 連接 EGO1 並開啟電源。
2. 於 Vivado 開啟 **Hardware Manager → Open Target → Auto Connect**。
3. 點選 **Program Device**，選取 `design_and_or_top.bit` 並燒錄。

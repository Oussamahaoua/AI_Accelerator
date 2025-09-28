# Matrix Multiplication using Systolic Array (Verilog)

## 📌 Project Overview

This project implements a **matrix multiplication accelerator** using a **systolic array architecture** in Verilog.
It includes:

* A top-level design (`matrix_multiply_top.v`)
* A systolic array implementation (`systolic_array.v`)
* Testbench (`tb_matrix_multiply_top.v`)
* Memory initialization files (`bram_a.mem`, `bram_b.mem`)
* ModelSim simulation script (`simulate.do`)

The systolic array efficiently computes matrix multiplication by passing data through a grid of Processing Elements (PEs), reducing computation time compared to sequential multiplication.

---



##  How It Works

1. **Input Matrices**
   Stored in `.mem` files (`bram_a.mem` and `bram_b.mem`).

2. **Systolic Array Processing**
   Each Processing Element (PE) multiplies and accumulates partial sums.

3. **Output Matrix C**
   Displayed in the simulation console by the testbench.

---

##  Running the Simulation (ModelSim)

1. Open ModelSim
2. Compile all Verilog files:

   ```
   vlog AI_Accelerator/*.v
   ```
3. Run the provided script:

   ```
   do simulate.do
   ```
4. View the waveforms (`add wave *`) or check the console output.

---

##  Example Result

With:

```
A = [[1, 2, 3, 4],
     [5, 6, 7, 8],
     [9,10,11,12],
     [13,14,15,16]]

B = [[1, 0, 0, 0],
     [0, 1, 0, 0],
     [0, 0, 1, 0],
     [0, 0, 0, 1]]
```

The systolic array computes:

```
C = A × B = A
```

---

##  Future Improvements

* Support larger matrix sizes
* Parametric word width and signed arithmetic
* FPGA synthesis and hardware testing
* Optimized BRAM interface

---

##  License

MIT License. Free to use and modify.

# 🛠️ Prácticas de Sistemas Embebidos (FCS-00072)

Este repositorio reúne los reportes técnicos y el desarrollo analítico de los laboratorios realizados en la asignatura de **Sistemas Embebidos** en la **Bialystok University of Technology** (Faculty of Computer Science). 

El trabajo está enfocado en el flujo de diseño para FPGAs utilizando el entorno **Intel Quartus Prime** y el lenguaje de descripción de hardware **Verilog HDL**.

* **Autor:** Sergio Rodríguez Martínez
* **Institución:** Bialystok University of Technology
* **Entorno:** Intel Quartus Prime & ModelSim / RTL Simulation

---

## 📂 Índice de Laboratorios

| Directorio | Descripción del Laboratorio | Vista Previa | Enlace al Reporte |
| :--- | :--- | :--- | :--- |
| 📁 `Laboratorio_1` | **Work Scenario with Quartus Prime**<br>• Flujo de diseño básico en Quartus.<br>• Implementación de sumadores de 1 bit (estructural y comportamental).<br>• Diseño en cascada de un sumador Ripple-Carry de 4 bits. | ![Adder4bit](./imagenes/01_ripple_carry_4bit.png) | [📄 Ver PDF](./Laboratorio_1/Lab%201.%20Quartus%20Scenario.pdf) |
| 📁 `Laboratorio_2` | **Combinational Circuits**<br>• Diseño de multiplexores de 2 a 1 (4 bits).<br>• Lógica de un decodificador de 7 segmentos para pantallas FPGA. | ![Mux](./imagenes/02_multiplexer_symbol.png) | [📄 Ver PDF](./Laboratorio_2/LAB2_SergioRodriguez.pdf) |
| 📁 `Laboratorio_3` | **Registers and Counters**<br>• Análisis de almacenamiento (Latch vs. Flip-Flops).<br>• Implementación de contadores sínconos de 16 bits y optimización de hardware. | ![Wave](./imagenes/03_latch_vs_flipflop.png) | [📄 Ver PDF](./Laboratorio_3/L3-SergioRM.pdf) |
| 📁 `Laboratorio_4` | **Timers (Contadores Módulo-K)**<br>• Diseño de contadores parametrizables con señal de *rollover*.<br>• Temporizador de centésimas de segundo mediante cascada de contadores BCD. | ![Timer](./imagenes/04_bcd_timer_cascade.png) | [📄 Ver PDF](./Laboratorio_4/L4-SergioRM.pdf) |
| 📁 `Laboratorio_5` | **Arithmetic Devices**<br>• Acumulador con control de desbordamiento en complemento a 2.<br>• Implementación de un multiplicador de arreglos combinacional de 8x8 (*Array Multiplier*). | ![Adder](./imagenes/05_ripple_carry_adder.png) | [📄 Ver PDF](./Laboratorio_5/L5-SergioRM.pdf) |
| 📁 `Laboratorio_6` | **Finite State Machines (FSM)**<br>• Controladores secuenciales basados en diagramas de estados (Modelos Mealy/Moore).<br>• Detector de secuencias solapadas y uso de registros de desplazamiento. | ![FSM](./imagenes/06_fsm_state_diagram.png) | [📄 Ver PDF](./Laboratorio_6/L6-SergioRM%20\(1\).pdf) |

---

## 🔬 Resumen Tecnológico de las Prácticas

A lo largo de estas entregas se abordaron los pilares fundamentales del diseño digital moderno:
1. **Lógica Combinacional Avanzada:** Uso de buses de datos estructurados, asignaciones condicionales, ecuaciones booleanas y bloques aritméticos complejos (multiplicadores y sumadores de acarreo).
2. **Lógica Secuencial y Síncrona:** Control del flujo de datos mediante flancos de reloj (`always @(posedge clk)`), gestión de resets asíncronos y almacenamiento seguro en registros y flip-flops.
3. **Máquinas de Estado (FSM):** Modelado sistemático de sistemas de control siguiendo arquitecturas lógicas mediante tablas y diagramas de transiciones de burbujas.
4. **Simulación y Utilización de Recursos:** Verificación del comportamiento funcional mediante diagramas de tiempos (*Waveforms*) y evaluación de la optimización del hardware basándose en el uso de ALMs (Adaptive Logic Modules) y LEs (Logic Elements).

---

> ⚠️ **Nota sobre los archivos de código:** Los archivos de proyecto originales de Quartus (`.v`, `.qpf`, `.qsf`) no se encuentran adjuntos en este espacio debido a políticas de preservación local. Sin embargo, toda la lógica implementada, los bloques de código Verilog trascendentales, los diagramas de bloques, las ecuaciones de diseño y los resultados de las simulaciones temporales están completamente detallados y auto-contenidos dentro de cada reporte en formato PDF.

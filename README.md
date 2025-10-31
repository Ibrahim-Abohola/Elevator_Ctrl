# 🚀 Elevator Control System

The Elevator Control System is a digital RTL design implementing a multi-floor elevator controller using a finite state machine. It is designed to operate on the Intel DE1-CV / DE1-SoC FPGA board using a 50 MHz clock and verified via ModelSim simulation.

This controller manages floor requests, movement direction, door timing, and state transitions while respecting real elevator constraints.

---

## 📌 Features

✅ Supports up to 10 floors (0–9)  
✅ Request resolver to handle multiple simultaneous floor requests  
✅ Movement delay simulation (2 seconds per floor)  
✅ Door opens for at least 2 seconds  
✅ Never opens the door while moving  
✅ Avoids direction change unless no requests remain ahead  
✅ Uses a 1-second clock enable for movement/door timing  
✅ Seven-segment display output for current floor  
✅ Control/status LEDs (door open, moving up, moving down)  
✅ Designed using generics to change the number of floors

---

## 🔧 RTL Architecture Overview

The system consists of four primary components:

### `req_solver`
- Collects simultaneous floor requests
- Determines the next target floor
- Maintains direction rules

### `fsm`
Implements the main state machine controlling:
- Movement
- Direction
- Door state

### `timer`
- Generates 1-second enable ticks from the 50 MHz system clock
- Used for movement delays and door timing

### `seven__seg_display`
- Converts BCD floor output into seven-segment display signals

---

## 🔄 Finite State Machine (FSM)

The controller implements the following states:

| State | Description |
|-------|-------------|
| `IDLE` | Elevator waiting for requests. |
| `MOV_UP` | Elevator incrementing floors every 2 seconds until reaching target. |
| `MOV_DOWN` | Elevator decrementing floors every 2 seconds until reaching target. |
| `DOOR_OPEN` | Doors open for ≥2 seconds once target floor is reached. |



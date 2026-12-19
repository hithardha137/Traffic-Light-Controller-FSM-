# Traffic-Light Controller FSM

## Week 1: Design Specification

- **FSM Type:** Moore Machine (Outputs depend only on the current state)
- **Clock:** Assumed 1 Hz (1 cycle = 1 second for simulation)

### States and Timers
- `S_RESET` (All Red): 10 cycles
- `S_0` (Road A Green, Road B Red): 16  cycles
- `S_1` (Road A Yellow, Road B Red): 6 cycles
- `S_2` (Road A Red, Road B Green): 16 cycles
- `S_3` (Road A Red, Road B Yellow): 6 cycles

### State Transitions
- `reset == 0` => `S_RESET`
- `S_RESET` => `S_A_GREEN` (after 10 cycles)
- `S_0` => `S_A_YELLOW` (after 16 cycles)
- `S_1` => `S_B_GREEN` (after 6 cycles)
- `S_2` => `S_B_YELLOW` (after 16 cycles)
- `S_3` => `S_A_GREEN` (after 6 cycles)
- <img width="1280" height="720" alt="56374e71-5d34-4725-8f61-4bf17dc52d82" src="https://github.com/user-attachments/assets/6741ee17-01c9-4bf8-9452-94a32d685042" />

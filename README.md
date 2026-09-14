### Content-Addressable Memory (4x8 CAM)

A Content-Addressable Memory (CAM) operates inversely compared to standard RAM. Instead of providing a memory address to retrieve data, a search key (`search_data`) is provided, and the CAM searches all internal storage locations concurrently to return whether the data exists (`match_found`) and its corresponding address index (`match_addr`).

```text
                     +---------------------------------------+
                     |              cam_4x8                  |
                     |                                       |
    clk ------------>| [Clock]                               |
    rst ------------>| [Reset]                               |
                     |                                       |
                     |  -- WRITE PORT --                     |
     we ------------>| [Write Enable]                        |
 w_addr [1:0] ------>| [Write Address]    cam_array [0:3]    |
 w_data [7:0] ------>| [Write Data]      +---------------+   |
                     |                   | 8-bit Entry 0 |   |
                     |  -- SEARCH PORT --| 8-bit Entry 1 |   |
search_data [7:0] -->| [Search Key]=====>| 8-bit Entry 2 |==>|----> match_found
                     |                   | 8-bit Entry 3 |   |----> match_addr [1:0]
                     |                   +---------------+   |
                     +---------------------------------------+
```

### Waveform
<img width="935" height="196" alt="image" src="https://github.com/user-attachments/assets/97d7366a-3671-4eb9-9567-6226483758b9" />

### Simulation Terminal 
<img width="449" height="176" alt="image" src="https://github.com/user-attachments/assets/7f9f35f7-717e-402a-8d89-10994089640d" />


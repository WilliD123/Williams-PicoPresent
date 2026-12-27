## Williams-PicoPresent
Here is my repo for the present_80 project with Jonathan for thirdspace, This is to be linked to our main repo in the readme.

### A Verilog implementation of the PRESENT-80 block cipher

**Project:** PicoPresent  

**Language:** Verilog  
**Target:** GF180MCU ASIC

## Documents

This is the document that I used to document my learning of verilog and making of everything, along with where I am saving all the images I needed across devices:
https://docs.google.com/document/d/1TBZkGCmIEVx7ImqoauXNtbTgWr9O9PbRPucMJDdLAJ8/edit?tab=t.j7cz4qml4m89


## AI usage

Regarding what I wrote on the thirdspace website, I made my last modlule using ai due to it being a small module, you can see the module in the 'AI Generated' tab of this google doc: 
https://docs.google.com/document/d/1TBZkGCmIEVx7ImqoauXNtbTgWr9O9PbRPucMJDdLAJ8/edit?tab=t.e694qf89wilw

Only the module shown is ai generated the other modules were made by me :).



## ASIC layout
*Corner view of my PicoPresent layout.*

<img width="1052" height="1075" alt="image" src="https://github.com/user-attachments/assets/ab804977-51e6-4eb0-af8f-95e15ae61c42" />

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

*Zoom in view of part of my PicoPresent layout.*

<img width="1067" height="737" alt="Screenshot 2026-11-21 164920" src="https://github.com/user-attachments/assets/8c33d255-fa50-411e-a42b-a028550cf5e0" />

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

## IOT PCB and connections

For my IOT I based my design off of the Breakout board that Tiny Tapeout is likely to provide in the GF180MCU kit, I think this kit comes with 12 pin connectors spaced to the amount on my PCB. I ran out of time in the end so I could not make code for the actual IOT part but I made the PCB with an included led and two buttons, I was planning to use the led for when the system is encrypting/being used. The buttons, however, could have the first being an encrypt button and the other being a random key generator on the pico. Also just a note on the SMD components, it was the first time I have used SMD components. Along with that I made sure that instead of just the traces the whole PCB has the full layer of copper on each layer, this ensures that any heat dissipates quicker, GND is more consistent across layers and lowers resistance around the board.

Images:


<img width="3508" height="2480" alt="image" src="https://github.com/user-attachments/assets/71640d6e-66da-4e4b-91e0-bb4863bb1e88" />*Schematic*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

<img width="2077" height="1587" alt="image" src="https://github.com/user-attachments/assets/44eb0b7a-a5e2-4bb3-a062-7079c525cec9" />*Footprint*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

<img width="2340" height="1542" alt="image" src="https://github.com/user-attachments/assets/951ae1f3-88a4-4b6a-ac9b-92edc1ef08a8" />*3D View*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—


## PCB Case

I decided to make a case that would protect the asic, pico and PCB while still allowing for the light, encrypt; decrypt buttons and 2 Usb-C cables for both power and the pico's programming. 

I made a few renders:


<img width="995" height="533" alt="Screenshot 2026-12-27 123311" src="https://github.com/user-attachments/assets/31eb6140-e59f-4e0d-9274-45181b52d956" />*Case Closed*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

<img width="992" height="712" alt="Screenshot 2026-12-27 122944 (1)" src="https://github.com/user-attachments/assets/16fbf0f1-3a77-4422-8c87-fc1011d6e38c" />*Case Open*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

Along with actual pictures in fusion:

<img width="1891" height="1068" alt="Screenshot 2026-12-27 123453" src="https://github.com/user-attachments/assets/56ef1ead-7bf3-4471-b1c9-0f7123f9b553" />*Corner View*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

<img width="1917" height="1077" alt="Screenshot 2026-12-27 123445" src="https://github.com/user-attachments/assets/9e7d2bda-64fb-4d6d-8828-5cfc47713bb3" />*Top Down View*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

<img width="1912" height="1078" alt="Screenshot 2026-12-27 123514" src="https://github.com/user-attachments/assets/6b29c8e3-a3b6-4220-8926-c3e84e4d518e" />*Back View*

––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––——–—

Next I might add a magnetic latch, stoppers for the buttons if the box is tipped upside down and plugs for the Usb-C cable holes. 

###Conclusion

As I'm at the last part of this project I wanted to think about how its been. This project in particular is kind of every skill I have learnt from doing stuff with hack club combined. Overall this was a great project but definately not easy.


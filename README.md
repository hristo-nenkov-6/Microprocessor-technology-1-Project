# Automatic Gearbox Simulation with ATMega328PB

An embedded systems project that simulates the behavior of a vehicle's automatic transmission using an ATMega328PB microcontroller. 

## 🛠️ Components & Hardware
*   **Microcontroller:** ATMega328PB
*   **Speed Input:** Potentiometer
*   **Speed Display:** Four 7-segment displays
*   **Gear Indicator:** 6x LEDs (representing Gears 1 through 6)

---

## 📝 Project Description
This project simulates an automatic gearbox where gear shifting is dynamically tied to a vehicle's speed. 

*   **Speed Control:** A **potentiometer** acts as the speed component, mimicking an accelerator pedal or speed sensor. As you turn the potentiometer, it adjusts the simulation's current speed.
*   **Speed Visualization:** The real-time speed value is read by the microcontroller and outputted onto **four 7-segment displays**.
*   **Gear Shifting Logic:** The transmission is represented by **6 LEDs**, each corresponding to a specific gear (6 geargearbox). As the speed rises or falls past predefined thresholds, the microcontroller handles the shifting logic, automatically lighting up the appropriate gear LED while turning off the previous one.

---

## 🚀 How It Works
1. The **ATMega328PB** reads the analog voltage from the potentiometer via an ADC (Analog-to-Digital Converter) pin.
2. The raw value is converted into a readable speed metric and sent to the 7-segment displays.
3. The software evaluates the current speed:
   * **Speed Increases:** Shifting triggers upward (e.g., Gear 2 -> Gear 3).
   * **Speed Decreases:** Shifting triggers downward (e.g., Gear 4 -> Gear 3).

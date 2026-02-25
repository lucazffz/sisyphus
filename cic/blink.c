#define LED_PIN 4 // Define the pin for the LED

void setup() {
  pinMode(LED_PIN, OUTPUT); // Set LED pin as output
}

void loop() {
  digitalWrite(LED_PIN, HIGH); // Turn the LED on
  delay(1000);                 // Wait for a second
  digitalWrite(LED_PIN, LOW);  // Turn the LED off
  delay(1000);                 // Wait for a second
}

//avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -U flash:w:blink.ino.hex
//avrdude -p t13 -c arduino_as_isp -P /dev/ttyACM0 -U hfuse:w:0xFB:m -U lfuse:w:0x70:m

/*
# Set the fuse values
avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -U hfuse:w:0xFB:m -U lfuse:w:0x70:m

# Upload the HEX file
avrdude -p t13a -c arduino_as_isp -P /dev/ttyACM0 -U flash:w:/path/to/your_sketch.hex:i

# Check Fuse settings
avrdude -p t13 -c arduino_as_isp -P /dev/ttyACM0 -v

*/


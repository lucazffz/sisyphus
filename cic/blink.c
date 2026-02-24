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


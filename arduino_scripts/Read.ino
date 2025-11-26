#include <Joystick.h>

Joystick joystick(A0, A1, 10);
const int buttonPin = 9;
void setup(){
  Serial.begin(9600);
  Serial.print("What, Help me");
  pinMode(buttonPin, INPUT_PULLUP);
}

void loop() {
  joystick.print("X: ", "\tY: ", "\tZ: ", 0, 100);
  int buttonState = digitalRead(buttonPin);
  if(buttonState == LOW){
    Serial.print("pressed");
  }
  Serial.println();
}

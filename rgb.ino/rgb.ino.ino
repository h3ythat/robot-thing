// *Interfacing RGB LED with Arduino 
// * Author: Osama Ahmed 

//Defining  variable and the GPIO pin on Arduino
int redPin= 5;
int greenPin = 6;
int  bluePin = 7;

void setup() {
  //Defining the pins as OUTPUT
  Serial.begin(9600);
  pinMode(redPin,  OUTPUT);              
  pinMode(greenPin, OUTPUT);
  pinMode(bluePin, OUTPUT);
}
void  loop() {
  /*setColor(255, 0, 0); // Red Color
  delay(1000);
  setColor(0,  255, 0); // Green Color
  delay(1000);
  setColor(0, 0, 255); // Blue Color
  delay(1000);
  setColor(255, 255, 255); // White Color
  delay(1000);
  setColor(170, 0, 255); // Purple Color
  delay(1000);
  setColor(127, 127,  127); // Light Blue
  delay(1000);*/
  if (Serial.available() > 0) {
    String incomingString = Serial.readStringUntil('\n');
    incomingString.trim();
    if(incomingString.startsWith("blue")){
      
      
      String sub = incomingString.substring(4);
      int pwmValue = sub.toInt();

      
      analogWrite(bluePin, pwmValue);
    }
    if(incomingString.startsWith("red")){
      
      
      String sub = incomingString.substring(3);
      int pwmValue = sub.toInt();

      
      analogWrite(redPin, pwmValue);
    }
     
     if(incomingString.startsWith("green")){
      
      
      String sub = incomingString.substring(5);
      int pwmValue = sub.toInt();

      
      analogWrite(greenPin, pwmValue);
    }
  }
}
void setColor(int redValue, int greenValue,  int blueValue) {
  analogWrite(redPin, redValue);
  Serial.println(redValue);
  analogWrite(greenPin,  greenValue);
  analogWrite(bluePin, blueValue);
}

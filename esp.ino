#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
#include <WiFi.h>
#include <AsyncTCP.h>
#include <ESPAsyncWebServer.h>

#define SCREEN_WIDTH 128  
#define SCREEN_HEIGHT 64  

Adafruit_SSD1306 display(SCREEN_WIDTH, SCREEN_HEIGHT, &Wire, -1);

const char *ssid = "ESP32_AP";
const char *password = "12345678";
AsyncWebServer server(80);

// Set Static IP (192.168.1.1)
IPAddress local_IP(192, 168, 1, 1);
IPAddress gateway(192, 168, 1, 1);
IPAddress subnet(255, 255, 255, 0);

// Variables for scrolling text
String currentMessage = "";
bool scrolling = false;

void displayText(String text) {
    display.clearDisplay();
    display.setTextSize(1);
    display.setTextColor(WHITE);

    int16_t x1, y1;
    uint16_t textWidth, textHeight;
    display.getTextBounds(text, 0, 0, &x1, &y1, &textWidth, &textHeight);

    int xPos = (SCREEN_WIDTH - textWidth) / 2;
    int yPos = (SCREEN_HEIGHT - textHeight) / 2;

    if (textWidth > SCREEN_WIDTH) {
        scrolling = true;
        currentMessage = text;
    } else {
        scrolling = false;
        display.setCursor(xPos, yPos);
        display.println(text);
        display.display();
    }
}

void scrollText() {
    if (!scrolling) return;

    int16_t x = SCREEN_WIDTH;
    int y = (SCREEN_HEIGHT - 8) / 2;  // Adjust for single-line text

    while (x + (currentMessage.length() * 6) > 0) {
        display.clearDisplay();
        display.setCursor(x, y);
        display.println(currentMessage);
        display.display();
        x -= 2;  // Adjust speed by changing step size
        delay(50);
    }

    display.clearDisplay();
    display.display();
}

void handleRequest(AsyncWebServerRequest *request) {
    if (request->hasParam("message")) {
        String message = request->getParam("message")->value();
        Serial.println("Received: " + message);

        if (message == "CALL_NOTIFICATION") {
            displayText("CALLING...");
        } else {
            displayText(message);
        }

        request->send(200, "text/plain", "Message received");
    } else {
        request->send(400, "text/plain", "No message received");
    }
}

void setup() {
    Serial.begin(115200);
    Serial.println("Serial monitor initialized");

    if (!display.begin(SSD1306_SWITCHCAPVCC, 0x3C)) {
        Serial.println("SSD1306 allocation failed");
        for (;;);
    }

    display.clearDisplay();
    display.setTextSize(1);
    display.setTextColor(WHITE);
    display.setCursor(10, 10);
    display.println("Waiting for text...");
    display.display();

    WiFi.softAP(ssid, password);
    WiFi.softAPConfig(local_IP, gateway, subnet);

    Serial.println("SoftAP Started");
    Serial.print("Connect to 'ESP32_AP' and visit http://");
    Serial.println(local_IP);

    server.on("/", HTTP_GET, handleRequest);
    server.begin();
    Serial.println("Web server started");
}

void loop() {
    scrollText();
}

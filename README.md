# TP-Genie-Logiciel

## Collecte des données d'une station météo avec MySQL

Un capteur ne se connecte pas directement à MySQL. Un microcontrôleur (ESP32 ou Arduino) transmet ses mesures en HTTP à un serveur Python, qui les enregistre dans la base.

### Base de données

```sql
CREATE DATABASE station_meteo;
USE station_meteo;

CREATE TABLE mesure (
  id INT AUTO_INCREMENT PRIMARY KEY,
  date_heure DATETIME DEFAULT CURRENT_TIMESTAMP,
  temperature FLOAT NOT NULL,
  vitesse_vent FLOAT NOT NULL
);
```

### Serveur Python

Prérequis : `pip install flask mysql-connector-python`

```python
from flask import Flask, request
import mysql.connector

app = Flask(__name__)

@app.route('/api/mesure', methods=['POST'])
def recevoir_mesure():
    data = request.json
    temp = data.get('temperature')
    vent = data.get('vitesse_vent')

    db = mysql.connector.connect(
        host="localhost", user="root", password="", database="station_meteo"
    )
    cursor = db.cursor()
    cursor.execute(
        "INSERT INTO mesure (temperature, vitesse_vent) VALUES (%s, %s)",
        (temp, vent)
    )
    db.commit()
    cursor.close()
    db.close()
    return {"status": "ok"}, 201

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
```

### Envoi depuis un ESP32

Remplacez les identifiants Wi-Fi et l'adresse IP par les vôtres. Remplacez également les lectures fictives par celles des capteurs utilisés.

```cpp
#include <WiFi.h>
#include <HTTPClient.h>

const char* ssid = "VOTRE_WIFI";
const char* password = "VOTRE_MOT_DE_PASSE";
const char* serverUrl = "http://IP_DE_VOTRE_PC:5000/api/mesure";

void setup() {
  Serial.begin(115200);
  WiFi.begin(ssid, password);
  while (WiFi.status() != WL_CONNECTED) { delay(1000); }
}

void loop() {
  float temperature = 25.5;
  float vitesse_vent = 12.3;

  if (WiFi.status() == WL_CONNECTED) {
    HTTPClient http;
    http.begin(serverUrl);
    http.addHeader("Content-Type", "application/json");
    String json = "{\"temperature\":" + String(temperature)
                + ",\"vitesse_vent\":" + String(vitesse_vent) + "}";
    http.POST(json);
    http.end();
  }

  delay(60000);
}
```

Flux : capteurs → ESP32 (Wi-Fi/JSON) → serveur Python (HTTP POST) → MySQL.
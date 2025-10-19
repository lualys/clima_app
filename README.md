#  Clima App — Previsão do Tempo com Flutter

![Flutter](https://img.shields.io/badge/Flutter-3.24.3-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.5.3-blue?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-lightgrey)
![Build](https://img.shields.io/badge/Build-Passing-brightgreen)
![WeatherAPI](https://img.shields.io/badge/API-WeatherAPI-orange)

---

## 🎥 Demonstração

📺 Veja o app em funcionamento no YouTube:  
👉 [**Assista ao vídeo aqui**](https://youtube.com/shorts/3Kzc78_E2Rw?feature=share)

---

# Funcionalidades

- 🌡️ Mostra temperatura atual e sensação térmica  
- 🌤️ Exibe condição do tempo e ícone (sol, chuva, nublado, etc.)  
- 📍 Detecta automaticamente a cidade atual e permite pesquisar outras  
- 📅 Exibe previsão para os **próximos 6 dias**  
- 🕐 Mostra previsão **hora a hora**  
- 📊 Inclui **gráfico de variação de temperatura** (máxima e mínima)  
- 🌙 Suporte a **tema claro e escuro**  
- 🧭 Interface adaptável (DevicePreview ativo no modo debug)  

---

# Tecnologias Utilizadas

| Categoria | Tecnologias |
|------------|-------------|
| **Frontend** | Flutter (Dart) |
| **Gerência de Estado** | Provider |
| **API Meteorológica** | WeatherAPI |
| **Visualização Gráfica** | fl_chart |
| **Design Responsivo** | DevicePreview |
| **Linguagem Nativa Android** | Kotlin 2.0.21+ |
| **Gradle** | 8.4+ |
| **SDK Android** | 34+ |

---

## ⚙️ Como Executar o Projeto

### 1️⃣ Clone o repositório
```bash
git clone https://github.com/seuusuario/clima_app.git
cd clima_app
````

### 2️⃣ Instale as dependências

```bash
flutter pub get
```

### 3️⃣ Execute o app

```bash
flutter run
```

---

## 🔑 Configuração da API

Para buscar os dados do clima, edite o arquivo:

```
lib/services/weather_api_service.dart
```

E insira sua chave da [WeatherAPI](https://www.weatherapi.com/):

```dart
const String apiKey = 'SUA_CHAVE_AQUI';
```

---

## 🧭 Estrutura do Projeto

```
lib/
├── main.dart
├── models/
│   ├── forecast_day.dart
│   └── forecast_hour.dart
├── providers/
│   └── weather_provider.dart
├── screens/
│   ├── splash_screen.dart
│   ├── home_screen.dart
│   └── detail_screen.dart
├── services/
│   └── weather_api_service.dart
└── widgets/
    ├── forecast_tile.dart
    └── error_retry.dart
```


## 📈 Gráfico de Temperatura

O app exibe um gráfico de linha interativo para os **próximos 6 dias**, destacando:

* 🔴 Temperatura **máxima**
* 🔵 Temperatura **mínima**

Gerado com o pacote [`fl_chart`](https://pub.dev/packages/fl_chart).

---

## 🧑‍💻 Desenvolvido por

**Lua Figueiredo**
💻 Feito com **Flutter**, ☕ café e muita **paciência com Gradle** 😅
📍 Brasil 🇧🇷

---

## 📜 Licença

Este projeto é licenciado sob a [MIT License](LICENSE).

---

## ⭐ Contribuição

Quer contribuir?

* Faça um fork 🍴
* Crie uma branch: `git checkout -b feature/nome-da-sua-feature`
* Envie um PR 🚀


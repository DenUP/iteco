# 🏗️ ITECO Store App

**ITЭКО Store App** — демонстрационное Flutter-приложение, разработанное в рамках тестового задания.  
Приложение реализует архитектуру **MVVM + Clean Architecture** и показывает:
- Splash-экран и Onboarding с контентом о компании **ИТЕКО**;
- Бесконечную ленту товаров из [FakeStoreAPI](https://fakestoreapi.com/);
- Кэширование изображений, pull-to-refresh и подгрузку данных;
- Раздел «О компании» с корпоративной информацией.

---

## 🧠 Технологии и архитектура

- **Flutter** (Dart)
- **Dio** — работа с API  
- **Provider** — управление состоянием (MVVM)
- **json_serializable** — парсинг моделей
- **cached_network_image** — кэш изображений  
- **shared_preferences** — сохранение флага онбординга  
- Архитектура: *Core → Data → Domain → Presentation*

---

## 📱 Скриншоты

| Splash | Onboarding | Feed |
|:--:|:--:|:--:|
| ![Splash](assets/screenshots/splash.png) | ![Onboarding](assets/screenshots/onboarding.png) | ![Feed](assets/screenshots/feed.png) |

---

## ⚙️ Инструкция по сборке и запуску

1. **Клонировать репозиторий:**
   ```bash
   git clone https://github.com/DenUP/iteco

2. **Установить зависимости:**
    ```bash
   flutter pub get

3. **Сгенерировать JSON-сериализацию:**
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
4. **Запустить на эмуляторе или устройстве:**
    ```bash
     flutter run
   

# Delivery iOS

Внутреннее iOS-приложение сервиса доставки: клиенты, адреса, заказы, отмены и
статистика. Интерфейс на UIKit, без Storyboard.

Сейчас проект находится на стадии каркаса и дизайн-системы: собраны палитра,
шрифты, кнопки, фильтр-пилюли и набор иконок. Сетевой слой и экраны продукта
будут добавляться поверх этой базы.

## Требования

- Xcode 26 или новее
- iOS 26.5 (текущий deployment target проекта)
- Swift 5

## Запуск

1. Откройте `Delivery.xcodeproj`.
2. Выберите схему `Delivery`.
3. Выберите симулятор iPhone и запустите приложение (`⌘R`).

## Структура

```text
Delivery/
├── App/              AppDelegate, SceneDelegate, Info.plist, AppIcon
├── Core/
│   ├── Style/        UIColor, UIFont, UIImage
│   └── View/         CustomButton, ItemView
├── Resources/
│   ├── Fonts/        локальные лицензированные шрифты
│   └── Media.xcassets/ иконки
└── ViewController.swift
```

## Иконки

Все иконки лежат в `Delivery/Resources/Media.xcassets`. Xcode автоматически
генерирует для них свойства `UIImage`:

```swift
UIImage.homeIcon
UIImage.searchIcon
UIImage.trashIcon
```

## Шрифты

В макетах используется Inter, но текущая реализация дизайн-системы подготовлена
под TTHoves. Файлы TTHoves не входят в публичный репозиторий, потому что это
коммерческий шрифт. Инструкция по локальному подключению:

[`Delivery/Resources/Fonts/README.md`](Delivery/Resources/Fonts/README.md)

Если шрифт не добавлен, `UIFont`-обёртки автоматически откатываются на системный
SF Pro, поэтому проект собирается и запускается без него.

## Конфигурация и секреты

Адрес сервера — это конфигурация, а не секрет. Он лежит в
`Delivery/Resources/AppConfig.plist` и может находиться в репозитории:

```xml
<key>API_BASE_URL</key>
<string>http://192.168.129.120:8000</string>
```

API-ключ — секрет. Он лежит в `Delivery/Resources/Secrets.plist`, который
добавлен в `.gitignore` и не должен попадать в публичный репозиторий:

```xml
<key>API_KEY</key>
<string>ваш-ключ</string>
```

Шаблон лежит в [`Secrets.example.plist`](Secrets.example.plist) в корне проекта.
Скопируйте его в `Delivery/Resources/Secrets.plist` и заполните `API_KEY`.

Код читает значения через:

```swift
AppConfig.apiBaseURL   // AppConfig.plist
AppSecrets.apiKey      // Secrets.plist
```

Если `Secrets.plist` отсутствует, приложение собирается, а `AppSecrets.apiKey`
возвращает `nil`.

## Следующие шаги

- сетевой слой `APIClient` и конфигурация окружений;
- вход по нику через `POST /authors/resolve`;
- таб-бар: Главная, Клиенты, Заказы, Статистика;
- экраны клиентов и заказов;
- тесты и CI.

## Backend

Спецификация и API находятся в отдельном приватном репозитории `delivery-api`.

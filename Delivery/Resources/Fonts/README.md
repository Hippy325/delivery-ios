# TTHoves

Для работы приложения нужны лицензированные файлы шрифта TTHoves:

- `TTHoves-Regular.ttf`
- `TTHoves-Medium.ttf`
- `TTHoves-DemiBold.ttf`

Они **не включены** в публичный репозиторий, так как TT Hoves является
коммерческим шрифтом и его нельзя свободно распространять.

## Как подключить локально

1. Приобретите/получите лицензированные файлы шрифта.
2. Положите их в эту папку:

   ```text
   Delivery/Resources/Fonts/
   ```

3. Убедитесь, что файлы входят в target приложения.
4. Проверьте записи в `Info.plist`:

   ```xml
   <key>UIAppFonts</key>
   <array>
       <string>TTHoves-Regular.ttf</string>
       <string>TTHoves-Medium.ttf</string>
       <string>TTHoves-DemiBold.ttf</string>
   </array>
   ```

5. Проверьте имена шрифтов в консоли:

   ```swift
   UIFont.familyNames
       .filter { $0.localizedCaseInsensitiveContains("Hoves") }
       .forEach { print($0, UIFont.fontNames(forFamilyName: $0)) }
   ```

Если файлов нет, приложение использует системный SF Pro с соответствующим
начертанием — это заложено в `UIFont`-расширении.

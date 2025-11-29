# password_manager

Личный менеджер паролей на Flutter.

Кратко
- Кроссплатформенное Flutter-приложение (Android / iOS / Web / Windows / macOS / Linux).
- Хранение данных локально с помощью Hive (`hive`, `hive_flutter`).
- DI через `get_it`, состояние — `flutter_bloc`.
- Логирование и отладка через `talker` пакеты.
- Поддержка .env для приватных ключей (`flutter_dotenv`).

Структура репозитория (важные папки)
- `lib/` — исходный код приложения
  - `src/config/` — конфигурация (DI, маршруты, тема)
  - `src/data/` — модели, репозитории, локальная БД
  - `src/domain/` — сущности и интерфейсы
  - `src/ui/` — UI-страницы и виджеты
- `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` — платформенные проекты

Ключевые зависимости
- `hive`, `hive_flutter`, `hive_generator` — локальная сериализация и хранение
- `get_it` — DI
- `flutter_bloc` — управление состоянием
- `flutter_dotenv` — загрузка приватных переменных окружения
- `encrypt` — криптография (в проекте подключена)
- `talker_*` — логирование и дебаг

Особенности реализации
- Пароли и профиль хранятся в Hive (см. `PasswordModel`, `ProfileModel`).
- Hive box-коллекция открывается при старте приложения (в `lib/main.dart`).
- DI через `ServiceLocator` в `lib/src/config/get_it/get_it.dart`.

Требования
- Flutter SDK (рекомендуется актуальная стабильная версия)
- Dart SDK (при установке Flutter уже включён)

Быстрый старт (локальная разработка)
1. Клонируйте репозиторий и перейдите в папку проекта:
	```powershell
	git clone <repo_url>
	cd password_manager
	```
2. Установите зависимости:
	```powershell
	flutter pub get
	```
3. Сгенерируйте код для Hive адаптеров (build_runner):
	```powershell
	flutter pub run build_runner build --delete-conflicting-outputs
	```
4. Создайте `.env` файл в корне проекта и добавьте необходимые переменные (пример):
	```env
	ENCRYPTORKEY=your_base64_key_or_secret
	IVLENGTH=16
	```
	- Проект ожидает переменные `ENCRYPTORKEY` и `IVLENGTH` согласно `lib/src/constants/constants.dart`.
5. Запустите приложение на эмуляторе/устройстве:
	```powershell
	flutter run
	```

Важно — пути хранения Hive
- Hive создаёт файлы в директории, переданной при инициализации. В этой ветке приложение инициализирует Hive через `Hive.initFlutter(appDir.path)` в `lib/main.dart`, где `appDir` получен из `path_provider` (`getApplicationDirectory()`). Это предотвращает ошибки типа `FileSystemException: Read-only file system`, когда текущая рабочая директория недоступна для записи (контейнеры, некоторые среды).

Рекомендации по отладке
- Если при старте возникает `FileSystemException` с попыткой создания файлов в `./`, проверьте, что в `main.dart` происходит инициализация Hive с корректным writable-путём и что приложение имеет права записи в эту директорию.
- Для быстрой проверки добавьте в `main()` вывод пути:
  ```dart
  print('Hive storage path: ${appDir.path}');
  ```

CI / сборка
- Для CI рекомендуется выполнять `flutter pub get` и `flutter pub run build_runner build --delete-conflicting-outputs` перед сборкой.

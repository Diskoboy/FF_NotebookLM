# План портирования Add to NotebookLM на Firefox

## Текущее состояние

- **Manifest V3**, service worker в `background.js`
- API: везде используется `chrome.*` (storage, tabs, runtime, scripting, contextMenus)
- Файлы: `manifest.json`, `background.js`, `popup/`, `content/`, `app/`, `lib/`

---

## Шаг 1. Манифест для Firefox

**Файл:** `manifest.json`

- Добавить блок **`browser_specific_settings`** для Firefox:
  ```json
  "browser_specific_settings": {
    "gecko": {
      "id": "add-to-notebooklm@yourdomain",
      "strict_min_version": "109.0"
    }
  }
  ```
  (id — уникальный идентификатор расширения; 109 — поддержка MV3 в Firefox.)

- Проверить **`content_security_policy`**: в Firefox для extension_pages те же ограничения допустимы (`script-src 'self'` и т.д.) — менять не обязательно.

- **`web_accessible_resources`**: в MV3 Firefox поддерживает формат с `resources` и `matches` — оставить как есть.

**Итог:** один `manifest.json` с добавленным `browser_specific_settings` подходит и для Chrome, и для Firefox.

---

## Шаг 2. Совместимость API (chrome vs browser)

В Firefox в расширениях работает и **`chrome.*`**, и **`browser.*`**. Менять все вызовы на `browser` не обязательно.

- Если оставить **только Chrome** в разработке: достаточно шага 1, после него расширение должно грузиться в Firefox.
- Если нужна **явная поддержка Firefox** в коде: в начале скриптов можно подставить полифилл:
  ```js
  const browser = typeof chrome !== 'undefined' ? chrome : browser;
  ```
  и дальше использовать `browser.*`, либо оставить `chrome.*` — оба варианта работают в Firefox.

**Рекомендация:** на первом этапе порта ничего не менять, только манифест. При появлении ошибок — заменить конкретные вызовы или ввести полифилл.

---

## Шаг 3. Проверка разрешений (permissions)

Текущие разрешения:

- `tabs`, `storage`, `activeTab`, `scripting`, `contextMenus` — все поддерживаются в Firefox.
- `host_permissions`: `https://notebooklm.google.com/*`, `https://www.youtube.com/*`, `https://accounts.google.com/*` — работают в Firefox.

Ничего менять не нужно.

---

## Шаг 4. Service worker (background.js)

- **`importScripts()`** в service worker поддерживается в Firefox.
- События **`chrome.runtime.onInstalled`**, **`chrome.runtime.onMessage`**, **`chrome.contextMenus`** — поддерживаются.
- **`chrome.scripting.executeScript`** — поддерживается в Firefox.

Проверить при тестах: нет ли отличий в порядке инициализации или в том, как Firefox перезапускает worker при неактивности.

---

## Шаг 5. Storage

- **`chrome.storage.sync`** и **`chrome.storage.local`** в Firefox работают (в т.ч. в MV3).
- Лимиты и квоты могут отличаться — при большом объёме данных проверять в Firefox отдельно.

Изменений в коде не требуется.

---

## Шаг 6. Контент-скрипт (content/notebooklm.js)

- **`chrome.storage.sync.get`** и **`chrome.runtime.sendMessage`** в content script в Firefox поддерживаются.
- **`chrome.storage.onChanged`** — поддерживается.

Дополнительных правок не планируется, только проверка вручную на странице NotebookLM.

---

## Шаг 7. Popup и app (popup.js, app.js)

- **`chrome.tabs`**, **`chrome.runtime.getURL`**, **`chrome.storage`**, **`chrome.scripting.executeScript`** — все есть в Firefox.
- Открытие вкладок через **`chrome.tabs.create`** — без изменений.

Проверить сценарии: выбор блокнота, добавление страницы, массовый импорт, настройки.

---

## Шаг 8. Локализация и ресурсы

- **`_locales`** и **`__MSG_*__`** в manifest поддерживаются Firefox.
- **`default_locale`** — поддерживается.
- Иконки в **`icons/`** и **`web_accessible_resources`** — без изменений.

---

## Шаг 9. Сборка и проверка в Firefox

1. Открыть **`about:debugging`** → «Этот Firefox» → «Загрузить временное дополнение…».
2. Выбрать папку **FF_NotebookLM** (с обновлённым `manifest.json`).
3. Проверить:
   - открытие popup;
   - добавление текущей страницы в NotebookLM;
   - импорт с YouTube (видео/плейлист);
   - массовый импорт ссылок и вкладок (app);
   - массовое удаление источников на notebooklm.google.com;
   - настройки и смена аккаунта/языка/темы.
4. При ошибках — смотреть **Консоль разработчика** (фоновый скрипт) и консоль popup/страницы.

---

## Шаг 10. Публикация на addons.mozilla.org (опционально)

- Создать аккаунт на [addons.mozilla.org](https://addons.mozilla.org).
- Собрать расширение в **ZIP** (все файлы из папки, без `.git`).
- Загрузить через «Submit a New Add-on», пройти проверку (политики и ревью).
- Указать **id** из `browser_specific_settings.gecko.id` — он будет закреплён за расширением.

---

## Краткий чеклист

| Шаг | Действие | Файлы |
|-----|----------|--------|
| 1 | Добавить `browser_specific_settings` в манифест | `manifest.json` |
| 2 | (Опционально) Полифилл или замена на `browser.*` | — |
| 3–8 | Проверить разрешения и API — правок не требуется | — |
| 9 | Загрузить как временное расширение и протестировать | вся папка |
| 10 | При желании — публикация в AMO | ZIP-сборка |

---

## Итог

Минимальный порт: **только правка `manifest.json`** (добавить `browser_specific_settings`). Остальной код без изменений должен работать в Firefox. Дальше — тестирование и при необходимости точечные правки по логам ошибок.

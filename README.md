# Add to NotebookLM (Firefox)

**Firefox-порт** расширения [Add to NotebookLM](https://github.com/AndyShaman/add_to_NotebookLM) (Chrome) от [Andy Shaman](https://github.com/AndyShaman). Импорт YouTube-видео, плейлистов, каналов, веб-страниц и комментариев в Google NotebookLM.

---

## Что это

Это **порт для Firefox** оригинального Chrome-расширения **Add to NotebookLM**. Функциональность та же: добавление текущей страницы, импорт YouTube (видео, плейлист, канал), массовый импорт ссылок и вкладок, массовое удаление источников в блокноте, несколько аккаунтов Google, русский и английский интерфейс.

- **Оригинал (Chrome):** [github.com/AndyShaman/add_to_NotebookLM](https://github.com/AndyShaman/add_to_NotebookLM)  
- **Этот репозиторий:** порт для Firefox (тот же код + манифест и сборка под Firefox).

---

## Возможности

- Добавление текущей страницы одним кликом
- Импорт YouTube: видео, плейлисты, каналы
- Массовый импорт ссылок и открытых вкладок
- Массовое удаление источников в NotebookLM
- Несколько аккаунтов Google
- Русский и английский интерфейс

---

## Установка

Распространяется **подписанный XPI** — его можно ставить в обычном Firefox без настроек и без Developer Edition.

### Firefox (подписанный XPI — для всех)

1. Скачайте подписанный XPI из раздела **[Releases](https://github.com/YOUR_USERNAME/FF_NotebookLM/releases)** (файл может называться `add-to-notebooklm.xpi` или `e3ca67258f2943cbb9f5-1.1.0.xpi`).
2. Откройте **«Дополнения и темы»** (меню Firefox или `about:addons`).
3. Справа нажмите **шестерёнку** → **«Установить дополнение из файла…»**.
4. Выберите скачанный **`add-to-notebooklm.xpi`**.

Готово: дополнение установлено и будет обновляться. Никаких настроек `about:config` не нужно.

**Другие варианты** (временная установка, сборка своего XPI, Chrome): [INSTALL.md](INSTALL.md).

### Chrome (оригинал)

Тот же код подходит и для Chrome: откройте `chrome://extensions/`, включите «Режим разработчика», нажмите «Загрузить распакованное расширение» и выберите папку с репозиторием.

---

## Сборка XPI (Firefox)

В корне репозитория выполните:

```powershell
.\build-xpi.ps1
```

Файл **`add-to-notebooklm.xpi`** появится в родительской папке. Его можно устанавливать в Firefox или загружать на addons.mozilla.org.

---

## Перед публикацией своего форка

В **`app/app.html`** в блоке «О расширении» ссылка «Firefox port (this repo)» ведёт на `https://github.com/YOUR_USERNAME/FF_NotebookLM`. Замените **`YOUR_USERNAME`** на свой логин GitHub (или полный URL своего репозитория).

---

## Лицензия

MIT. Оригинал: [AndyShaman/add_to_NotebookLM](https://github.com/AndyShaman/add_to_NotebookLM). Этот порт можно свободно использовать, изменять и распространять с сохранением копирайта и лицензии (см. [LICENSE](LICENSE)).

---

# Add to NotebookLM (Firefox) — English

**Firefox port** of the [Add to NotebookLM](https://github.com/AndyShaman/add_to_NotebookLM) Chrome extension by [Andy Shaman](https://github.com/AndyShaman). Import YouTube videos, playlists, channels, web pages and comments into Google NotebookLM.

## What this is

This is a **Firefox port** of the original Chrome extension **Add to NotebookLM**. Same features: add current page, import from YouTube (video, playlist, channel), bulk import links and tabs, bulk delete sources in notebooks, multiple Google accounts, English and Russian UI.

- **Original (Chrome):** [github.com/AndyShaman/add_to_NotebookLM](https://github.com/AndyShaman/add_to_NotebookLM)  
- **This repo:** Firefox port (same code + manifest and build for Firefox).

## Features

- Add current page with one click
- Import YouTube: video, playlists, channels
- Bulk import links and open tabs
- Bulk delete sources in NotebookLM
- Multiple Google accounts
- English and Russian interface

## Installation

We distribute a **signed XPI** — you can install it in regular Firefox with no extra settings and without Developer Edition.

### Firefox (signed XPI — for everyone)

1. Download the signed XPI from **[Releases](https://github.com/YOUR_USERNAME/FF_NotebookLM/releases)** (file may be named `add-to-notebooklm.xpi` or `e3ca67258f2943cbb9f5-1.1.0.xpi`).
2. Open **Add-ons** (Firefox menu or `about:addons`).
3. Click the **gear icon** → **Install Add-on From File…**.
4. Select the downloaded **`add-to-notebooklm.xpi`**.

Done: the add-on is installed and will receive updates. No `about:config` changes needed.

**Other options** (temporary install, building your own XPI, Chrome): [INSTALL.md](INSTALL.md).

### Chrome (original)

The same code works in Chrome: open `chrome://extensions/`, enable Developer mode, Load unpacked, and select the repo folder.

## Building the XPI

From the repo root:

```powershell
.\build-xpi.ps1
```

**`add-to-notebooklm.xpi`** will be created in the parent directory. Use it to install in Firefox or upload to addons.mozilla.org.

## Before publishing your fork

In **`app/app.html`**, the “Firefox port (this repo)” link points to `https://github.com/YOUR_USERNAME/FF_NotebookLM`. Replace **`YOUR_USERNAME`** with your GitHub username (or the full URL of your repo).

## License

MIT. Original: [AndyShaman/add_to_NotebookLM](https://github.com/AndyShaman/add_to_NotebookLM). This port may be used, modified and distributed under the same terms; see [LICENSE](LICENSE).

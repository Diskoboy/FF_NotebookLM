# Установка Add to NotebookLM в Firefox / Installation in Firefox

## Установка подписанного XPI (для пользователей)

Мы распространяем **подписанный** XPI. Его можно ставить в обычном Firefox без Developer Edition и без смены настроек.

1. Скачайте подписанный **`add-to-notebooklm.xpi`** из **[Releases](https://github.com/Diskoboy/FF_NotebookLM/releases)** или из корня репо: [add-to-notebooklm.xpi](https://github.com/Diskoboy/FF_NotebookLM/raw/main/add-to-notebooklm.xpi).
2. Откройте **Дополнения и темы** (`about:addons`).
3. Шестерёнка → **«Установить дополнение из файла…»** → выберите скачанный XPI.

Дополнение установится постоянно и будет обновляться.

---

## Временная установка (любой Firefox, без подписи)

1. Откройте **`about:debugging`** в адресной строке.
2. Слева выберите **«Этот Firefox»** (This Firefox).
3. Нажмите **«Загрузить временное дополнение…»** (Load Temporary Add-on…).
4. Укажите **`manifest.json`** из папки расширения или собранный файл **`add-to-notebooklm.xpi`**.

Дополнение будет работать до закрытия Firefox. При следующем запуске его нужно загрузить снова.

---

## Постоянная установка неподписанного XPI (для разработки)

В обычном Firefox (Release) установка неподписанных дополнений через «Установить из файла» по умолчанию заблокирована. Варианты:

### Вариант А — Firefox Developer Edition или Nightly

1. Установите [Developer Edition](https://www.mozilla.org/firefox/developer/) или [Nightly](https://www.mozilla.org/firefox/channel/desktop/).
2. Откройте **`about:config`**, найдите **`xpinstall.signatures.required`**, установите значение **`false`**.
3. Откройте **`about:addons`** → шестерёнка → **«Установить дополнение из файла…»** → выберите **`add-to-notebooklm.xpi`**.

Дополнение установится постоянно.

### Вариант Б — Временная загрузка (любой Firefox)

Используйте **`about:debugging`** → «Загрузить временное дополнение» и каждый раз при запуске Firefox загружайте `manifest.json` или XPI. Постоянно не ставится, но не нужен другой браузер.

### Вариант В — Подписать дополнение (для распространения)

1. Зарегистрируйтесь на [addons.mozilla.org](https://addons.mozilla.org).
2. [addons.mozilla.org/developers](https://addons.mozilla.org/developers) → **Submit a New Add-on** → загрузите **`add-to-notebooklm.xpi`**.
3. Выберите **Unlisted** (не публиковать в каталоге), пройдите проверку и получите подписанный XPI.
4. Раздавайте этот подписанный XPI пользователям — они смогут установить его в обычном Firefox через «Установить дополнение из файла» без каких-либо дополнительных настроек.

---

## Сборка XPI

В папке расширения выполните:

```powershell
.\build-xpi.ps1
```

Файл **`add-to-notebooklm.xpi`** будет создан в родительской папке. Пути внутри архива используют прямые слэши (совместимость с валидатором и установкой в Firefox).

---

## Публикация в каталог Firefox (AMO)

1. Соберите XPI (`.\build-xpi.ps1`).
2. На [addons.mozilla.org/developers](https://addons.mozilla.org/developers) загрузите XPI, заполните описание и категорию.
3. Укажите, что это порт с ссылкой на оригинал: [AndyShaman/add_to_NotebookLM](https://github.com/AndyShaman/add_to_NotebookLM).
4. Дождитесь ревью; после одобрения дополнение можно опубликовать (Listed или оставить Unlisted).

---

**English (signed XPI):** Download the signed `add-to-notebooklm.xpi` from Releases, open Add-ons → gear → Install Add-on From File → select the file. No about:config or Developer Edition needed. Other options: temporary via about:debugging; unsigned permanent install via Developer Edition/Nightly; build XPI with `.\build-xpi.ps1`.

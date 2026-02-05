# Как залить проект на GitHub

## 1. Создать репозиторий на GitHub

1. Зайдите на [github.com](https://github.com), войдите в аккаунт.
2. **New repository** (или «Создать репозиторий»).
3. Имя, например: **FF_NotebookLM** (или add-to-notebooklm-firefox).
4. **Public**, без README (у нас уже есть файлы). Создать.

## 2. Подключить свой репо и отправить код

В папке проекта (**FF_NotebookLM**) выполните (подставьте **ВАШ_ЛОГИН**):

```powershell
cd "f:\Temp\cursor\FF_NotebookLM"

# Заменить origin на ваш репозиторий
git remote set-url origin https://github.com/ВАШ_ЛОГИН/FF_NotebookLM.git

# Добавить все файлы, закоммитить, отправить
git add .
git add "КАК_УСТАНОВИТЬ_В_FIREFOX.md"
git status
git commit -m "Firefox port: manifest, docs, build script, locales"
git push -u origin main
```

Если Git спросит логин/пароль — используйте [Personal Access Token](https://github.com/settings/tokens) вместо пароля (или SSH, если настроен).

## 3. Выложить подписанный XPI в Releases

1. На странице репозитория на GitHub: **Releases** → **Create a new release**.
2. **Tag:** `v1.1.0` (создать новый тег).
3. **Release title:** например `v1.1.0 — Firefox port`.
4. В описание можно вставить краткий текст из README (установка, ссылка на оригинал).
5. В блок **Attach binaries** перетащите файл **`e3ca67258f2943cbb9f5-1.1.0.xpi`** (ваш подписанный XPI).
6. **Publish release**.

После этого в README замените **YOUR_USERNAME** на ваш логин GitHub (поиск по проекту: «YOUR_USERNAME»), чтобы ссылки на Releases вели в ваш репо.

Готово: код на GitHub, подписанный XPI в Releases, пользователи могут качать и ставить в Firefox.

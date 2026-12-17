# Intuitive UI

Скіл для Claude Code і Codex на основі дизайну Walk Back. Допомагає прибрати зайві пояснення, зробити дії помітними й визначити, коли потрібна окрема сторінка.

## Встановлення

Потрібні Git, GitHub CLI з доступом до приватного репозиторію та POSIX shell. Для першого входу виконай `gh auth login`.

```sh
gh repo clone dmytsuu/intuitive-ui
cd intuitive-ui
sh install.sh both
```

Для одного інструмента виконай `sh install.sh claude` або `sh install.sh codex` замість останньої команди.

Відкрий нову сесію та спробуй один із запитів.

**Claude Code**

```text
/intuitive-ui Спрости екран вибору цілі. Як показати, що обидва стовпці можна прокручувати?
```

**Codex**

```text
$intuitive-ui Переглянь цей флоу. Які сторінки варто об’єднати, а які залишити окремо?
```

## Що встановлюється

Скрипт копіює [скіл](skills/intuitive-ui/SKILL.md) для всіх проєктів користувача. Клон після встановлення можна перемістити.

- [Claude Code](https://code.claude.com/docs/en/skills) — `~/.claude/skills/intuitive-ui` або каталог у `CLAUDE_CONFIG_DIR/skills`.
- [Codex](https://developers.openai.com/codex/skills/) — `~/.agents/skills/intuitive-ui`. Якщо скіл уже є в `$CODEX_HOME/skills` (типово `~/.codex/skills`), скрипт перевіряє його там, щоб уникнути дубля.

Повторний запуск пропускає однакові копії. Якщо файли відрізняються, скрипт залишає їх без змін. Для оновлення виконай `git pull --ff-only`, порівняй зміни, перемісти попередню копію за межі каталогів скілів і повтори встановлення.

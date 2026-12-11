#!/bin/bash
# Установка навыков AIRL. Запуск: bash install.sh
set -e

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills"

mkdir -p "$DEST"
# Каждый навык ставится заново целиком: старая папка удаляется, чтобы в ней не остались
# файлы прежней версии или одноимённого навыка из другого набора.
for dir in "$SRC"/skills/*/; do
  name="$(basename "$dir")"
  rm -rf "${DEST:?}/$name"
  cp -R "$SRC/skills/$name" "$DEST/"
done

# До версии 2.0 проверка кода из этого набора называлась airl-code-review, как навык
# из aza9908/airl-skills. Убираем только нашу старую копию; навык airl-skills не трогаем.
OLD="$DEST/airl-code-review"
if [ -f "$OLD/SKILL.md" ] && grep -q "Проверяет готовый код на дыры" "$OLD/SKILL.md"; then
  rm -rf "$OLD"
  echo "  Старый /airl-code-review из этого набора удалён: теперь это /airl-vibe-review."
  echo "  Если вы ставили и навыки aza9908/airl-skills, запустите их install.sh ещё раз."
fi

echo ""
echo "  Готово. Установлены навыки AIRL:"
echo "    /airl-start          все три шага подряд"
echo "    /airl-design         шаг 1 — как выглядит"
echo "    /airl-architecture   шаг 2 — на чём собрать и сборка"
echo "    /airl-security       шаг 3 — можно ли показывать людям"
echo "    /airl-deploy         публикация в интернете по ссылке"
echo "    /airl-vibe-review    проверка кода — где сломается и где страшно менять"
echo ""
echo "  В конце /airl-start собирает BUSINESS-ARCHITECTURE.md для разработчика."
echo ""
echo "  Осталось два шага:"
echo "    1. В VS Code: Cmd+Shift+P -> Developer: Reload Window"
echo "    2. В панели Claude наберите /airl-start"
echo ""

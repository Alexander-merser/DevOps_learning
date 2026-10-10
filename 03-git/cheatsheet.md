# Git Cheatsheet

## Базовое
```bash
git init
git clone <url>
git status
git add -A
git commit -m "feat: add x"
git log --oneline --graph --decorate
```

## Ветки
```bash
git switch -c feature/x
git switch main
git merge feature/x
git branch -d feature/x
```

## Отмена
```bash
git restore file         # отменить изменения в файле
git restore --staged f   # убрать из staging
git reset --soft HEAD~1  # откатить коммит, оставить изменения
git reset --hard HEAD~1  # откатить коммит и изменения
git revert <sha>         # безопасный откат
```

## Rebase
```bash
git fetch origin
git rebase origin/main
git rebase -i HEAD~3
```

## Полезное
```bash
git stash push -m "wip"
git stash pop
git cherry-pick <sha>
git tag v1.0.0 && git push --tags
```

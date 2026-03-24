# Создание восходящих веток
$ git -c init.defaultBranch=Doc init
$ guix shell git grep -- /bin/sh <<-'CONT_'
## Получение дерева последнего коммита ветки main
$ git fetch --depth 1 https://github.com/github/docs.git main
# Или по хешу
# git fetch --depth 1 https://github.com/github/docs.git 974a0cc7361865e0c23f2bbd736a9eba58f47a56:
## 1. Генерируется дерево без папки content
# ls-tree выводит список, grep убирает content, mktree собирает новый объект дерева,
# FETCH_HEAD - коммит последней загрузки git fetch
NEW_ENV_TREE=$(git ls-tree FETCH_HEAD | grep -v $'\t'content$ | git mktree)

# 2. Создаётся коммит в ветке BldEnvr (без родителей, чтобы была чистая история)
ENV_COMMIT=$(echo "Среда сборки" | git commit-tree $NEW_ENV_TREE)
git update-ref refs/heads/BldEnvr $ENV_COMMIT

# 1. Извлечь SHA дерева каталога content/
DOC_TREE_SHA=$(git rev-parse FETCH_HEAD:content)

# 2. Создать коммит в ветке Doc
DOC_COMMIT=$(echo "Каталог файлов .md документации" | git commit-tree $DOC_TREE_SHA)
git update-ref refs/heads/Doc $DOC_COMMIT
CONT_

# Последующие коммиты веток
$ guix shell git grep -- /bin/sh <<-'CONT_'
# ls-tree выводится список, grep убирает content, mktree собирается новый объект дерева,
# FETCH_HEAD - коммит последней загрузки git fetch
NEW_ENV_TREE=$(git ls-tree FETCH_HEAD | grep -v $'\t'content$ | git mktree)

# 2. Создать коммит в ветке BldEnvr (без родителей, чтобы была чистая история)
ENV_COMMIT=$(echo "Среда сборки" | git commit-tree $NEW_ENV_TREE)
git update-ref refs/heads/BldEnvr $ENV_COMMIT

# 1. Извлечь SHA дерева папки content/.  FETCH_HEAD - коммит последнего git fetch
DOC_TREE_SHA=$(git rev-parse FETCH_HEAD:content)

# 2. Создать коммит в ветке Doc
DOC_COMMIT=$(echo "Каталог файлов .md документации" | git commit-tree $DOC_TREE_SHA)
git update-ref refs/heads/Doc $DOC_COMMIT
CONT_

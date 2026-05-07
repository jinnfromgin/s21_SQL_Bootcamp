#!/bin/bash

# Проверяем, передан ли аргумент (XX)
if [ $# -eq 0 ]; then
    echo "Использование: $0 <XX>"
    echo "Пример: $0 10 создаст папки от ex00 до ex10"
    exit 1
fi

# Получаем конечное число
end=$1

# Проверяем, что число положительное и двузначное
if [ "$end" -lt 0 ] || [ "$end" -gt 99 ]; then
    echo "Ошибка: число должно быть от 00 до 99"
    exit 1
fi

# Создаем папки
for i in $(seq -w 0 $end); do
    dir_name="$i"
    if [ ! -d "$dir_name" ]; then
        mkdir "ex$dir_name"
        echo "Создана папка: ex$dir_name"
    else
        echo "Папка $dir_name уже существует, пропускаем..."
    fi
done

echo "Готово!"
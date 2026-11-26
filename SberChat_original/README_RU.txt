SBERCHAT ANTARCTIC RESEARCH STATION — TEST PACKAGE
====================================================

Что внутри:
- sberchat_antarctic_station.html
  HTML/Three.js-сцена, восстановленная из ответа SberChat.
- START_SBERCHAT_ANTARCTIC_STATION.bat
  Автоматически поднимает локальный HTTP-сервер и открывает сцену.
- SOURCE_SBERCHAT_RAW.md
  Оригинальный ответ SberChat до снятия Markdown-экранирования.
- README_RU.txt
  Этот файл.

ЗАПУСК
------
1. Распакуйте ZIP в обычную папку.
2. Дважды щёлкните START_SBERCHAT_ANTARCTIC_STATION.bat.
3. BAT найдёт Python, выберет свободный локальный порт,
   дождётся сервера и откроет HTML в браузере.

ВАЖНО
-----
- Нужен доступ в Интернет: Three.js загружается с jsDelivr CDN.
- Внешних 3D-моделей/текстур проект не использует.
- Исходный Markdown SberChat сохранён отдельно без изменений.
- HTML очищен только от Markdown-экранирования вида \<, \*, \., \:, \@.

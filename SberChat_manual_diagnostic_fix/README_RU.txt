SBERCHAT ANTARCTIC STATION — FIXED PACKAGE
===========================================

Что было сломано
----------------
Исходный ответ SberChat пришёл как Markdown. В нём сохранились CSS и JavaScript,
но HTML-разметка интерфейса между <body> и <script> была потеряна/преобразована
в обычный текст.

JavaScript ожидает элементы:
fps, objs, temp, wind, link, gmf, bar.
Из-за отсутствия этих DOM-элементов переменные получали null, а animate()
падал до вызова renderer.render(), поэтому браузер показывал почти пустой фон.

Что исправлено
--------------
- Восстановлен UI-блок с ожидаемыми id.
- Восстановлена нижняя панель кнопок с data-cam:
  overview, station, lab, antenna, aurora, night, snow, tour, reset.
- Сохранён исходный очищенный, но нерабочий HTML для сравнения.
- Сам JavaScript сцены не переписывался.

Запуск
------
Дважды щёлкните START_SBERCHAT_ANTARCTIC_STATION_FIXED.bat

Нужен Интернет, потому что Three.js загружается с jsDelivr CDN.

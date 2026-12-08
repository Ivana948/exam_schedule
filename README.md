# Распоред за испити - 233167

Лабораториска вежба 1 - Мобилни информациски системи
Flutter апликација за преглед на распоред на испити

## Функционалности
- Листа од 12 испити подредени хронолошки по датум
- За секој испит: предмет, датум, време и простории (со икони)
- Различни бои за поминати (сиви) и идни (сини) испити
- Беџ најдолу со вкупниот број испити
- Детален преглед на испит со преостанато време во формат "X дена, Y часа"

## Структура
- `lib/models/exam_model.dart` - класа Exam
- `lib/widgets/exam_card.dart` - картичка за еден испит
- `lib/widgets/exam_list.dart` - листа од картички
- `lib/screens/home.dart` - почетен екран
- `lib/screens/details.dart` - детален преглед
- `lib/main.dart` - старт на апликацијата и routes

## Screenshots

![](screenshots/home1.png)
![](screenshots/home2.png)
![](screenshots/details_future.png) 
![](screenshots/details_past.png)
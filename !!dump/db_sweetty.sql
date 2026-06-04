-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Июн 05 2026 г., 00:47
-- Версия сервера: 5.7.39
-- Версия PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `practica10.1`
--

-- --------------------------------------------------------

--
-- Структура таблицы `index_page`
--

CREATE TABLE `index_page` (
  `id_element` int(11) NOT NULL,
  `alias` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `index_page`
--

INSERT INTO `index_page` (`id_element`, `alias`, `content`) VALUES
(1, 'banner', '<section class=\"banner first\">\n    <div class=\"content\">\n      <h1>ДОМАШНЯЯ КОНДИТЕРСКАЯ</h1>\n      <h2>СДЕЛАНО С ЛЮБОВЬЮ...</h2>\n    </div>\n  </section>'),
(2, 'advantages', '<section class=\"advantages\">\r\n    <div class=\"content\">\r\n      <div class=\"advantage\">\r\n        <img src=\"assets/img/icons/icon_1.png\" alt=\"Натуральные продукты\">\r\n        <p> Только<br> натуральные продукты </p>\r\n      </div>\r\n      <div class=\"advantage\">\r\n        <img src=\"assets/img/icons/icon_2.png\" alt=\"Без консервантов\">\r\n        <p> Без консервантов,<br> срок хранения 48 часов </p>\r\n      </div>\r\n      <div class=\"advantage\">\r\n        <img src=\"assets/img/icons/icon_3.png\" alt=\"Индивидуальный дизайн\">\r\n        <p> Индивидуальный дизайн </p>\r\n      </div>\r\n      <div class=\"advantage\">\r\n        <img src=\"assets/img/icons/icon_4.png\" alt=\"Разные вкусы\">\r\n        <p> Разнообразие<br> вкусов в одном торте </p>\r\n      </div>\r\n    </div>\r\n  </section>'),
(3, 'select', '<section class=\"select\">\r\n    <div class=\"content\">\r\n      <h2>А ЧЕГО ЖЕЛАЕТЕ ВЫ?</h2>\r\n      <div class=\"select__cakes\">\r\n        <div class=\"select__cake\">\r\n          <img src=\"assets/img/select-cake-1.jpg\" alt=\"Выбрать готовый торт\">\r\n          <a href=\"cakes.php\">ВЫБРАТЬ ГОТОВЫЙ</a>\r\n        </div>\r\n        <div class=\"select__cake\">\r\n          <img src=\"assets/img/select-cake-2.jpg\" alt=\"Заказать свой торт\">\r\n          <a href=\"index.php#feedback\">СОЗДАТЬ СВОЙ</a>\r\n        </div>\r\n      </div>\r\n    </div>\r\n  </section>'),
(4, 'adout', '<section class=\"about\">\n    <div class=\"about__wrap\">\n      <div class=\"about__text\">\n        <p>\n          Меня зовут Екатерина - я профессиональный кондитер и хозяйка Моей\n          Сладости.\n        </p>\n        <p>Мой девиз - честная и открытая работа, индивидуальный подход.</p>\n        <p>\n          В моих тортиках только натуральные ингредиенты и качественные\n          продукты.\n        </p>\n      </div>\n    </div>\n  </section>'),
(5, 'reviews', '<section class=\"reviews\">\r\n    <div class=\"content\">\r\n      <div class=\"review\">\r\n        <img src=\"/assets/img/reviews/review-1.jpg\" alt=\"review-1\">\r\n        <div class=\"review__text\">\r\n          <blockquote>\r\n            Внимательное отношение к клиенту, вкуснющий торт и некусачие цены! Огромное спасибо за удовольствие! Екатерине творческих успехов!\r\n          </blockquote>\r\n        </div>\r\n      </div>\r\n      <div class=\"review\">\r\n        <img src=\"/assets/img/reviews/review-2.jpg\" alt=\"review-2\">\r\n        <div class=\"review__text\">\r\n          <blockquote>\r\n            Торт натуральный, выполнен искусно и подложка лишь подчеркнула торжественное лакомство! Спасибо и успехов вашему бизнесу!\r\n          </blockquote>\r\n        </div>\r\n      </div>\r\n      <div class=\"review\">\r\n        <img src=\"/assets/img/reviews/review-3.jpg\" alt=\"review-3\">\r\n        <div class=\"review__text\">\r\n          <blockquote>\r\n            Изысканный вкус тортиков не оставил равнодушным ни одного сотрудника нашего Холдинга! Огромное спасибо за настроение, сладкую жизнь и превосходный вкус и дизайн Ваших тортов!\r\n          </blockquote>\r\n        </div>\r\n      </div>\r\n    </div>\r\n  </section>'),
(6, 'feedback', '<section class=\"feedback\" id=\"feedback\">\r\n    <div class=\"content\">\r\n      <h2>ГОТОВ К ЗАКАЗУ ИЛИ НЕ МОЖЕШЬ ОПРЕДЕЛИТЬСЯ? ЗВОНИ!</h2>\r\n      <a href=\"tel:+72223332255\">\r\n        <h3>+7 (222) 333-22-55</h3>\r\n      </a>\r\n      <h4>ИЛИ ОСТАВЬ НАМ СВОЙ НОМЕР И МЫ ПЕРЕЗВОНИМ САМИ</h4>\r\n\r\n\r\n      <form action=\"add_feedback.php\" method=\"post\" enctype=\"multipart/form-data\">\r\n        <div class=\"form__contact\">\r\n          <input type=\"text\" name=\"name\" placeholder=\"НАПИШИТЕ СВОЕ ИМЯ\" required pattern=\"[A-Za-zА-Яа-яЁё]{2,}\">\r\n          <input type=\"tel\" name=\"tel-number\" id=\"tel-number\" title=\" например, 89041041706\"\r\n            placeholder=\"НОМЕР ТЕЛЕФОНА\" required pattern=\"[0-9]{11}\">\r\n        </div>\r\n\r\n        <div class=\"form__download\">\r\n          ЕСТЬ ФОТО ПРИМЕРА?\r\n          <label for=\"download\">ЗАГРУЖАЙ ЗДЕСЬ</label>\r\n          <input type=\"file\" id=\"download\" name=\"download\" accept=\".png, .jpg, .jpeg\">\r\n        </div>\r\n\r\n        <div class=\"form__submit\">\r\n          <input type=\"checkbox\" name=\"personal\" id=\"personal\">\r\n          <label for=\"personal\">\r\n            Я СОГЛАСЕН НА ОБРАБОТКУ ПЕРСОНАЛЬНЫХ ДАННЫХ\r\n          </label>\r\n        </div>\r\n        <input type=\"submit\" value=\"ПООБЩАТЬСЯ\">\r\n      </form>\r\n    </div>\r\n  </section>'),
(7, 'map', '<section class=\"map\">\r\n    <div class=\"content\">\r\n      <h2>МЫ НА КАРТЕ</h2>\r\n      <iframe\r\n        src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1185.8234258591788!2d57.224571220779985!3d65.14509500553477!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x4477316d89272b07%3A0x40a2e859a9bf1d6c!2z0JHRgNC40YHRgtC-0LvRjA!5e0!3m2!1sru!2sru!4v1644919434959!5m2!1sru!2sru\"\r\n         style=\"border: 0\" allowfullscreen=\"\" loading=\"lazy\"></iframe>\r\n      <h2>г.Печора, ул. Первомайская д.25</h2>\r\n    </div>\r\n  </section>');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `index_page`
--
ALTER TABLE `index_page`
  ADD PRIMARY KEY (`id_element`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `index_page`
--
ALTER TABLE `index_page`
  MODIFY `id_element` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

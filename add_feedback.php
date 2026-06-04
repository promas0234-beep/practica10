<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

include("connect.php");
// ... остальной код
include("connect.php");

// Генерируем уникальное имя файла
$filename = md5(uniqid());

// Получаем расширение файла (если файл загружен)
$ext = '';
if (isset($_FILES["download"]) && $_FILES["download"]["error"] === UPLOAD_ERR_OK) {
    $ext = pathinfo($_FILES["download"]["name"], PATHINFO_EXTENSION);
}

// Временный путь к файлу
$current_path = $_FILES["download"]["tmp_name"] ?? '';

// Новый путь (относительный)
$new_path = '';
if ($ext) {
    $new_path = 'upload/' . $filename . "." . $ext;
}

// Перемещаем файл, если он был загружен
if (!empty($current_path) && $_FILES["download"]["error"] === UPLOAD_ERR_OK) {
    move_uploaded_file($current_path, $new_path);
} else {
    $new_path = ''; // Если файл не загружен
}

// Подготовленный SQL запрос (защита от инъекций)
$stmt = $mysqli->prepare("INSERT INTO `feedback` (`id_feedback`, `name`, `phone`, `path`) VALUES (NULL, ?, ?, ?)");
$stmt->bind_param("sss", $_POST['name'], $_POST['tel-number'], $new_path);
$stmt->execute();

// Перенаправление на страницу ответа
header("Location: answer.php");
exit;
?>
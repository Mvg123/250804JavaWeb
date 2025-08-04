<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>GET과 POST 테스트</title>
</head>
<body>
<h2>GET 방식 전송</h2>
<form action="result.jsp" method="get">
    이름: <input type="text" name="username"><br>
    나이: <input type="text" name="age"><br>
    <input type="submit" value="GET 방식 전송">
</form>

<hr>

<h2>POST 방식 전송</h2>
<form action="result.jsp" method="post">
    이름: <input type="text" name="username"><br>
    나이: <input type="text" name="age"><br>
    <input type="submit" value="POST 방식 전송">
</form>
</body>
</html>

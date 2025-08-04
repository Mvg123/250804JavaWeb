<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>결과 페이지</title>
</head>
<body>
<%
    request.setCharacterEncoding("UTF-8"); // POST 방식에서 한글 깨짐 방지
    String method = request.getMethod(); // GET인지 POST인지 확인
    String username = request.getParameter("username");
    String age = request.getParameter("age");
%>

<h2>요청 결과</h2>
<p>전송 방식: <%= method %></p>
<p>이름: <%= username %></p>
<p>나이: <%= age %></p>

</body>
</html>

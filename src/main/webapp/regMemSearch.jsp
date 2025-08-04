<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<style>
	table, th, td{
	border:1px solid #ccc;
	border-collapse: collapse;
	}
	th,td{padding:10px 20px;}
</style>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*, javax.sql.*" %>
<body>
<form method="get">
    <input type="text" name="kname" />
    <input type="submit" value="회원이름 조회" />
</form>
<br/>
<%
String id = request.getParameter("kname");
String sql = "";
if (id == null){
	sql = "SELECT * FROM member";
}else{
	sql = "SELECT * FROM member where kname = '" + id + "'";;
}

Connection conn = null;
Statement stmt = null;
ResultSet rs = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3305/du08", "root", "1234");
    stmt = conn.createStatement();
    rs = stmt.executeQuery(sql);
%>
<table>
<tr>
<th>고유번호</th><th>이름</th><th>주소</th><th>이메일</th><th>번호</th>
</tr>
<%    
    while (rs.next()) {
%>
<td><%= rs.getString("mid")%></td>
<td><%= rs.getString("kname")%></td>
<td><%= rs.getString("addr")%></td>
<td><%= rs.getString("email")%></td>
<td><%= rs.getString("phone")%></td>
</tr>
<% 
    }
} catch (SQLException e) {
    out.println("데이터베이스 오류: " + e.getMessage());
} catch (ClassNotFoundException e) {
    out.println("드라이버를 찾을 수 없습니다: " + e.getMessage());
} finally {
    try {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    } catch (SQLException e) {
        out.println("리소스를 닫는 도중 오류 발생: " + e.getMessage());
    }
}
%>
</body>
</html>
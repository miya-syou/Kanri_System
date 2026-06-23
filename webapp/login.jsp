<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>

<div class="login-container">
	<h2>ログイン</h2>
	
	<% String errorMsg = (String) request.getAttribute("errorMsg"); %>
	<% if (errorMsg != null) { %>
		<div class="error"><%= errorMsg %></div>
	<% } %>
	
	<form action="LoginServlet" method="post">
		<div class="form-group">
			<label for="loginId">ログインID</label>
			<input type="text" id="loginId" name="loginId" required>
		</div>
		<div class="form-group">
			<label for="password">パスワード</label>
			<input type="password" id="password" name="password" required>
		</div>
		<button type="submit">ログイン</button>
	</form>
</div>>

</body>
</html>
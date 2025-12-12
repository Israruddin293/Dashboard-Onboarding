
<!DOCTYPE html>
<html>
	<head>
		<title>login</title>
		<link rel="stylesheet" href="styles.css">
	</head>
	<body>
		<c:if test="${not empty errorMsg}">
		    <p style="color:red;">${errorMsg}</p>
		</c:if>

		<h1>Login page</h1>
		<!-- Show error if present -->
		    <c:if test="${not empty error}">
		        <p style="color:red;">${error}</p>
		    </c:if>
		<form action="loginForm" method="post">
			Email: <input type="text" name="email"> <br><br>
			Password: <input type="password" name="password"> <br><br>
		    <input type="submit" value="login" >
		</form>
		
			
		
	</body>
</html>
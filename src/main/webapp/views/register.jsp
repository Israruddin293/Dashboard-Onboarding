<!DOCTYPE html>
<html>
	<head>
		<title>dashboard </title>
		<link rel="stylesheet" href="styles.css">
	</head>
	<body>
		<h1>Registration Dashboard</h1>
		<c:if test="${not empty SuccessMsg}">
			<h4>${SuccessMsg}</h4>
		</c:if>
		
		<c:if test="${not empty errorMsg}">
					<h4>${errorMsg}</h4>
				</c:if>
		
		<form action="regForm" method="post">
			Name: <input type="text" name="name"> <br><br>
			Email: <input type="text" name="email"> <br><br>
			Password: <input type="password" name="password"> <br><br>
			Phone No: <input type="text" name="phoneNo"> <br><br>
		    <input type="submit" value="Register" >
			
		</form>
		
			
		
	</body>
</html>
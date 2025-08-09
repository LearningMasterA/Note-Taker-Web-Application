<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Add Notes</title>
	<%@ include file="alljs_css.jsp" %>
</head>
<body>
	<div class="container">
		<%@ include file="navbar.jsp" %>
		<h1>Please fill your more detail</h1>
		<br>
		
		
<!--This is at add notes form for taking input from user-->
		<form action="SaveNoteServlet" method="post">
			<div class="mb-3">
				<label for="title" form-label">Note Title</label>
				 <input name="title" required type="text" class="form-control"
					id="title" aria-describedby="emailHelp" placeholder="Enter your note">
				<!-- <div id="emailHelp" class="form-text">We'll never share your
					email with anyone else.</div> -->
			</div>
			<div class="mb-3">
				<label for="content" class="form-label">Note Content</label>
				<textarea name="content" required id="content" placeholder="Enter you note content"
				class="form-control"
				style=height:300px></textarea>
			</div>
			<!-- <div class="mb-3 form-check">
				<input type="checkbox" class="form-check-input" id="exampleCheck1">
				<label class="form-check-label" for="exampleCheck1">Check me
					out</label>
			</div> -->
			<div class="container text-center">
			<button type="submit" class="btn btn-primary">Add</button>
			</div>
		</form>
	</div>
</body>
</html>

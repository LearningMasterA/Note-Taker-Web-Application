<%-- <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%> --%>
<!DOCTYPE html>
<%@page import="com.entities.Note"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.Session"%>
<%@page import="com.helper.FactoryProvider"%>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@include file="alljs_css.jsp"%>
</head>
<body>
	<div class="container">
		<%@include file="navbar.jsp"%>
		<h1>Edit your Note</h1>
		<br>
		<%
		int noteId=Integer.parseInt(request.getParameter("note_id").trim());
		Session s=FactoryProvider.getFactory().openSession();
		Note note=s.get(Note.class, noteId);
		
		%>
		
		<form action="${pageContext.request.contextPath}/UpdateServlet" method="post">

		<input value="<%=note.getId() %>" name="noteId" type="hidden">
			<div class="mb-3">
				<label for="title" form-label">Note Title</label>
				 <input name="title" required type="text" class="form-control"
					id="title" aria-describedby="emailHelp" placeholder="Enter your note"
					value="<%=note.getTitle()%>">
				
			</div>
			<div class="mb-3">
				<label for="content" class="form-label">Note Content</label>
				<textarea name="content" required id="content" placeholder="Enter you note content"
				class="form-control"
				style="height:300px"><%=note.getContent()%></textarea>
			</div>
			<div class="container text-center">
			<button type="submit" class="btn btn-success">Save Note</button>
			</div>
		</form>
	</div>
	

</body>
</html>
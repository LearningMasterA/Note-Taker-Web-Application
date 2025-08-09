<%@page import="org.hibernate.internal.build.AllowSysOut"%>
<%@page import="com.entities.Note"%>
<%@page import="java.util.List"%>
<%@page import="org.hibernate.query.Query"%>
<%@page import="org.hibernate.query.QueryLogging_$logger"%>
<%@page import="org.hibernate.Session"%>
<%@page import="com.helper.FactoryProvider"%>
<%-- <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%> --%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View All Notes:Note Taker</title>
 <%@include file="alljs_css.jsp"%>
</head>
<body>
	<div class="container">
		<%@include file="navbar.jsp"%>
		<br>
		<h1 class="text-uppercase">All Notes:</h1>
		<div class="row">
		<div class="col-12">
				<%
		Session s=FactoryProvider.getFactory().openSession();
		Query q=s.createQuery("from Note");
		List<Note> li=q.list();
		for(Note note:li){
			%>
				<div class="card mt-3">
				<img class="card-img-top m-4 mx-auto" style="max-width:100px" alt="card image cap" src="Img/post-it.png">
					<div class="card-body px-5">
						<h5 class="card-title"><%=note.getTitle() %></h5>
						<p class="card-text"><%=note.getContent() %></p>
						<h5>Date:</h5><p ><%=note.getAddedDate() %></p>
						</div>
					<div class="container text-center mt-2">
							<a href="DeleteServlet?note_id=<%=note.getId()  %>" class="btn btn-danger">Delete</a> 
							<a href="Edit.jsp?note_id=<%=note.getId()  %>" class="btn btn-primary">Update</a>
						</div>
				</div>


				<%
				}
				s.close();
				%>


			</div>
		
		</div>
		<!-- out.println(n.getId()+" : "+n.getTitle()+" : "+n.getContent()+" : "+n.getAddedDate()+"<br>");
			
		 -->
		
		


	</div>

</body>
</html>
package com.Servlet;

import java.io.IOException;
import org.hibernate.Session;
import org.hibernate.Transaction;
import com.entities.Note;
import com.helper.FactoryProvider;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int noteId = Integer.parseInt(request.getParameter("note_id").trim());

            Session hibSession = FactoryProvider.getFactory().openSession();
            Transaction tx = hibSession.beginTransaction();

            Note note = hibSession.get(Note.class, noteId);

            if (note != null) {
                hibSession.remove(note); // Hibernate 6+
                // hibSession.delete(note); // Hibernate 5.x
            }

            tx.commit();
            hibSession.close();

            response.sendRedirect("all_notes.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

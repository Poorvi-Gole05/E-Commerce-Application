package com.mycompany.e_commerce.servlets;

import com.mycompany.e_commerce.entities.User;
import com.mycompany.e_commerce.helper.FactoryProvider;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.io.IOException;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession httpSession = request.getSession();
        User user = (User) httpSession.getAttribute("current-user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Fetch updated fields
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Update user values
        user.setUserName(name);
        user.setUserEmail(email);

        if (password != null && !password.trim().isEmpty()) {
            user.setUserPassword(password);
        }

        // Save updated user record
        Session s = FactoryProvider.getFactory().openSession();
        Transaction tx = s.beginTransaction();

        s.update(user);

        tx.commit();
        s.close();

        httpSession.setAttribute("message", "Profile updated successfully!");

        response.sendRedirect("settings.jsp");
    }
}

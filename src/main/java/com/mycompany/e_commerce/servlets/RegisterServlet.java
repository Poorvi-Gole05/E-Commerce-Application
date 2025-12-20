package com.mycompany.e_commerce.servlets;

import com.mycompany.e_commerce.entities.User;
import com.mycompany.e_commerce.helper.FactoryProvider;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class RegisterServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            try{
               String userName = request.getParameter("user_name");
               String userEmail = request.getParameter("user_email");
               String userPassword = request.getParameter("user_password");
               String userPhone = request.getParameter("user_phone");
               String userAddress = request.getParameter("user_address");
               
               // Validations
               if(userName.isEmpty()) {
                   out.print("Please Enter Name");
                   return;
               }

               if(userEmail.isEmpty()) {
                   out.print("Please Enter Email");
                   return;
               }
               
               // ===============================
               // Check if the email already exists
               // ===============================
               Session checkSession = FactoryProvider.getFactory().openSession();
               try {
                   User existingUser = (User) checkSession
                           .createQuery("from User where email = :email")
                           .setParameter("email", userEmail)
                           .uniqueResult();

                   if (existingUser != null) {
                       out.print("This email is already registered. Please use another email!");
                       return;
                   }
               } catch(Exception e) {
                   e.printStackTrace();
               } finally {
                   checkSession.close();
               }
               
               // Creating user object to store data
               User user = new User(userName, userEmail, userPassword, userPhone, "default.jpg", userAddress, "normal");
               
               // Save user to database
               Session hibernateSession = FactoryProvider.getFactory().openSession();
               Transaction tx = hibernateSession.beginTransaction();
               int userId = (int) hibernateSession.save(user);
               
               tx.commit();
               hibernateSession.close();
               
               // Set success message in session
               HttpSession httpSession = request.getSession();
               httpSession.setAttribute("message", "Registered successfully !!! User Id is : " + userId);
               
               response.sendRedirect("register.jsp");
               return;
            }
            
            catch(Exception x) {
                x.printStackTrace();
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}

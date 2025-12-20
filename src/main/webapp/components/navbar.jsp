<%@page import="com.mycompany.e_commerce.entities.Category"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.e_commerce.helper.FactoryProvider"%>
<%@page import="com.mycompany.e_commerce.dao.CategoryDao"%>
<%@page import="com.mycompany.e_commerce.entities.User"%>     
  <%
    User user1 = (User)session.getAttribute("current-user");
    
    //  Fetch categories from database
      CategoryDao navbarCdao = new CategoryDao(FactoryProvider.getFactory());
      List<Category> clist = navbarCdao.getCategories();
  %>     
  <nav class="navbar navbar-expand-lg navbar-dark custom-bg">
          <div class="container">
  <a class="navbar-brand" href="index.jsp">MyCart</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
        <a class="nav-link" href="index.jsp">Home <span class="sr-only">(current)</span></a>
      </li>
     
<!--         Dynamic category dropdown          -->
      <li class="nav-item dropdown">
        <a class="nav-link dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-expanded="false">
         Categories
        </a>
        <div class="dropdown-menu">
          <a class="dropdown-item list-group-item list-group-item-action active" href="index.jsp?category=all">All Products</a>
          <div class="dropdown-divider"></div>
          
          <%
            for(Category c : clist){  
          %> 
             <a class="dropdown-item" href="index.jsp?category=<%= c.getCategoryId() %>"><%= c.getCategoryTitle() %></a>
          <%
              }  
          %>    
        </div>
      </li>    
    </ul>
      
        <ul class="navbar-nav ml-auto">
          
          <li class="nav-item active">
              <a class="nav-link" href="#!" data-toggle="modal" data-target="#cart"> <i class="fa fa-shopping-cart" style="font-size: 20px;"></i> <span class="ml-0 cart-items">( 0 )</span> </a>
          </li>

          <%
             if(user1 == null) {                 
          %>
          <li class="nav-item active">
              <a class="nav-link" href="login.jsp">Login</a>
          </li>
          
          <li class="nav-item active">
              <a class="nav-link" href="register.jsp">Register</a>
          </li>
          
          <%
              } else{
          %>
          
          <li class="nav-item active">
              <a class="nav-link" href="<%= user1.getUserType().equals("admin")?"admin.jsp":"normal.jsp" %>"><%= user1.getUserName() %></a>
          </li>
          
          <li class="nav-item active">
              <a class="nav-link" href="LogoutServlet">Logout</a>
          </li>
          
          <%
              }
          %>
         
      </ul>
      </div>
  </div>
</nav>
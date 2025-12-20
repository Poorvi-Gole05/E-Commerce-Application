<%@page import="com.mycompany.e_commerce.helper.Helper"%>
<%@page import="com.mycompany.e_commerce.entities.Category"%>
<%@page import="com.mycompany.e_commerce.dao.CategoryDao"%>
<%@page import="com.mycompany.e_commerce.entities.Product"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.e_commerce.dao.ProductDao"%>
<%@page import="com.mycompany.e_commerce.helper.FactoryProvider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>E-Commerce - Home</title>

        <%@include file="components/common_css_js.jsp" %>

    </head>
    <body>
        <%@include file="components/navbar.jsp" %>
        
        <div class="container-fluid" >

        <div class="row mt-3 mx-4">

            <%  
                String cat = request.getParameter("category");
               // out.println(cat);
                
                ProductDao dao = new ProductDao(FactoryProvider.getFactory());
                List<Product> list = null;
                
                if(cat == null || cat.trim().equals("all")) {
                    list = dao.getAllProducts();
                }
                else{
                    int cid = Integer.parseInt(cat.trim());
                    list = dao.getAllProductsById(cid);
                }             
            %>

            <!--         To show categories            -->
            <div class="col-md-2">

                <div class="list-group mt-4">
                    
                    <%
                      String catParam = request.getParameter("category");
                      if(catParam == null || catParam.trim().equals("")) {
                          catParam = "all";     // Default to 'all' if nothing is selected
                      }
                    %>  
                    
                    <a href="index.jsp?category=all" class="list-group-item list-group-item-action <%= "all".equals(catParam) ? "active" : "" %>" aria-current="true">
                        All Products
                    </a>

                    <%
                        for (Category c : clist) {
                            String categoryIdStr = String.valueOf(c.getCategoryId());
                            boolean isActiveCategory = categoryIdStr.equals(catParam);
                    %>

                    <a href="index.jsp?category=<%= c.getCategoryId()%> " class="list-group-item list-group-item-action <%= isActiveCategory ? "active" : "" %> "><%= c.getCategoryTitle()%></a>

                    <%
                       }
                    %>    
                </div>
            </div>

            <!--         To show products            -->
            <div class="col-md-10">

                <!--                row             -->
                <div class="row mt-4">
                <!--                column             -->
                    <div class="col-md-12">
                        <div class="card-columns">
                           
<!--                            To show products             -->
                            <%
                              for(Product p:list) {  
                            %>    
                            
<!--                            Product card            -->
                            <div class="card product-card">
                                
                                <div class="container text-center">
                                  <img src="img/products/<%= p.getpPhoto() %>" style="max-height: 200px; max-width: 100%; width: auto;" class="card-img-top m-2" alt="...">
                                </div>    
                                
                                <div class="card-body">
                                    <h6 class="card-title"> <%= p.getpName() %> </h6>
                                    
                                    <p class="card-text"> 
                                        <%= Helper.get10Words(p.getpDesc()) %>
                                    </p>
                                </div>  
                                    
                                    <div class="card-footer text-center">
                                        <button class="btn custom-bg text-white" onclick="add_to_cart(<%= p.getpId()%>, '<%= p.getpName()%>', <%= p.getPriceAfterApplyingDiscount() %>)">Add to Cart</button>
                                        <button class="btn btn-outline-success ">  &#8377; <%= p.getPriceAfterApplyingDiscount()%>/- <span class="text-secondary discount-label"> &#8377; <%= p.getpPrice() %> , <%= p.getpDiscount() %>% off </span> </button>
                                    </div>
                            </div>
                            
                            <%
                                }  
                                if(list.size() == 0) {
                                    out.println("<h4> No item in this category </h4>");
                                }
                            %>    
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
                        
        <%@include file="components/common_modals.jsp" %>          
                        
    </body>
</html>
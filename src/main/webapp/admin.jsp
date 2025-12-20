<%@page import="java.util.Map"%>
<%@page import="com.mycompany.e_commerce.helper.Helper"%>
<%@page import="com.mycompany.e_commerce.entities.Category"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.e_commerce.helper.FactoryProvider"%>
<%@page import="com.mycompany.e_commerce.dao.CategoryDao"%>
<%@page import="com.mycompany.e_commerce.entities.User"%>
<%
    User user = (User) session.getAttribute("current-user");
    if (user == null) {
        session.setAttribute("message", "You are not logged in !!! Login first");
        response.sendRedirect("login.jsp");

        return;
    } else {
        if (user.getUserType().equals("normal")) {
            session.setAttribute("message", "You are not admin !!! Do not access this page");
            response.sendRedirect("login.jsp");

            return;
        }
    }
%>   

<%
    CategoryDao cdao = new CategoryDao(FactoryProvider.getFactory());
    List<Category> list = cdao.getCategories();
    
    //    Getting count
    Map<String,Long> m = Helper.getCounts(FactoryProvider.getFactory());
%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Panel</title>
        <%@include file="components/common_css_js.jsp" %>

    </head>
    <body>
        <%@include file="components/navbar.jsp" %>

        <div class="container admin">

            <div class="container-fluid mt-3">
                <%@include file="components/message.jsp" %>
            </div>

            <!--                First row             -->
            <div class="row mt-4">

                <!--                first column                  -->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle img-thumbnail" src="img/team.png" alt="user_icon">
                            </div>
                            <h4><%= m.get("userCount") %></h4>
                            <h4 class="text-uppercase text-muted">Users</h4>
                        </div>                       
                    </div>
                </div>

                <!--                second column                       -->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle img-thumbnail" src="img/list-items.png" alt="user_icon">
                            </div>
                            <h4><%= list.size() %></h4>
                            <h4 class="text-uppercase text-muted">Categories</h4>
                        </div>                       
                    </div>
                </div>

                <!--                third column                -->
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle img-thumbnail" src="img/product.png" alt="user_icon">
                            </div>
                            <h4><%= m.get("productCount") %></h4>
                            <h4 class="text-uppercase text-muted">Products</h4>
                        </div>                       
                    </div>
                </div>
            </div>

            <!--            Second row            -->

            <div class="row mt-4">

                <!--              First column          -->
                <div class="col-md-6">
                    <div class="card" data-toggle="modal" data-target="#add-category-modal">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle img-thumbnail" src="img/keys.png" alt="user_icon">
                            </div>
                            <p class="mt-2">Click here to add new category</p>
                            <h4 class="text-uppercase text-muted">Add Category</h4>
                        </div>                       
                    </div>
                </div>

                <!--              Second column          -->
                <div class="col-md-6">
                    <div class="card" data-toggle="modal" data-target="#add-product-modal">
                        <div class="card-body text-center">
                            <div class="container">
                                <img style="max-width: 125px;" class="img-fluid rounded-circle img-thumbnail" src="img/plus.png" alt="user_icon">
                            </div>
                            <p class="mt-2">Click here to add new product</p>
                            <h4 class="text-uppercase text-muted">Add Product</h4>
                        </div>                       
                    </div>
                </div>
            </div>
        </div>

        <!--        <style>
                    .admin .card{
                        border:1px solid #7e57c2;
                    }
                    .admin .card:hover{
                        background: #e2e2e2;
                        cursor: pointer;
                    }
                </style>-->

        <!--                 Add category modal     -->

        <!-- Modal -->
        <div class="modal fade" id="add-category-modal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-fluid" role="document">
                <div class="modal-content">
                    <div class="modal-header custom-bg text-white">
                        <h5 class="modal-title" id="exampleModalLabel">Fill category details</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">

                        <form action="ProductOperationServlet" method="post">

                            <input type="hidden" name="operation" value="addcategory">

                            <div class="form-group">
                                <input type="text" class="form-control" name="catTitle" placeholder="Enter category title" required />
                            </div>

                            <div class="form-group">
                                <textarea style="height: 130px;" class="form-control" placeholder="Enter category description" name="catDescription" required></textarea>
                            </div>

                            <div class="container text-center">
                                <button class="btn btn-outline-success">Add Category</button>
                                <button type="button" class="btn btn-outline-warning" data-dismiss="modal">Close</button>
                            </div>
                        </form>
                    </div>

                </div>
            </div>
        </div>
        <!--                 End of category modal     -->


        <!--                 Add product modal     -->

        <!-- Modal -->
        <div class="modal fade" id="add-product-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-fluid" role="document">
                <div class="modal-content">
                    <div class="modal-header custom-bg text-white">
                        <h5 class="modal-title" id="exampleModalLabel">Fill product details</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <form action="ProductOperationServlet" method="post" enctype="multipart/form-data">

                            <input type="hidden" name="operation" value="addproduct" />    

                            <div class="form-group">
                                <input type="text" class="form-control" placeholder="Enter product title" name="pName" required />
                            </div>      

                            <div class="form-group">
                                <textarea style="height: 130px;" class="form-control" placeholder="Enter product description" name="pDesc" required></textarea>
                            </div>

                            <div class="form-group">
                                <input type="number" class="form-control" placeholder="Enter product price" name="pPrice" required />
                            </div>        

                            <div class="form-group">
                                <input type="number" class="form-control" placeholder="Enter product discount" name="pDiscount" required />
                            </div>    

                            <div class="form-group">
                                <input type="number" class="form-control" placeholder="Enter product quantity" name="pQuantity" required />
                            </div>   

                            <div class="form-group">
                                <select name="catId" class="form-control" id="">

                                    <%                                
                                       for (Category c : list) {
                                    %>

                                    <option value="<%= c.getCategoryId()%>"> <%= c.getCategoryTitle()%> </option>

                                    <%
                                        }
                                    %>   

                                </select>
                            </div>  

                            <div class="form-group">
                                <label for="pPic">Select picture of product</label>
                                <br> 
                                <input type="file" id="pPic" name="pPic" required >           
                            </div>       

                            <div class="container text-center">
                                <button class="btn btn-outline-success">Add Product</button>
                                <button type="button" class="btn btn-outline-warning" data-dismiss="modal">Close</button>
                            </div>        
                        </form>



                    </div>

                </div>
            </div>
        </div>

        <!--                 End of product modal     -->

        <%@include file="components/common_modals.jsp" %>          

    </body>
</html>
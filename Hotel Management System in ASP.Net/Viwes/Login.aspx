<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Hotal_Preetsk.Viwes.Login" EnableEventValidation="false" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.0/sweetalert.min.js"></script>
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-GLhlTQ8iRABdZLl6O3oVMWSktQOp6b7In1Zl3/Jr59b6EGGoI1aFkw7cmDA6j6gD" crossorigin="anonymous">
    <style>   
      body{
          background-image:url(Image/Login_Image.jpg);
         background-size:cover;
      }
     
    </style>
</head>
<body>
     
    <form id="form1" runat="server">
    <div>
     <div class="container-fluid">
      <div class="row" style="height:120px"></div>
          <div class="row">
              <div class="col-md-4"></div>
              <div class="col-md-4 bg-black rounded-4 opacity-75" >
                  <h1 class="text-primary text-center">Hotel Shree</h1>
                  <form>
                      <div class="mb-3">
                          <label for="EmailTb" class="form-label text-info">Name</label>
                          <input type="text" class="form-control " id="EmailTb" runat="server" required="required">
                      </div>
                      <div class="mb-3">
                          <label for="PasswordTb" class="form-label text-info">Password</label>
                          <input type="password" class="form-control" id="PasswordTb"  runat="server" required="required">
                      </div>
                      <div class="mb-3 ">
                          <label id="ErrMsg" class="text-danger" runat="server"></label>
                          <input type="radio"  id="AdminCd" runat="server" name="Role" ><label class="text-info">Admin</label>
                          <input type="radio"  id="UserCd" runat="server"  name="Role"><label class="text-info">User</label>
                           <input type="radio"  id="StaffCd" runat="server"  name="Role"><label class="text-info">Staff</label>
                                        
                           </div>
                           <div class="d-grid">
                               <asp:Button ID="LoginBtn" runat="server" Text="Login" class="btn btn-success btn-block" OnClick="LoginBtn_Click" />
                           </div>
                      <br />
                           <div class="d-grid">
                               <h6 class="text-danger" >If you don't have any existing account please SIGN_UP...</h6>
                               <a href="User/SignUp.aspx" > <button type="button" class="btn bg-primary w-100 text-white ">SignUp</button></a>

                           </div>
                      <br />
                  </form>
              </div>
 
             <%-- <div class="col-md-4"> </div>--%>
          </div>
      </div>
    </div>
    </form>
</body>
</html>

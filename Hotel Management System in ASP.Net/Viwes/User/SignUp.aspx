<%@ Page Title="" Language="C#" MasterPageFile="~/Viwes/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="Hotal_Preetsk.Viwes.SignUpMaster" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.0/sweetalert.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container-fluid" style="background-image: url('../Image/Sign_Page_Image.jpg'); background-size:cover;">
      <div class="row" ></div>
          <div class="row">
              <div class="col-md-4"></div>
              <div class="col-md-4 bg-black rounded-4 opacity-75" >
                  <h1 class="text-light text-center">Sign_Up Here</h1>
                <form>
                      <div class="mb-3">
                          <label for="UNameTb" class="form-label text-white">User Name</label>
                          <input type="text" class="form-control" id="UNameTb" runat="server">
                      </div>
                      <div class="mb-3">
                          <label for="PhoneTb" class="form-label text-white">Phone</label>
                          <input type="text" class="form-control" id="PhoneTb" runat="server">
                      </div>
                     <div class="mb-3">
                          <label for="GenCb" class="form-label text-white">Gender</label>
                          <asp:DropDownList ID="GenCb" class="form-control" runat="server">
                              <asp:ListItem>Male</asp:ListItem>
                              <asp:ListItem>Female</asp:ListItem>
                          </asp:DropDownList>
                        
                      </div>
                    
                     <div class="mb-3">
                          <label for="AddressTb" class="form-label text-white">Address</label>
                          <input type="text" class="form-control" id="AddressTb" runat="server">
                      </div>
                   
                     <div class="mb-3">
                          <label for="PasswordTb" class="form-label text-white">Password</label>
                          <input type="password" class="form-control" id="PasswordTb" runat="server">
                      </div>
                     
                          
                               <div class="d-grid">
                               <lable id="ErrMsg" runat="server" class="text-success"></lable>
                               <asp:Button ID="SaveBtn" runat="server" Text="Sign_UP" class="btn btn-primary btn-block mt-3" OnClick="SaveBtn_Click"  />
                           </div>
                      <br />
                  </form>
            </div>
        </div>
        </div>
    
             
         </div>
</asp:Content>

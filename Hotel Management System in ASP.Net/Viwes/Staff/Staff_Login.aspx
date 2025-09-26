<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Staff_Login.aspx.cs" Inherits="Hotal_Preetsk.Viwes.Staff.Staff_Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-aFq/bzH65dt+w6FI2ooMVUpc+21e0SRygnTpmBvdBgSdnuTN7QbdgL+OapgHtvPp" crossorigin="anonymous">
</head>
<body>
     <nav class="navbar navbar-expand-lg navbar-success bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand  text-light" href="#">HMS</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
     <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
      
        <li class="nav-item">
         <%-- <a class="nav-link  text-light" href="Rooms.aspx">Rooms</a>--%>
        </li>
          <li class="nav-itemt">
         <%-- <a class="nav-link text-light" href="Categories.aspx">Categories</a>--%>
        </li> 
      <li class="nav-item ">
         <a class="nav-link  text-light" href="../Staff_Login.aspx">Users_Details</a>
        </li>
          <li class="nav-item ">
            <a class="nav-link  text-light" href="Booking_Login.aspx">Booking_Details</a>
          </li>
         
           <li class="nav-item ">
          <a class="nav-link  text-light" href="../Login.aspx">Logout</a>
        </li>
      </ul>
    </div>
  </div>
</nav>

    
    <form id="form1" runat="server">
    <div class="container-fluid" style="background-image: url('../Image/Staff_User.jpg'); background-size: cover; height:570px">
        
         <div class="row">
           <%-- <div class="col-md-3 bg-black rounded-4 opacity-100 text-light">
                <%--<form>
                      <div class="mb-3">
                          <label for="UNameTb" class="form-label">User Name</label>
                          <input type="text" class="form-control" id="UNameTb" runat="server">
                      </div>
                      <div class="mb-3">
                          <label for="PhoneTb" class="form-label">Phone</label>
                          <input type="text" class="form-control" id="PhoneTb" runat="server">
                      </div>
                     <div class="mb-3">
                          <label for="GenCb" class="form-label">Gender</label>
                          <asp:DropDownList ID="GenCb" class="form-control" runat="server">
                              <asp:ListItem>Male</asp:ListItem>
                              <asp:ListItem>Female</asp:ListItem>
                          </asp:DropDownList>
                        
                      </div>
                    
                     <div class="mb-3">
                          <label for="AddressTb" class="form-label">Address</label>
                          <input type="text" class="form-control" id="AddressTb" runat="server">
                      </div>
                   
                     <div class="mb-3">
                          <label for="PasswordTb" class="form-label">Password</label>
                          <input type="text" class="form-control" id="PasswordTb" runat="server">
                      </div>
                     
                          <div class="row">
                            <div class="col d-grid">
                             <asp:Button ID="EditBtn" runat="server" Text="Edit" class="btn btn-primary btn-block" OnClick=" EditBtn_Click"/>                          
                            </div> 
                           <div class="col d-grid">
                             <asp:Button ID="DeleteBtn" runat="server" Text="Delete" class="btn btn-danger btn-block"  OnClick="DeleteBtn_Click"/>
                           </div> 
                       </div>
                               <div class="d-grid">
                               <lable id="ErrMsg" runat="server" class="text-danger"></lable>
                               <asp:Button ID="SaveBtn" runat="server" Text="Save" class="btn btn-success btn-block mt-3" OnClick="SaveBtn_Click"  />
                           </div>
                      <br />
                  </form>--%>
            <%--</div>--%>
              <div class="col">
              <div class="row">
                  
                  <div class="col text-center" ><h2 class="text-light ">User Details</h2></div>

              </div>
            <div class="col">
                <asp:GridView ID="UserGV" runat="server" Class="table" CellPadding="4" ForeColor="Black" GridLines="Vertical" AutoGenerateSelectButton="True"  BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px">
                    <AlternatingRowStyle BackColor="White" />
                    <FooterStyle BackColor="#CCCC99" />
                    <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
                    <RowStyle BackColor="#F7F7DE" />
                    <SelectedRowStyle BackColor="#CE5D5A" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#FBFBF2" />
                    <SortedAscendingHeaderStyle BackColor="#848384" />
                    <SortedDescendingCellStyle BackColor="#EAEAD3" />
                    <SortedDescendingHeaderStyle BackColor="#575357" />
                </asp:GridView>
            </div>
           
        </div>
    </div>
    </form>
</body>
</html>

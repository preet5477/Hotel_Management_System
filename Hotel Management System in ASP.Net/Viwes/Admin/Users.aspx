<%@ Page Title="" Language="C#" MasterPageFile="~/Viwes/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Users.aspx.cs  " Inherits="Hotal_Preetsk.Viwes.Admin.Users" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.0/sweetalert.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container-fluid" style="background-image: url('../Image/User_Image.jpg'); background-size: cover; ">
        
         <div class="row " >
            <div class="col-md-3 bg-black rounded-4 opacity-75 text-light my-5 ">
                
                <form>
                      <div class="mb-3">
                          <label for="UNameTb" class="form-label">User Name</label>
                          <input type="text" class="form-control" id="UNameTb" runat="server">
                      </div>
                      <div class="mb-3">
                          <label for="PhoneTb" class="form-label">Phone</label>
                          <input type="number" class="form-control" id="PhoneTb"  runat="server">
                         <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="PhoneTb" ErrorMessage="Mobile Number must be in 10 Digit" ForeColor="Red" ValidationExpression="[0-9]{10}"></asp:RegularExpressionValidator>
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"  ControlToValidate="PhoneTb" ErrorMessage="Please  Enter Your Phone Number" ForeColor="Red" ></asp:RegularExpressionValidator>--%>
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
                               <asp:Button ID="SaveBtn" runat="server" Text="Add" class="btn btn-success btn-block mt-3" OnClick="SaveBtn_Click"  />
                           </div>
                      <br />
                  </form>
            </div>
              <div class="col">
              <div class="row">
                  
                  <div class="col text-center" ><h2 class="text-light ">Manage User</h2></div>

              </div>
            <div class="col">
                <asp:GridView ID="UserGV" runat="server" Class="table" CellPadding="4" ForeColor="Black" GridLines="Vertical" AutoGenerateSelectButton="True" OnSelectedIndexChanged="UserGV_SelectedIndexChanged" BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px">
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
</asp:Content>

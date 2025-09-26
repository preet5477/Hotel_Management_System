<%@ Page Title="" Language="C#" MasterPageFile="~/Viwes/Staff/StaffMaster.Master" AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="Hotal_Preetsk.Viwes.Staff.Staff1" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.0/sweetalert.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container-fluid" style="background-image: url('../Image/Staff_Image.jpg'); background-size: cover;" >
       
         <div class="row">
            <div class="col-md-3 bg-black rounded-4 opacity-75 text-light my-5">
                <form>
                      <div class="mb-3">
                          <label for="SNameTb" class="form-label">Staff Name</label>
                          <input type="text" class="form-control" id="SNameTb" runat="server">
                      </div>
                      <div class="mb-3">
                          <label for="SPhoneTb" class="form-label">Staff Phone</label>
                          <input type="text" class="form-control" id="SPhoneTb" runat="server">
                      </div>
                     <div class="mb-3">
                          <label for="SGenCb" class="form-label">Gender</label>
                          <asp:DropDownList ID="SGenCb" class="form-control" runat="server">
                              <asp:ListItem>Male</asp:ListItem>
                              <asp:ListItem>Female</asp:ListItem>
                          </asp:DropDownList>
                        
                      </div>
                    
                     <div class="mb-3">
                          <label for="SAddressTb" class="form-label">Address</label>
                          <input type="text" class="form-control" id="SAddressTb" runat="server">
                      </div>
                   
                     <div class="mb-3">
                          <label for="SPasswordTb" class="form-label">Password</label>
                          <input type="text" class="form-control" id="SPasswordTb" runat="server">
                      </div> 
                    <div class="mb-3">
                          <label for="SSalaryTb" class="form-label">Salary</label>
                          <input type="text" class="form-control" id="SSalaryTb" runat="server">
                      </div>
                     <div class="mb-3">
                          <label for="SDepartCb" class="form-label">Working Department</label>
                          <asp:DropDownList ID="SDepartCb" class="form-control" runat="server">
                              <asp:ListItem>Security</asp:ListItem>
                              <asp:ListItem>Parking</asp:ListItem>
                              <asp:ListItem>Reception</asp:ListItem>
                              <asp:ListItem>Cleaning</asp:ListItem>
                          </asp:DropDownList>
                        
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
                 
                  <div class="col text-center" ><h2 class="text-warning ">Manage Staff</h2></div>

              </div>
            <div class="col">
                <asp:GridView ID="StaffGV" runat="server" Class="table" CellPadding="4" ForeColor="Black" GridLines="Vertical" AutoGenerateSelectButton="True" OnSelectedIndexChanged="StaffGV_SelectedIndexChanged" BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" >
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

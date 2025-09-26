<%@ Page Title="" Language="C#" MasterPageFile="~/Viwes/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="Hotal_Preetsk.Viwes.Admin.Categories" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.0/sweetalert.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container-fluid" style="background-image: url('../Image/Category_Image.jpg'); background-size: cover; height:600px">
         <div class="row">  
             <div class="col-md-5"></div>
              <div class="col-md-5"></div>
              <div class="col-md-2"><label  id="LogedUser" runat="server" class="text-success"></label></div>
         </div>

         <div class="row">
            <div class="col-md-3 bg-black rounded-4 opacity-75 text-light my-5">
                <form>
                     
                      <div class="mb-3">
                          <label for="CatNameTb" class="form-label">Category Name</label>
                          <input type="text" class="form-control" id="CatNameTb" runat="server">                        
                      </div>
                   
                     <div class="mb-3">
                          <label for="RemarksTb" class="form-label">Remarks</label>
                          <input type="text" class="form-control" id="RemarksTb" runat="server">
                      </div>

                        <div class="row">
                            <div class="col d-grid">
                             <asp:Button ID="EditBtn" runat="server" Text="Edit" class="btn btn-primary btn-block"  OnClick="Button1_Click"  />                          
                            </div> 
                           <div class="col d-grid">
                             <asp:Button ID="DeleteBtn" runat="server" Text="Delete" class="btn btn-danger btn-block" OnClick="DeleteBtn_Click"  />
                           </div> 
                       </div>
                               <div class="d-grid">
                               <lable id="ErrMsg" runat="server" class="text-danger"></lable>
                               <asp:Button ID="SaveBtn" runat="server" Text="Add" class="btn btn-success btn-block mt-3" OnClick="SaveBtn_Click" />
                           </div>
                      <br />
                  </form>
            </div>
              <div class="col">
              <div class="row">
                  
                  <div class="col text-center" ><h2 class="text-light ">Manage Categories</h2></div>

              </div>
           <div class="col">
                <asp:GridView ID="CategoriesGV" runat="server" Class="table" CellPadding="4" ForeColor="Black" GridLines="Vertical" OnSelectedIndexChanged="CategoriesGV_SelectedIndexChanged" BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px">
                    <AlternatingRowStyle BackColor="White" />
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                    </Columns>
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

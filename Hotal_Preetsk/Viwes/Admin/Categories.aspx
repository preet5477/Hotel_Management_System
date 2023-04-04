<%@ Page Title="" Language="C#" MasterPageFile="~/Viwes/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="Hotal_Preetsk.Viwes.Admin.Categories" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container-fluid">
         <div class="row">  
             <div class="col-md-5"></div>
              <div class="col-md-5"></div>
              <div class="col-md-2"><label  id="LogedUser" runat="server" class="text-success"></label></div>
         </div>

        <div class="row">
            <div class="col-4"></div>
            <div class="col-4"><h1 class="text.success text-center">Manage Categories</h1></div>
            <div class="col-4"></div>
            
        </div>
         <div class="row">
            <div class="col-md-3">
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
                               <asp:Button ID="SaveBtn" runat="server" Text="Save" class="btn btn-success btn-block mt-3" OnClick="SaveBtn_Click" />
                           </div>
                      <br />
                  </form>
            </div>
           <div class="col-md-9">
                <asp:GridView ID="CategoriesGV" runat="server" Class="table" CellPadding="4" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="CategoriesGV_SelectedIndexChanged">
                    <AlternatingRowStyle BackColor="White" />
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                    </Columns>
                    <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
                    <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                    <SortedAscendingCellStyle BackColor="#FDF5AC" />
                    <SortedAscendingHeaderStyle BackColor="#4D0000" />
                    <SortedDescendingCellStyle BackColor="#FCF6C0" />
                    <SortedDescendingHeaderStyle BackColor="#820000" />
                </asp:GridView>
            </div>
           
        </div>
    </div>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Viwes/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="Hotal_Preetsk.Viwes.User.Booking" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
       <div class="row">
               <div class="col">
                   <div class="row">
                       <div class="col">
                           <div class="row">
                                 <div class="col"> 
                                    <div class="mb-3">
                                       <label for="RoomTb" class="form-label">Room</label>
                                       <input type="text" class="form-control" id="RoomTb" runat="server">                        
                                   </div>
                                   <div class="mb-3">
                                       <label for="DateInTb" class="form-label">Date In</label>
                                       <input type="date" class="form-control" id="DateInTb" runat="server">                        
                                   </div>
                                </div>
                                <div class="col">            
                                   <div class="mb-3">
                                       <label for="DateOutTb" class="form-label">Date Out</label>
                                       <input type="date" class="form-control" id="DateOutTb" runat="server">                        
                                   </div>
                                   <div class="mb-3">
                                      <label for="AmountTb" class="form-label">Amount</label>
                                      <input type="text" class="form-control" id="AmountTb" runat="server">                        
                                   </div>
                                </div>
                           </div>
 
                           <div class="row">
                               <div class="col">
                                    <div>
                                        <lable id="ErrMsg" runat="server" class="text-danger"></lable>
                                        <asp:Button ID="BookBtn" runat="server" Text="Book" class="btn btn-warning mt-3" OnClick="BookBtn_Click"/>
                                        <asp:Button ID="ResetBtn" runat="server" Text="Reset" class="btn btn-danger mt-3"/>
                                   </div>
                               </div>
                            </div>
                       </div>
                   </div>
                   <h3 class="text-primary ">Rooms</h3>
                <asp:GridView ID="RoomsGV" runat="server" Class="table" CellPadding="4" ForeColor="#333333" GridLines="None" OnSelectedIndexChanged="RoomsGV_SelectedIndexChanged">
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
           <div class="col"></div>  
    </div>
</asp:Content>
    
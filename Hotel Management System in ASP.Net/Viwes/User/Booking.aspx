<%@ Page Title="" Language="C#" MasterPageFile="~/Viwes/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="Hotal_Preetsk.Viwes.User.Booking" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.0/sweetalert.min.js"></script>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">   

    <div class="container-fluid" style="background-image: url('../Image/Booking_Image.jpg'); background-size: cover;">
       <div class="row">
               <div class="col">
                   <div class="row"> 
                       <div class="col-md-4 bg-black rounded-4 opacity-75 w-100 mt-5 ms-2">
                           <h3 class="text-light text-center">Book Now</h3>
                           <div class="row">
                                 <div class="col"> 
                                    <div class="mb-3">
                                       <label for="RoomTb" class="form-label text-info">Room</label>
                                       <input type="text" class="form-control" id="RoomTb" runat="server">                        
                                   </div>
                                     <div class="mb-3">
                                       <label for="DateOutTb" class="form-label text-info">Date Out</label>
                                       <input type="date" class="form-control" id="DateOutTb" runat="server">                        
                                   </div>
                                      
                                  
                                </div>
                                <div class="col">            
                                   <div class="mb-3">
                                       <label for="DateInTb" class="form-label text-info">Date In</label>
                                       <input type="date" class="form-control" id="DateInTb" runat="server">                        
                                   </div>

                                   <div class="mb-3">
                                      <label for="AmountTb" class="form-label text-info">Amount</label>
                                      <input type="text" class="form-control" id="AmountTb" runat="server">                        
                                   </div>
                                </div>
                           </div>
 
                           <div class="row">
                               <div class="col">
                                    <div class="BookMsg">
                                        <lable id="ErrMsg" runat="server" class="text-info"></lable>
                                        <asp:Button ID="BookBtn" runat="server" Text="Book" class="btn btn-warning mt-3 bg-success text-bg-dark" OnClick="BookBtn_Click"/>
                                        <%--<asp:Button ID="ResetBtn" runat="server" Text="Reset" class="btn btn-danger mt-3"/>--%>
                                   </div>
                               </div>
                            </div>
                       </div>
                   </div>
                 <div  class="rounded-4" style="margin-left:200px">  <h3 class="text-light text-center  mt-5 w-50">Available Rooms</h3>
                     </div>
                <asp:GridView ID="RoomsGV" runat="server" Class="table" CellPadding="4" ForeColor="Black" GridLines="Vertical" OnSelectedIndexChanged="RoomsGV_SelectedIndexChanged" BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px">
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
           <div class="col">
              <div class="row">
                 
                  <div class="col text-center" ><h2 class="text-light ">Booked Rooms</h2></div>

              </div>
               
              <div class="row">
                  <div class="col">
                      <asp:GridView ID="BookingGV" runat="server" Class="table" CellPadding="4" ForeColor="Black" GridLines="Vertical" BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" >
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
    </div>
</div>
</asp:Content>
    
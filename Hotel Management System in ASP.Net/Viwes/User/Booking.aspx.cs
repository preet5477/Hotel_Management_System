using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Hotal_Preetsk.Viwes.User
{
    public partial class Booking : System.Web.UI.Page
    {
        Models.Functions Con;
        protected void Page_Load(object sender, EventArgs e)
        {
            Con = new Models.Functions();
            ShowRooms();
            ShowBookings();
            //ShowBookedTb();


        }
        private void ShowRooms()
        {
            string St = "Available";
            string Query = "select RId as Id, RName as Room_Name, CatName as CatName , RCost as Cost , Status as Status from RoomTb1 inner join CategoryTb1 ON RoomTb1.RCategory = CategoryTb1.CatId   where Status = '"+St+"'";
            RoomsGV.DataSource = Con.GetData(Query);
            RoomsGV.DataBind();
        }
        private void ShowBookings()
        {
            string Query = "select * from BookingTb1  ";
            BookingGV.DataSource = Con.GetData(Query);
            BookingGV.DataBind();
        }
        int TCost;
        private void GetCost()
        {
            DateTime InDate = Convert.ToDateTime(DateInTb.Value);
            DateTime OutDate =Convert.ToDateTime(DateOutTb.Value);
            TimeSpan x = OutDate.Subtract(InDate);
            int y =  x.Days;

            TCost = Convert.ToInt32(y * Convert.ToInt32(RoomsGV.SelectedRow.Cells[4].Text));
            AmountTb.Value = TCost.ToString();
        }
        private void UpdateRoom()
        {
            try
            {
                string St = "Booked";
                string Query = "update RoomTb1 set Status = '{0}' where RId={1}";
                Query = string.Format(Query, St, RoomsGV.SelectedRow.Cells[1].Text);
                Con.setData(Query);
                ShowRooms();
                ErrMsg.InnerText = "Room Updated...";
            }
            catch (Exception Ex)
            {
                ErrMsg.InnerText = Ex.Message;
            }
        }
        int Key = 0;
        int Days = 1;
        protected void RoomsGV_SelectedIndexChanged(object sender, EventArgs e)
        {
            Key = Convert.ToInt32(RoomsGV.SelectedRow.Cells[1].Text);
            RoomTb.Value = RoomsGV.SelectedRow.Cells[2].Text;
            int Cost = Days * Convert.ToInt32(RoomsGV.SelectedRow.Cells[4].Text);
            AmountTb.Value = Cost.ToString();
        }

        protected void BookBtn_Click(object sender, EventArgs e)
        {
            try
            {
                //string RId = RoomsGV.SelectedRow.Cells[1].Text;
                string BDate = DateInTb.Value.ToString();//System.DateTime.Today.Date.ToString().Substring(0,11);
                string BRoom = RoomsGV.SelectedRow.Cells[1].Text;
                string InDate = DateInTb.Value.ToString();
                string OutDate = DateOutTb.Value.ToString() ;
                Int32 Agent = 535 ;// Session["UId"] as string;
                GetCost();
                int Amount = Convert.ToInt32(AmountTb.Value.ToString());
                string Query = "insert into BookingTb1 values('{0}',{1},{2},'{3}','{4}',{5})";
                Query = string.Format(Query,BDate,BRoom, Agent, InDate, OutDate, Amount);
                Con.setData(Query);
                UpdateRoom();
                ShowRooms();
                // ErrMsg.InnerText = "Room Booked!!!";
                ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Room booked successfully','','success')", true);
                ShowBookings();              
                RoomTb.Value = "";               
                AmountTb.Value = ""; ; 
            }
            catch (Exception Ex)
            {
                ErrMsg.InnerText = Ex.Message;
            }
        }
       
    }
}
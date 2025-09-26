using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Hotal_Preetsk.Viwes.Admin
{
   
    public partial class Rooms : System.Web.UI.Page
    {
        Models.Functions Con;
        protected void Page_Load(object sender, EventArgs e)
        {
            Con = new Models.Functions();
            ShowRooms();
           // GetCategories();    
        }

        public override void VerifyRenderingInServerForm(Control control)
        {

        }

        private void ShowRooms()
        {
            string Query = "select RId, RName, RCategory, RLocation, RCost, RRemarks, Status, CatName from RoomTb1  inner join CategoryTb1 ON RoomTb1.RCategory = CategoryTb1.CatId";
            RoomsGV.DataSource = Con.GetData(Query);
            RoomsGV.DataBind();
        }


       //public void GetCategories()
        //{
            //string Query = "select * from CategoryTb1";
            //CatCb.DataTextField = Con.GetData(Query).Columns["CatName"].ToString();
            //CatCb.DataValueField = Con.GetData(Query).Columns["CatId"].ToString();
            //CatCb.DataSource = Con.GetData(Query);
            //CatCb.DataBind();


        //}

        //protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    TextBox1.Text = CatCb.SelectedItem.Value;
        //}

        protected void SaveBtn_Click(object sender, EventArgs e)
            {
                try
                {
                    string RName = RNameTb.Value;
                    //string RCat = CatCb.Text.ToString();
                    string RCat = Convert.ToString(CatCb.SelectedValue);
                    string RLoc = LocationTb.Value;
                    string Cost = CostTb.Value;
                    string Rem = RemarksTb.Value;
                    string Status = "Available";
                    string Query = "insert into RoomTb1 values('{0}','{1}','{2}','{3}','{4}','{5}')";
                    Query = string.Format(Query, RName, RCat, RLoc, Cost, Rem, Status);
                    Con.setData(Query);
                    ShowRooms();
                    // ErrMsg.InnerText = "Room Added!!!";
                    ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Room Added successfully','','success')", true);
                    RNameTb.Value = "";
                    CatCb.SelectedIndex = -1 ;
                    LocationTb.Value = ""; 
                    CostTb.Value = ""; 
                    RemarksTb.Value = ""; 
                }
                catch (Exception Ex)
                {
                    ErrMsg.InnerText = Ex.Message;
                }
            }
        int Key = 0;
        protected void RoomsGV_SelectedIndexChanged(object sender, EventArgs e)
        {
            Key = Convert.ToInt32(RoomsGV.SelectedRow.Cells[1].Text);
            RNameTb.Value = RoomsGV.SelectedRow.Cells[2].Text;
            CatCb.SelectedValue = RoomsGV.SelectedRow.Cells[3].Text;  
            LocationTb.Value = RoomsGV.SelectedRow.Cells[4].Text;
            CostTb.Value = RoomsGV.SelectedRow.Cells[5].Text;
            RemarksTb.Value = RoomsGV.SelectedRow.Cells[6].Text;
            StatusCb.SelectedValue = RoomsGV.SelectedRow.Cells[7].Text;
        }

        protected void EditBtn_Click(object sender, EventArgs e)
        {
            try
            {
                string RName = RNameTb.Value;
                string RCat = CatCb.SelectedValue.ToString();
                string RLoc = LocationTb.Value;
                string Cost = CostTb.Value;
                string Rem = RemarksTb.Value;
                string Status = StatusCb.SelectedValue.ToString();
                string Query = "update RoomTb1 set RName = '{0}', RCategory = '{1}', RLocation = '{2}', RCost = '{3}', RRemarks = '{4}', Status = '{5}' where RId = {6}";
                Query = string.Format(Query, RName, RCat, RLoc, Cost, Rem, Status, RoomsGV.SelectedRow.Cells[1].Text);
                Con.setData(Query);
                ShowRooms();
                //ErrMsg.InnerText = "Room Updated...";
                ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Room Updated successfully','','success')", true);
                RNameTb.Value = "";
                CatCb.SelectedIndex = -1;
                LocationTb.Value = "";
                CostTb.Value = "";
                RemarksTb.Value = ""; ;

            }
            catch (Exception Ex)
            {
                ErrMsg.InnerText = Ex.Message;
            }
        }

        protected void DeleteBtn_Click(object sender, EventArgs e)
        {
            try
            {
               
                string Query = "delete from RoomTb1 where RId={0}";
                Query = string.Format(Query, RoomsGV.SelectedRow.Cells[1].Text);
                Con.setData(Query);
                ShowRooms();
                //ErrMsg.InnerText = "Room Deleted...";
                ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Room Deleted successfully','','success')", true);

            }
            catch (Exception Ex)
            {
                ErrMsg.InnerText = Ex.Message;
            }
        }
    }
    
}
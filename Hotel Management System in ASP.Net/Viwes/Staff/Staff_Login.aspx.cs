using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Hotal_Preetsk.Viwes.Staff
{
    public partial class Staff_Login : System.Web.UI.Page
    {
        Models.Functions Con;
        protected void Page_Load(object sender, EventArgs e)
        {
            Con = new Models.Functions();
            ShowUser();
        }

        private void ShowUser()
        {
            string Query = "select UId, UName,UPhone, UGen, UAdd from UserTb1";
            UserGV.DataSource = Con.GetData(Query);
            UserGV.DataBind();
        }
        //protected void SaveBtn_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        string UName = UNameTb.Value;
        //        string UPhone = PhoneTb.Value;
        //        string UGen = GenCb.SelectedValue;
        //        string UAdd = AddressTb.Value;
        //        string UPass = PasswordTb.Value;
        //        string Query = "insert into UserTb1 values('{0}','{1}','{2}','{3}','{4}')";
        //        Query = string.Format(Query, UName, UPhone, UGen, UAdd, UPass);
        //        Con.setData(Query);
        //        ShowUser();
        //        //ErrMsg.InnerText = "User Added!!!";
        //        ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('User Added successfully','','success')", true);

        //        //UNameTb.Value = "";
        //        //PhoneTb.Value = "";
        //        //AddressTb.Value = "";
        //        //PasswordTb.Value = ""; ;

        //    }
        //    catch (Exception Ex)
        //    {
        //        ErrMsg.InnerText = Ex.Message;
        //    }
        //}
        //int Key = 0;
        //protected void UserGV_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    Key = Convert.ToInt32(UserGV.SelectedRow.Cells[1].Text);
        //    UNameTb.Value = UserGV.SelectedRow.Cells[2].Text;
        //    GenCb.SelectedValue = UserGV.SelectedRow.Cells[3].Text;
        //    PhoneTb.Value = UserGV.SelectedRow.Cells[4].Text;
        //    AddressTb.Value = UserGV.SelectedRow.Cells[5].Text;
        //    PasswordTb.Value = UserGV.SelectedRow.Cells[6].Text;
        //}
        //protected void EditBtn_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        string UName = UNameTb.Value;
        //        string UPhone = PhoneTb.Value;
        //        string UGen = GenCb.SelectedValue;
        //        string UAdd = AddressTb.Value;
        //        string UPass = PasswordTb.Value;
        //        string Query = "update UserTb1 set UName='{0}', UPhone='{1}',UGen ='{2}', UAdd='{3}',UPass='{4}' where UId={5}";
        //        Query = string.Format(Query, UName, UPhone, UGen, UAdd, UPass, UserGV.SelectedRow.Cells[1].Text);
        //        Con.setData(Query);
        //        ShowUser();
        //        //ErrMsg.InnerText = "Updated...";
        //        ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('User Updated successfully','','success')", true);
        //        UNameTb.Value = "";
        //        GenCb.SelectedIndex = -1;
        //        PhoneTb.Value = "";
        //        AddressTb.Value = "";
        //        PasswordTb.Value = "";
        //    }
        //    catch (Exception Ex)
        //    {
        //        ErrMsg.InnerText = Ex.Message;
        //    }

        //}
        //protected void DeleteBtn_Click(object sender, EventArgs e)
        //{
        //    try
        //    {

        //        string Query = "delete from UserTb1 where UId={0}";
        //        Query = string.Format(Query, UserGV.SelectedRow.Cells[1].Text);
        //        Con.setData(Query);
        //        ShowUser();
        //        //ErrMsg.InnerText = "Deleted...";
        //        ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('User Deleted successfully','','success')", true);
        //        UNameTb.Value = "";
        //        GenCb.SelectedIndex = -1;
        //        PhoneTb.Value = "";
        //        AddressTb.Value = "";
        //        PasswordTb.Value = "";
        //    }
        //    catch (Exception Ex)
        //    {
        //        ErrMsg.InnerText = Ex.Message;
        //    }
        //}
    }
}
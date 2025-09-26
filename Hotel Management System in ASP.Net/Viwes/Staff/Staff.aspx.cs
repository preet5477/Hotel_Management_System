using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Hotal_Preetsk.Viwes.Staff
{
    public partial class Staff1 : System.Web.UI.Page
    {
        Models.Functions Con;
        protected void Page_Load(object sender, EventArgs e)
        {
            Con = new Models.Functions();
            ShowStaff();
        }

        private void ShowStaff()
        {
            string Query = "select * from StaffTb1";
            StaffGV.DataSource = Con.GetData(Query);
            StaffGV.DataBind();
        }
        protected void SaveBtn_Click(object sender, EventArgs e)
        {
            try
            {
                string SName = SNameTb.Value;
                string SPhone = SPhoneTb.Value;
                string SGen = SGenCb.SelectedValue;
                string SAdd = SAddressTb.Value;
                string SPass = SPasswordTb.Value;
                string SSalary = SSalaryTb.Value;
                string SDepart = SDepartCb.SelectedValue;

                string Query = "insert into StaffTb1 values('{0}','{1}','{2}','{3}','{4}','{5}','{6}')";
                Query = string.Format(Query, SName, SPhone, SGen, SAdd, SPass,SSalary,SDepart);
                Con.setData(Query);
                ShowStaff();
                //ErrMsg.InnerText = "User Added!!!";
                ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Staff Added successfully','','success')", true);
                SNameTb.Value = "";
                SPhoneTb.Value = "";
                SAddressTb.Value = "";
                SPasswordTb.Value = "";
                SSalaryTb.Value = "";
              //  SDepartTb.Value = "";

            }
            catch (Exception Ex)
            {
                ErrMsg.InnerText = Ex.Message;
            }
        }
        int Key = 0;
        protected void StaffGV_SelectedIndexChanged(object sender, EventArgs e)
        {
            Key = Convert.ToInt32(StaffGV.SelectedRow.Cells[1].Text);
            SNameTb.Value = StaffGV.SelectedRow.Cells[2].Text;
            SPhoneTb.Value = StaffGV.SelectedRow.Cells[3].Text;
            SGenCb.SelectedValue = StaffGV.SelectedRow.Cells[4].Text;            
            SAddressTb.Value = StaffGV.SelectedRow.Cells[5].Text;
            SPasswordTb.Value = StaffGV.SelectedRow.Cells[6].Text;
            SSalaryTb.Value = StaffGV.SelectedRow.Cells[7].Text;
            SDepartCb.SelectedValue = StaffGV.SelectedRow.Cells[8].Text;
        }
        protected void EditBtn_Click(object sender, EventArgs e)
        {
            try
            {
                string SName = SNameTb.Value;
                string SPhone = SPhoneTb.Value;
                string SGen = SGenCb.SelectedValue;
                string SAdd = SAddressTb.Value;
                string SPass = SPasswordTb.Value;
                string SSalary = SSalaryTb.Value;
                string SDepart = SDepartCb.SelectedValue;
                string Query = "update StaffTb1 set SName='{0}', SPhone='{1}',SGen ='{2}', SAdd='{3}',SPass='{4}', SSalary='{5}',SDepart='{6}'  where SId={7}";
                Query = string.Format(Query, SName, SPhone, SGen, SAdd, SPass, SSalary, SDepart, StaffGV.SelectedRow.Cells[1].Text);
                Con.setData(Query);
                ShowStaff();
                //ErrMsg.InnerText = "Updated...";
                ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Staff Updated successfully','','success')", true);
                SNameTb.Value = "";
                SGenCb.SelectedIndex = -1;
                SPhoneTb.Value = "";
                SAddressTb.Value = "";
                SPasswordTb.Value = "";
                SSalaryTb.Value = "";
              //  SDepartTb.Value = "";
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

                string Query = "delete from StaffTb1 where SId={0}";
                Query = string.Format(Query, StaffGV.SelectedRow.Cells[1].Text);
                Con.setData(Query);
                ShowStaff();
                //ErrMsg.InnerText = "Deleted...";
                ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Staff Deleted successfully','','success')", true);
                SNameTb.Value = "";
                SGenCb.SelectedIndex = -1;
                SPhoneTb.Value = "";
                SAddressTb.Value = "";
                SPasswordTb.Value = "";
                SSalaryTb.Value = "";
              //  SDepartTb.Value = "";

            }
            catch (Exception Ex)
            {
                ErrMsg.InnerText = Ex.Message;
            }
        }
    }
}
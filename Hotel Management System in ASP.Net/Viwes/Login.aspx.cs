using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Hotal_Preetsk.Viwes
{
    public partial class Login : System.Web.UI.Page
    {
        Models.Functions Con;
        protected void Page_Load(object sender, EventArgs e)
        {
            Con = new Models.Functions();
            Session["UserName"] = "";
            Session["UId"] = "" ;
        }

        protected void LoginBtn_Click(object sender, EventArgs e)
        {
            // Response.Redirect("Admin/Rooms.aspx");
            if (AdminCd.Checked)
            {
                if (EmailTb.Value == "Admin" && PasswordTb.Value == "8989")
                {
                    Session["UserName"] = "Admin";
                    Response.Redirect("Admin/Rooms.aspx");
                }
                else
                {
                    ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Invalid Admin','','alert')", true);
                }
            }
            else if(UserCd.Checked)
            {
                // Session["UserName"] = "Admin";
                string Query = "Select UId, UName, UPass from UserTb1 where UName = '{0}' and UPass='{1}'";
                Query = string.Format(Query, EmailTb.Value, PasswordTb.Value);
                DataTable dt = Con.GetData(Query);
                if (dt.Rows.Count == 0) {
                    ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Invalid User','','alert')", true);
                }
                else
                {
                    Session["UserName"] = dt.Rows[0][1].ToString();
                    Session["UId"] = Convert.ToInt32(dt.Rows[0][0].ToString());
                    Response.Redirect("User/Booking.aspx");
                }
            }
             else 
            {
                // Session["UserName"] = "staff";
                string Query = "Select SId, SName, SPass from StaffTb1 where SName = '{0}' and SPass='{1}'";
                Query = string.Format(Query, EmailTb.Value, PasswordTb.Value);
                DataTable dt = Con.GetData(Query);
                if (dt.Rows.Count == 0)
                {
                    //ErrMsg.InnerText = "Invalid User!!!";
                    ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('Invalid Staff','','alert')", true);

                }
                else
                {
                    Session["UserName"] = dt.Rows[0][1].ToString();
                    Session["SId"] = Convert.ToInt32(dt.Rows[0][0].ToString());
                    Response.Redirect("Staff/Staff_Login.aspx");
                }
            }
        }
        protected void SignUpBtn_Click(object sender, EventArgs e)
        {
            Response.Redirect("Viwes/SignUp.aspx");
        }
    }
}
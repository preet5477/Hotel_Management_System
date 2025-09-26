using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Hotal_Preetsk.Viwes
{
    public partial class SignUpMaster : System.Web.UI.Page
    {
       
            Models.Functions Con;
        protected void Page_Load(object sender, EventArgs e)
        {
            Con = new Models.Functions();
            
        }

       
        protected void SaveBtn_Click(object sender, EventArgs e)
        {
            try
            {
                string UName = UNameTb.Value;
                string UPhone = PhoneTb.Value;
                string UGen = GenCb.SelectedValue;
                string UAdd = AddressTb.Value;
                string UPass = PasswordTb.Value;
                string Query = "insert into UserTb1 values('{0}','{1}','{2}','{3}','{4}')";
                Query = string.Format(Query, UName, UPhone, UGen, UAdd, UPass);
                Con.setData(Query);

                //ErrMsg.InnerText = "User Added!!!";
                ClientScript.RegisterClientScriptBlock(this.GetType(), "k", "swal('SignUp successfully','','success')", true);

                UNameTb.Value = "";

                PhoneTb.Value = "";
                AddressTb.Value = "";
                PasswordTb.Value = ""; ;

            }
            catch (Exception Ex)
            {
                ErrMsg.InnerText = Ex.Message;
            }
        }
       
       
       
    }
    
}
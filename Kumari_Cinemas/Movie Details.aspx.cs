using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Kumari_Cinemas
{
    public partial class Movie_Details : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AlertPanel.Visible = false;
        }

        private void ShowAlert(string message, bool isError)
        {
            AlertPanel.Visible = true;
            AlertMessage.Text = message;
            AlertPanel.CssClass = isError ? "alert alert-danger alert-dismissible fade show mb-4" : "alert alert-success alert-dismissible fade show mb-4";
        }

        private string GetUserFriendlyErrorMessage(Exception ex)
        {
            string msg = ex.Message;
            if (msg.Contains("ORA-00001"))
                return "The ID you entered is already in use. Please use a unique ID.";
            if (msg.Contains("ORA-02291"))
                return "A related record does not exist. Please check your related IDs.";
            if (msg.Contains("ORA-02292"))
                return "Cannot delete this record because it is referenced by other records.";
            if (msg.Contains("ORA-01400"))
                return "A required field cannot be empty.";
            if (msg.Contains("ORA-01861") || msg.Contains("ORA-01843"))
                return "Invalid date format.";
            return "Database Error: " + msg;
        }

        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                e.KeepInInsertMode = true;
                ShowAlert(GetUserFriendlyErrorMessage(e.Exception), true);
            }
            else
            {
                ShowAlert("Record added successfully!", false);
            }
        }

        protected void GridView1_RowUpdated(object sender, GridViewUpdatedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                e.KeepInEditMode = true;
                ShowAlert(GetUserFriendlyErrorMessage(e.Exception), true);
            }
            else
            {
                ShowAlert("Record updated successfully!", false);
            }
        }

        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                ShowAlert(GetUserFriendlyErrorMessage(e.Exception), true);
            }
            else
            {
                ShowAlert("Record deleted successfully!", false);
            }
        }
    }
}
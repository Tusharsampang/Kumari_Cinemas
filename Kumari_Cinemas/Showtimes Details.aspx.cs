using System;
using System.Web.UI.WebControls;

namespace Kumari_Cinemas
{
    public partial class Showtimes_Details : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AlertPanel.Visible = false;
        }

        private void ShowAlert(string message, bool isError)
        {
            AlertPanel.Visible = true;
            AlertMessage.Text = message;
            AlertPanel.CssClass = isError
                ? "alert alert-danger alert-dismissible fade show mb-4"
                : "alert alert-success alert-dismissible fade show mb-4";
        }

        private string GetUserFriendlyErrorMessage(Exception ex)
        {
            string msg = ex.Message;
            if (msg.Contains("ORA-00001"))
                return "That Show ID is already in use. Please use a unique Show ID.";
            if (msg.Contains("ORA-02291"))
                return "The Movie ID or Hall ID you entered does not exist. Please verify the related IDs.";
            if (msg.Contains("ORA-02292"))
                return "Cannot delete this showtime because there are bookings linked to it.";
            if (msg.Contains("ORA-01400"))
                return "A required field is empty. Please fill in all required fields.";
            if (msg.Contains("ORA-01861") || msg.Contains("ORA-01843"))
                return "Invalid date format. Please enter the date in the correct format (MM/DD/YYYY).";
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
                ShowAlert("Showtime added successfully!", false);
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
                ShowAlert("Showtime updated successfully!", false);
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
                ShowAlert("Showtime deleted successfully!", false);
            }
        }
    }
}
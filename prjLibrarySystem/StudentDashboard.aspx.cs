using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace prjLibrarySystem
{
    public partial class StudentDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["Username"] == null || Session["UserRole"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // Check if user is student
            if (Session["UserRole"].ToString() != "Student")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            lblStudentName.Text = Session["Username"].ToString();

            if (!IsPostBack)
            {
                LoadStudentStatistics();
                LoadAvailableBooks();
                LoadMyBooks();
            }
        }

        private void LoadStudentStatistics()
        {
            try
            {
                // Demo data - in real app, this would query database
                lblAvailableBooks.Text = "8";
                lblBorrowedBooks.Text = "2";
                lblOverdueBooks.Text = "0";
                lblTotalBorrowed.Text = "5";
            }
            catch (Exception ex)
            {
                // Handle errors gracefully
                lblAvailableBooks.Text = "0";
                lblBorrowedBooks.Text = "0";
                lblOverdueBooks.Text = "0";
                lblTotalBorrowed.Text = "0";
            }
        }

        private void LoadAvailableBooks()
        {
            try
            {
                // Create sample data for demonstration
                DataTable dt = new DataTable();
                dt.Columns.Add("BookId");
                dt.Columns.Add("Title");
                dt.Columns.Add("Author");
                dt.Columns.Add("Category");
                dt.Columns.Add("AvailableCopies");
                dt.Columns.Add("TotalCopies");
                
                dt.Rows.Add(1, "Effective Java", "Joshua Bloch", "Technology", 5, 5);
                dt.Rows.Add(2, "Clean Code", "Robert C. Martin", "Technology", 3, 3);
                dt.Rows.Add(3, "Code Complete", "Steve McConnell", "Technology", 4, 4);
                dt.Rows.Add(4, "Design Patterns", "Erich Gamma", "Technology", 2, 2);
                dt.Rows.Add(5, "Python Crash Course", "Eric Matthes", "Technology", 6, 6);
                dt.Rows.Add(6, "Learning JavaScript", "Ethan Brown", "Technology", 4, 4);
                dt.Rows.Add(7, "The C++ Programming Language", "Bjarne Stroustrup", "Technology", 3, 3);
                dt.Rows.Add(8, "Fluent Python", "Luciano Ramalho", "Technology", 2, 2);
                
                // Apply search filter if exists
                if (!string.IsNullOrEmpty(txtSearchBooks.Text))
                {
                    var filteredRows = dt.AsEnumerable()
                        .Where(row => row.Field<string>("Title").IndexOf(txtSearchBooks.Text, StringComparison.OrdinalIgnoreCase) >= 0 ||
                                   row.Field<string>("Author").IndexOf(txtSearchBooks.Text, StringComparison.OrdinalIgnoreCase) >= 0)
                        .CopyToDataTable();
                    dt = filteredRows;
                }
                
                // Apply category filter if selected
                if (!string.IsNullOrEmpty(ddlCategory.SelectedValue))
                {
                    var filteredRows = dt.AsEnumerable()
                        .Where(row => row.Field<string>("Category") == ddlCategory.SelectedValue)
                        .CopyToDataTable();
                    dt = filteredRows;
                }
                
                gvAvailableBooks.DataSource = dt;
                gvAvailableBooks.DataBind();
            }
            catch (Exception ex)
            {
                // Handle errors gracefully
                gvAvailableBooks.DataSource = null;
                gvAvailableBooks.DataBind();
            }
        }

        private void LoadMyBooks()
        {
            try
            {
                // Create sample data for demonstration
                DataTable dt = new DataTable();
                dt.Columns.Add("LoanId");
                dt.Columns.Add("BookId");
                dt.Columns.Add("Title");
                dt.Columns.Add("Author");
                dt.Columns.Add("BorrowDate");
                dt.Columns.Add("DueDate");
                dt.Columns.Add("ReturnDate");
                
                string username = Session["Username"].ToString();
                DateTime today = DateTime.Now;
                
                // Sample borrowed books for the current student
                dt.Rows.Add(1, 1, "Effective Java", "Joshua Bloch", today.AddDays(-10), today.AddDays(4), DBNull.Value);
                dt.Rows.Add(2, 3, "Code Complete", "Steve McConnell", today.AddDays(-5), today.AddDays(9), DBNull.Value);
                
                gvMyBooks.DataSource = dt;
                gvMyBooks.DataBind();
            }
            catch (Exception ex)
            {
                // Handle errors gracefully
                gvMyBooks.DataSource = null;
                gvMyBooks.DataBind();
            }
        }

        protected string GetStatusBadgeClass(object dueDate)
        {
            DateTime due = Convert.ToDateTime(dueDate);
            if (due < DateTime.Now)
                return "bg-danger";
            else if (due <= DateTime.Now.AddDays(3))
                return "bg-warning";
            else
                return "bg-success";
        }

        protected string GetBookStatus(object dueDate)
        {
            DateTime due = Convert.ToDateTime(dueDate);
            if (due < DateTime.Now)
                return "Overdue";
            else if (due <= DateTime.Now.AddDays(3))
                return "Due Soon";
            else
                return "On Time";
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadStudentStatistics();
            LoadAvailableBooks();
            LoadMyBooks();
        }

        protected void btnSearchBooks_Click(object sender, EventArgs e)
        {
            LoadAvailableBooks();
        }

        protected void txtSearchBooks_TextChanged(object sender, EventArgs e)
        {
            LoadAvailableBooks();
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadAvailableBooks();
        }

        protected void gvAvailableBooks_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvAvailableBooks.PageIndex = e.NewPageIndex;
            LoadAvailableBooks();
        }

        protected void gvAvailableBooks_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "BorrowBook")
            {
                int bookId = Convert.ToInt32(e.CommandArgument);
                BorrowBook(bookId);
            }
        }

        private void BorrowBook(int bookId)
        {
            try
            {
                // In real app, this would:
                // 1. Check if student has reached borrowing limit
                // 2. Check if book is available
                // 3. Create loan record in database
                // 4. Update book available copies
                
                // For demo, we'll show a success message
                string script = $"alert('Book borrowed successfully! Due date: {DateTime.Now.AddDays(14):MM/dd/yyyy}');";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "borrowSuccess", script, true);
                
                // Refresh the data
                LoadStudentStatistics();
                LoadAvailableBooks();
                LoadMyBooks();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "borrowError", "alert('Error borrowing book. Please try again.');", true);
            }
        }

        protected void gvMyBooks_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvMyBooks.PageIndex = e.NewPageIndex;
            LoadMyBooks();
        }

        protected void gvMyBooks_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ReturnBook")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                ReturnBook(loanId);
            }
        }

        private void ReturnBook(int loanId)
        {
            try
            {
                // In real app, this would:
                // 1. Update loan record with return date
                // 2. Calculate fine if overdue
                // 3. Update book available copies
                
                // For demo, we'll show a success message
                string script = "alert('Book returned successfully!');";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "returnSuccess", script, true);
                
                // Refresh the data
                LoadStudentStatistics();
                LoadAvailableBooks();
                LoadMyBooks();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "returnError", "alert('Error returning book. Please try again.');", true);
            }
        }
    }
}

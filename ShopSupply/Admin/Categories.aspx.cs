using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class Categories : Page
    {
        Admin_bl admin;
        DataSet ds;

        void startconn()
        {
            admin = new Admin_bl();
            admin.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "admin")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            litPendingShopBadge.Text = GetPendingShopCount();
            fillgrid();
        }

        string GetPendingShopCount()
        {
            startconn();
            return admin.selectPendingShopCount().ToString();
        }

        void fillgrid()
        {
            startconn();
            ds = admin.selectAllCategories();
            gvCategories.DataSource = ds;
            gvCategories.DataBind();
        }

        void filldata()
        {
            int catId = Convert.ToInt32(ViewState["id"]);
            startconn();
            ds = admin.selectCategoryById(catId);
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                txtCatName.Text = ds.Tables[0].Rows[0]["Name"].ToString();
                string unit = ds.Tables[0].Rows[0]["DefaultUnit"].ToString();
                if (ddlDefaultUnit.Items.FindByValue(unit) != null) ddlDefaultUnit.SelectedValue = unit;
                txtThreshold.Text = ds.Tables[0].Rows[0]["Threshold"].ToString();
                chkCatActive.Checked = Convert.ToBoolean(ds.Tables[0].Rows[0]["IsActive"]);
                litFormTitle.Text = "Edit Category: " + ds.Tables[0].Rows[0]["Name"].ToString();
            }
        }

        void clear()
        {
            txtCatName.Text = "";
            txtThreshold.Text = "5";
            chkCatActive.Checked = true;
            hfEditCatId.Value = "";
            ViewState["id"] = null;
            litFormTitle.Text = "Add New Category";
        }

        protected void btnSaveCategory_Click(object sender, EventArgs e)
        {
            string name = txtCatName.Text.Trim();
            if (string.IsNullOrEmpty(name)) return;

            int threshold;
            if (!int.TryParse(txtThreshold.Text.Trim(), out threshold) || threshold < 1) threshold = 5;

            startconn();
            int editId = 0;
            if (int.TryParse(hfEditCatId.Value, out editId) && editId > 0)
            {
                admin.updateCategory(editId, name, ddlDefaultUnit.SelectedValue, threshold, chkCatActive.Checked);
                lblCatStatus.Text = "Category '" + Server.HtmlEncode(name) + "' updated.";
            }
            else
            {
                admin.insertCategory(name, ddlDefaultUnit.SelectedValue, threshold, chkCatActive.Checked);
                lblCatStatus.Text = "Category '" + Server.HtmlEncode(name) + "' added.";
            }

            lblCatStatus.Visible = true;
            clear();
            fillgrid();
        }

        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;

            if (e.CommandName == "EditCat")
            {
                ViewState["id"] = id;
                hfEditCatId.Value = id.ToString();
                filldata();
            }
            else if (e.CommandName == "ToggleCat")
            {
                startconn();
                admin.toggleCategory(id);
                lblCatStatus.Text = "Category #" + id + " status toggled.";
                lblCatStatus.Visible = true;
                fillgrid();
            }
        }
    }
}

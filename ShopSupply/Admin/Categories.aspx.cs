using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class Categories : Page
    {
        [Serializable]
        public class CategoryItem
        {
            public string CatId { get; set; }
            public string Name { get; set; }
            public string DefaultUnit { get; set; }
            public int Threshold { get; set; }
            public int ListingCount { get; set; }
            public bool IsActive { get; set; }
        }

        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Session["UserId"] = "admin_01";
                Session["ShopName"] = "ShopSupply Admin";
                Session["OwnerName"] = "Platform Admin";
            }
            if (Session["Role"] == null)
            {
                Session["Role"] = "Admin";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
            }
        }

        private List<CategoryItem> GetInitialCategories()
        {
            return new List<CategoryItem>
            {
                new CategoryItem { CatId = "CAT-1", Name = "Packaging / Caps", DefaultUnit = "Pieces / Caps", Threshold = 5, ListingCount = 46, IsActive = true },
                new CategoryItem { CatId = "CAT-2", Name = "Beverages", DefaultUnit = "Boxes", Threshold = 4, ListingCount = 62, IsActive = true },
                new CategoryItem { CatId = "CAT-3", Name = "Grocery & Staples", DefaultUnit = "Kg", Threshold = 10, ListingCount = 94, IsActive = true },
                new CategoryItem { CatId = "CAT-4", Name = "Household & Cleaning", DefaultUnit = "Liters", Threshold = 5, ListingCount = 28, IsActive = true }
            };
        }

        private void BindCategories()
        {
            var list = ViewState["AdminCategories"] as List<CategoryItem>;
            if (list == null)
            {
                list = GetInitialCategories();
                ViewState["AdminCategories"] = list;
            }
            gvCategories.DataSource = list;
            gvCategories.DataBind();
        }

        protected void btnSaveCategory_Click(object sender, EventArgs e)
        {
            string name = txtCatName.Text.Trim();
            if (string.IsNullOrEmpty(name)) return;

            int threshold;
            if (!int.TryParse(txtThreshold.Text.Trim(), out threshold) || threshold < 1) threshold = 5;

            var list = ViewState["AdminCategories"] as List<CategoryItem> ?? GetInitialCategories();
            string editId = hfEditCatId.Value;

            if (!string.IsNullOrEmpty(editId))
            {
                var existing = list.Find(c => c.CatId == editId);
                if (existing != null)
                {
                    existing.Name = name;
                    existing.DefaultUnit = ddlDefaultUnit.SelectedValue;
                    existing.Threshold = threshold;
                    existing.IsActive = chkCatActive.Checked;
                    lblCatStatus.Text = "Category '" + name + "' updated.";
                }
                hfEditCatId.Value = "";
                litFormTitle.Text = "Add New Category";
            }
            else
            {
                list.Add(new CategoryItem
                {
                    CatId = "CAT-" + (list.Count + 1),
                    Name = name,
                    DefaultUnit = ddlDefaultUnit.SelectedValue,
                    Threshold = threshold,
                    ListingCount = 0,
                    IsActive = chkCatActive.Checked
                });
                lblCatStatus.Text = "Category '" + name + "' added.";
            }

            txtCatName.Text = "";
            txtThreshold.Text = "5";
            lblCatStatus.Visible = true;
            ViewState["AdminCategories"] = list;
            BindCategories();
        }

        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string id = e.CommandArgument != null ? e.CommandArgument.ToString() : "";
            var list = ViewState["AdminCategories"] as List<CategoryItem> ?? GetInitialCategories();
            var item = list.Find(c => c.CatId == id);
            if (item == null) return;

            if (e.CommandName == "EditCat")
            {
                hfEditCatId.Value = item.CatId;
                txtCatName.Text = item.Name;
                if (ddlDefaultUnit.Items.FindByValue(item.DefaultUnit) != null) ddlDefaultUnit.SelectedValue = item.DefaultUnit;
                txtThreshold.Text = item.Threshold.ToString();
                chkCatActive.Checked = item.IsActive;
                litFormTitle.Text = "Edit Category: " + item.Name;
            }
            else if (e.CommandName == "ToggleCat")
            {
                item.IsActive = !item.IsActive;
                lblCatStatus.Text = item.Name + " is now " + (item.IsActive ? "Active" : "Paused") + ".";
                lblCatStatus.Visible = true;
                ViewState["AdminCategories"] = list;
                BindCategories();
            }
        }
    }
}

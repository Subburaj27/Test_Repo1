using System;
using System.Collections.Generic;
using System.Web.UI;
using Telerik.Web.UI;

public partial class Test : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGridData();
        }
    }

    protected void RadButton1_Click(object sender, EventArgs e)
    {
        // Handle button click event
        RadComboBox1.SelectedIndex = 0;
    }

    protected void RadComboBox1_SelectedIndexChanged(object sender, RadComboBoxSelectedIndexChangedEventArgs e)
    {
        // Handle combo box selection change
        System.Diagnostics.Debug.WriteLine("Selected value: " + e.Value);
    }

    private void BindGridData()
    {
        // Sample data for the grid
        List<GridItem> gridData = new List<GridItem>
        {
            new GridItem { Name = "Item 1", Value = "Value 1" },
            new GridItem { Name = "Item 2", Value = "Value 2" },
            new GridItem { Name = "Item 3", Value = "Value 3" }
        };

        RadGrid1.DataSource = gridData;
        RadGrid1.DataBind();
    }

    public class GridItem
    {
        public string Name { get; set; }
        public string Value { get; set; }
    }
}

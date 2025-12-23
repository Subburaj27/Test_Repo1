<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Register Assembly="Telerik.Web.UI" Namespace="Telerik.Web.UI" TagPrefix="telerik" %>

<!DOCTYPE html>
<html>
<head>
    <title>Hello World</title>
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: Arial, sans-serif;
        }
        .container {
            text-align: center;
            background: white;
            padding: 50px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }
        h1 {
            color: #333;
            margin: 0;
        }
        p {
            color: #666;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <telerik:RadScriptManager ID="RadScriptManager1" runat="server"></telerik:RadScriptManager>
        
        <div class="container">
            <h1>Hello World! 👋</h1>
            <p>Welcome to ASP.NET with Telerik Controls</p>
            <p><% Response.Write("Current time: " + DateTime.Now.ToString()); %></p>
            
            <div style="margin-top: 30px;">
                <telerik:RadComboBox ID="RadComboBox1" runat="server" DefaultMessage="Select an option" OnSelectedIndexChanged="RadComboBox1_SelectedIndexChanged">
                    <Items>
                        <telerik:RadComboBoxItem Text="Option 1" Value="1" />
                        <telerik:RadComboBoxItem Text="Option 2" Value="2" />
                        <telerik:RadComboBoxItem Text="Option 3" Value="3" />
                    </Items>
                </telerik:RadComboBox>
            </div>
            
            <div style="margin-top: 20px;">
                <telerik:RadButton ID="RadButton1" runat="server" Text="Click Me" OnClick="RadButton1_Click" />
            </div>
            
            <div style="margin-top: 20px;">
                <telerik:RadGrid ID="RadGrid1" runat="server" AutoGenerateColumns="true">
                    <MasterTableView>
                        <Columns>
                            <telerik:GridBoundColumn DataField="Name" HeaderText="Name" />
                            <telerik:GridBoundColumn DataField="Value" HeaderText="Value" />
                        </Columns>
                    </MasterTableView>
                </telerik:RadGrid>
            </div>
        </div>
    </form>
</body>
</html>

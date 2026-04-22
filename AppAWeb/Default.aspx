<%-- LƯU Ý QUAN TRỌNG: Phải có thuộc tính Async="true" để sử dụng await HttpClient --%>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AppAWeb.Default" Async="true" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>AppA - Client</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .container { border: 1px solid #ccc; padding: 20px; width: 400px; background-color: #eef7ff; }
        input[type="text"], input[type="submit"] { margin-bottom: 10px; padding: 5px; width: 90%; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2 style="color: darkgreen;">AppA - Client</h2>
            
            <label>Tên SP:</label>
            <br />
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <br />
            
            <label>Giá SP:</label>
            <br />
            <asp:TextBox ID="txtPrice" runat="server"></asp:TextBox>
            <br /><br />

            <asp:Button ID="btnSend" runat="server" Text="Gửi qua HTTP sang AppB" OnClick="btnSend_Click" BackColor="#008CBA" ForeColor="White" BorderStyle="None" Height="30px" />
            
            <hr />
            <p style="font-weight: bold;">Kết quả từ Server:</p>
            <asp:Label ID="lblResult" runat="server" Text="..." ForeColor="Blue"></asp:Label>
        </div>
    </form>
</body>
</html>
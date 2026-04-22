<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AppBWeb.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>AppB - Server</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .container { border: 1px solid #ccc; padding: 20px; width: 400px; background-color: #f9f9f9; }
        input[type="text"], input[type="submit"] { margin-top: 5px; margin-bottom: 10px; padding: 5px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2 style="color: blue;">AppB - Server IIS</h2>
            
            <p style="font-weight: bold;">Thông tin nhận từ Client:</p>
            <asp:Label ID="lblInfo" runat="server" Text="Chưa có dữ liệu từ Client..." ForeColor="Red"></asp:Label>
            
            <hr />
            <p>Nhập phản hồi thủ công:</p>
            <asp:TextBox ID="txtFeedback" runat="server" Width="200px" placeholder="Nhập phản hồi..."></asp:TextBox>
            <br />
            <asp:Button ID="btnSendBack" runat="server" Text="Gửi phản hồi" OnClick="btnSendBack_Click" BackColor="#4CAF50" ForeColor="White" BorderStyle="None" Padding="10" />
            
            <br /><br />
            <asp:Label ID="lblResponse" runat="server" Font-Italic="true"></asp:Label>
        </div>
    </form>
</body>
</html>
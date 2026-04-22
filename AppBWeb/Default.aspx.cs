using System;

namespace AppBWeb
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Lấy dữ liệu từ QueryString do AppA truyền lên
            string name = Request.QueryString["name"];
            string price = Request.QueryString["price"];

            // Nếu có dữ liệu thì hiển thị
            if (!IsPostBack && !string.IsNullOrEmpty(name) && !string.IsNullOrEmpty(price))
            {
                lblInfo.Text = $"Sản phẩm: <b>{name}</b>, Giá: <b>{price}</b>";

                // MỞ RỘNG TỐI ƯU: 
                // Do HTTP Request từ AppA (HttpClient) sẽ nhận response ngay lập tức và không chờ
                // người dùng click nút "Gửi phản hồi" trên màn hình Server.
                // Đoạn code dưới đây tự động phản hồi một chuỗi text để AppA có thể đọc được ngay.
                string autoResponseText = $"[Tự động] Đã tiếp nhận SP: {name} giá {price} vào lúc {DateTime.Now.ToString("HH:mm:ss")}";

                // Trả về thẳng cho HttpClient của AppA thay vì trả về giao diện HTML
                Response.Clear();
                Response.Write(autoResponseText);
                Response.End();
            }
        }

        protected void btnSendBack_Click(object sender, EventArgs e)
        {
            // Code này hoạt động khi mở AppB trên trình duyệt và tự bấm nút
            string feedback = txtFeedback.Text;
            lblResponse.Text = "Phản hồi đã gửi: " + feedback;

            // Trả phản hồi ra Response (Mô phỏng như tài liệu yêu cầu)
            Response.Clear();
            Response.Write(feedback);
            Response.End();
        }
    }
}
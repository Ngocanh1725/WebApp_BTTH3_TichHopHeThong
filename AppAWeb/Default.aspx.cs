using System;
using System.Net.Http;
using System.Threading.Tasks;

namespace AppAWeb
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // Đánh dấu phương thức là async để dùng await
        protected async void btnSend_Click(object sender, EventArgs e)
        {
            string name = txtName.Text;
            string price = txtPrice.Text;

            // Đảm bảo URL này khớp với Alias bạn cấu hình trong IIS cho AppB
            string url = $"http://localhost/AppBWeb/Default.aspx?name={name}&price={price}";

            try
            {
                // Sử dụng HttpClient để gọi API (GET Request)
                using (HttpClient client = new HttpClient())
                {
                    lblResult.Text = "Đang gửi yêu cầu đến AppB...";

                    // Thực hiện gửi HTTP GET và đợi kết quả dạng string
                    string response = await client.GetStringAsync(url);

                    // Hiển thị kết quả nhận được
                    lblResult.Text = "Phản hồi từ AppB: " + response;
                }
            }
            catch (Exception ex)
            {
                lblResult.Text = "Lỗi kết nối: " + ex.Message;
            }
        }
    }
}
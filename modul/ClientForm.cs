using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using MySql.Data.MySqlClient;

namespace modul
{
    public partial class ClientForm : Form
    {
        public ClientForm()
        {
            InitializeComponent();
            LoadProduct();
        }
        private void LoadProduct()
        {
            string query = @"SELECT
                p.idproduct,
                p.art,
                p.name,
                c.name,
                p.decript,
                m.name,
                pro.name,
                p.price,
                p.sela,
                p.ostatok,
                u.name
                       
        FROM product p
        LEFT JOIN category c ON p.category_id = c.idcategory
        LEFT JOIN manufacturer m ON p.manuf_id = m.idmanufacturer
        LEFT JOIN provider pro ON p.provider_id = pro.idprovider
        LEFT JOIN unit u ON p.unit_id = u.idunit
        ";

            DB db = DB.GetInstance();
            MySqlDataAdapter adapter = new MySqlDataAdapter(query, db.GetConnection());
            DataTable dt = new DataTable();
            adapter.Fill(dt);

            dataGridView1.DataSource = dt;

        }
        private void bClose_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}

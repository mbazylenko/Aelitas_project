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
    public partial class OrderForm : Form
    {
        public OrderForm()
        {
            InitializeComponent();
            LoadProduct();
        }
        private void LoadProduct()
        {
            string query = @"SELECT
                o.idorder,
                o.art,
                c.full_name,
                s.name,
                o.pick_up_point,
                o.date_order,
                o.date_delivery,
                o.quantity
             FROM order_prod o
        LEFT JOIN client c ON o.client_id = c.idclient
        LEFT JOIN status s ON o.status_id = s.idstatus
        LEFT JOIN product pro ON o.structure_order_id = pro.idproduct";

                
                       
       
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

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
    public partial class ManagerForm : Form
    {
        public ManagerForm()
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

        private void bOrderForm_Click(object sender, EventArgs e)
        {
            OrderForm orderForm = new OrderForm();
            orderForm.ShowDialog();
        }

        private void txtSearch_TextChanged(object sender, EventArgs e)
        {
            (dataGridView1.DataSource as DataTable).DefaultView.RowFilter =
                   $"name LIKE '%{txtSearch.Text}%'";
        }

        private void txtSort_TextChanged(object sender, EventArgs e)
        {
            //сортировка по названию строки
            string col = txtSort.Text;

            if (dataGridView1.Columns.Contains(col))
            {
                dataGridView1.Sort(
                    dataGridView1.Columns[col],
                    ListSortDirection.Ascending);
            }
        }

        private void tbPoisk_TextChanged(object sender, EventArgs e)
        {
            // поиск

            (dataGridView1.DataSource as DataTable).DefaultView.RowFilter =
                     $"art LIKE '%{tbPoisk.Text}%'";
        }
    }
}

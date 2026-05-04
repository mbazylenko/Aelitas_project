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
    public partial class MainForm : Form
    {
        public MainForm()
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
       
     

        private void bSave_Click(object sender, EventArgs e)
        {
            if (new AddForm(-1).ShowDialog() == DialogResult.OK)
                MessageBox.Show("Успешно добавлено!");
            LoadProduct();

        }

        private void txtSearch_TextChanged_1(object sender, EventArgs e)
        {
            (dataGridView1.DataSource as DataTable).DefaultView.RowFilter =
                   $"name LIKE '%{txtSearch.Text}%'";
        }

        private void txtSort_TextChanged_1(object sender, EventArgs e)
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

        private void bDelete_Click(object sender, EventArgs e)
        {
            // удаление работает, но то что находится  в заказе не удаляет
            if (dataGridView1.SelectedRows.Count == 0)
            {
                MessageBox.Show("Выберите строку");
                return;
            }
            int id = (int)dataGridView1.SelectedRows[0].Cells["idproduct"].Value;

            if (MessageBox.Show("Удалить?", "", MessageBoxButtons.YesNo) != DialogResult.Yes)
                return;

            DB db = DB.GetInstance();
            MySqlCommand command = new MySqlCommand(
                "DELETE FROM product WHERE idproduct = @id",
                db.GetConnection());

            command.Parameters.AddWithValue("id", id);


            db.OpenConnection();
            command.ExecuteNonQuery();
            db.CloseConnection();

            LoadProduct();

        }

        private void bEdit_Click(object sender, EventArgs e)
        {
            if (dataGridView1.CurrentRow == null)
            {
                MessageBox.Show("Выберите строку!");
                return;
            }

            if (dataGridView1.CurrentRow != null)
            {
                int id = Convert.ToInt32(
                    dataGridView1.CurrentRow.Cells["idproduct"].Value);

                if (new AddForm(id).ShowDialog() == DialogResult.OK)
                    LoadProduct();
            }


        }

       
    }
}

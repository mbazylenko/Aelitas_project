using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using MySql.Data.MySqlClient;

namespace modul
{
    public partial class AddForm : Form
    {
        int id;
        public AddForm(int _id)
        {
            InitializeComponent();
            id = _id;
            LoadCombos(); //для загрузки комбобоксов

            if (id > 0)
                LoadProduct(); 

        }
        // загрузка комбобоксов
        void LoadCombos()
        {
            DB db = DB.GetInstance();

            DataTable dt1 = new DataTable();
            new MySqlDataAdapter(
                "SELECT idprovider, name FROM provider",
                db.GetConnection()).Fill(dt1);
            cbProvider.DataSource = dt1;

            DataTable dt2= new DataTable();
            new MySqlDataAdapter(
                "SELECT idmanufacturer, name FROM manufacturer",
                db.GetConnection()).Fill(dt2);
            cbManufac.DataSource = dt2;

            DataTable dt3 = new DataTable();
            new MySqlDataAdapter(
                "SELECT idcategory, name FROM category",
                db.GetConnection()).Fill(dt3);
            cbCategory.DataSource = dt3;

            DataTable dt4 = new DataTable();
            new MySqlDataAdapter(
                "SELECT idunit, name FROM unit",
                db.GetConnection()).Fill(dt4);
            cbUnit.DataSource = dt4;



            cbProvider.DisplayMember = "name";
            cbProvider.ValueMember = "idprovider";

            cbManufac.DisplayMember = "name";
            cbManufac.ValueMember = "idmanufacturer";

            cbCategory.DisplayMember = "name";
            cbCategory.ValueMember = "idcategory";

            cbUnit.DisplayMember = "name";
            cbUnit.ValueMember = "idunit";
        }
        void LoadProduct()
        {
            DB db = DB.GetInstance();

            var cmd = new MySqlCommand(
                "SELECT * FROM product WHERE idproduct=@id",
                db.GetConnection());

            cmd.Parameters.AddWithValue("@id", id);

            db.OpenConnection();
            var r = cmd.ExecuteReader();

            if (r.Read())
            {
                tbArt.Text = r["art"].ToString();
                tbNameProduct.Text = r["name"].ToString();
                tbDescr.Text = r["decript"].ToString();
                tbPrice.Text = r["price"].ToString();
                tbSela.Text = r["sela"].ToString();
                tOstatok.Text = r["ostatok"].ToString();
               

                cbCategory.SelectedValue = r["category_id"];
                cbManufac.SelectedValue = r["manuf_id"];
                cbProvider.SelectedValue = r["provider_id"];
                cbUnit.SelectedValue = r["unit_id"];

            }

            db.CloseConnection();
        }


        private void bSaveEditSave_Click(object sender, EventArgs e)
        {

            DB db = DB.GetInstance();
            db.OpenConnection();

            string q = id > 0
                ? "UPDATE product SET art=@a, name=@p, category_id=@c, decript=@d, manuf_id=@m, provider_id=@pro, price=@pri, sela=@s, ostatok=@o, unit_id=@u WHERE idproduct=@id"
                : "INSERT INTO product (art, name, category_id, decript, manuf_id, provider_id, price, sela, ostatok, unit_id) VALUES (@a,@p,@c,@d,@m,@pro,@pri,@s,@o,@u)";

            var cmd = new MySqlCommand(q, db.GetConnection());

            cmd.Parameters.AddWithValue("@a", tbArt.Text);
            cmd.Parameters.AddWithValue("@p", tbNameProduct.Text);
            cmd.Parameters.AddWithValue("@c", cbCategory.SelectedValue);
            
            cmd.Parameters.AddWithValue("@d", tbDescr.Text);
            cmd.Parameters.AddWithValue("@m", cbManufac.SelectedValue);
            cmd.Parameters.AddWithValue("@pro", cbProvider.SelectedValue);
            cmd.Parameters.AddWithValue("@pri", tbPrice.Text);
            cmd.Parameters.AddWithValue("@s", tbSela.Text);
            cmd.Parameters.AddWithValue("@o", tOstatok.Text);
            cmd.Parameters.AddWithValue("@u", cbUnit.SelectedValue);
           
            
           

            if (id > 0)
                cmd.Parameters.AddWithValue("@id", id);

            cmd.ExecuteNonQuery();
            db.CloseConnection();

            DialogResult = DialogResult.OK;
            Close();

        }

       

        private void button1_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}

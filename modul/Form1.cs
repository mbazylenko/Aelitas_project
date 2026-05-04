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
using MySqlX.XDevAPI.Common;

namespace modul
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            string login = tbLogin.Text;
            string password = tbPassword.Text;

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password))
            {
                MessageBox.Show("Веедите логин и пароль");
                return;
            }

            var db = DB.GetInstance();
            var connection = db.GetConnection();

            string query = ("SELECT role_id FROM client WHERE login=@login AND password=@password");

            using (var command = new MySqlCommand(query, connection))
            {
                command.Parameters.AddWithValue("@login", login);
                command.Parameters.AddWithValue("@password", password);

                object result = command.ExecuteScalar();

                if (result != null && int.TryParse(result.ToString(), out int id))
                {
                    switch (id)
                    {
                        case 1:
                            new MainForm().Show();
                            break;
                        case 2:
                            new ManagerForm().Show();
                            break;
                        case 3:
                            new ClientForm().Show();
                            break;
                        default:
                            MessageBox.Show("Неизвестаня роль");
                            return;

                    }
                    this.Hide();
                }
                else
                {
                    MessageBox.Show("Неправильный логин или пароль");
                }

            }
        }

    }
}

using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace flower_nursery
{
    public class main : connection
    {
        public void insertcategory(string cname, byte[] imgbyte)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO category (cname,cimage,status)VALUES(@cname,@imgbyte,1)", sqlcon);
            cmd.Parameters.AddWithValue("@cname", cname);
            cmd.Parameters.AddWithValue("@imgbyte", imgbyte);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }



        public void updatecategory(string cname, byte[] imgbyte, string cid)
        {
            if (imgbyte != null)
            {
                SqlCommand cmd = new SqlCommand("update category set cname = @cname, cimage = @imgbyte where cid = @cid", sqlcon);
                cmd.Parameters.AddWithValue("@cname", cname);
                cmd.Parameters.AddWithValue("@imgbyte", imgbyte);
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.ExecuteNonQuery();
            }
            else
            {
                SqlCommand cmd = new SqlCommand("update category set cname = @cname where cid = @cid", sqlcon);
                cmd.Parameters.AddWithValue("@cname", cname);

                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.ExecuteNonQuery();
                sqlcon.Close();
            }


        }
        public void deletecategory(string cid)
        {
            SqlCommand cmd = new SqlCommand("update category set status=2 where cid = @cid", sqlcon);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public void insertplant(string pname, string cid, string price, string desc, byte[] imgbyte, string stock)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO plants (pname,cid,price,image,status,description,stock)VALUES(@pname,@cid,@price,@imgbyte,1,@desc,@stock)", sqlcon);
            cmd.Parameters.AddWithValue("@pname", pname);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@price", price);
            cmd.Parameters.AddWithValue("@imgbyte", imgbyte);
            cmd.Parameters.AddWithValue("@desc", desc);
            cmd.Parameters.AddWithValue("@stock", stock);
            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }
        public void updateplant(string pname, string cid, string price, byte[] imgbyte, string desc, string stock, string pid)
        {
            if (imgbyte != null)
            {
                SqlCommand cmd = new SqlCommand("update plants set pname = @pname,cid=@cid,price=@price, image = @imgbyte,description=@desc,stock=@stock where pid = @pid", sqlcon);
                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@imgbyte", imgbyte);
                cmd.Parameters.AddWithValue("@desc", desc);
                cmd.Parameters.AddWithValue("@stock", stock);
                cmd.Parameters.AddWithValue("@pid", pid);
                cmd.ExecuteNonQuery();
            }
            else
            {
                SqlCommand cmd = new SqlCommand("update plants set pname = @pname,cid=@cid,price=@price,description=@desc,stock=@stock where pid = @pid", sqlcon);
                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@desc", desc);
                cmd.Parameters.AddWithValue("@stock", stock);
                cmd.Parameters.AddWithValue("@pid", pid);
                cmd.ExecuteNonQuery();
            }
        }
        public void deleteplant(string pid)
        {
            SqlCommand cmd = new SqlCommand("update plants set status=2 where pid = @pid", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.ExecuteNonQuery();

        }

        internal DataTable getdata()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where status=1", sqlcon);
            adpt.Fill(dt);
            return dt;

        }
        internal DataTable getdataplants()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where status=1", sqlcon);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getdetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getplantdetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        public void insertreg(string fullname, string email, string phn, string password)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO registration (fullname,email,phn,password,status)VALUES(@fullname,@email,@phn,@password,1)", sqlcon);
            cmd.Parameters.AddWithValue("@fullname", fullname);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@phn", phn);
            cmd.Parameters.AddWithValue("@password", password);
            cmd.ExecuteNonQuery();
            sqlcon.Close();

        }
        public int selectuser(string email, string pass)
        {
            SqlCommand cmd = new SqlCommand("select email from registration where email=@email and password=@pass", sqlcon);

            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@pass", pass);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                if (dr["email"] != DBNull.Value)
                {

                    return 1;
                }



            }
            dr.Close();
            //sqlcon.Close();
            return 0;


        }
        internal DataTable viewitem(String cid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where cid=@id AND status = 1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", cid);

            adpt.Fill(dt);
            return dt;
        }
        internal DataTable viewitembook(String cid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", cid);

            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getplantdetailss(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }

        public DataTable getcartitems(string rid)
        {
            SqlCommand cmd = new SqlCommand("SELECT bid,pid, quantity FROM booking WHERE regid = @rid AND status = 1", sqlcon);
            cmd.Parameters.AddWithValue("@rid", rid);
            SqlDataAdapter adpt = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            adpt.Fill(dt);
            return dt;
        }
        public DataRow getsinglecartitembybid(string bid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT bid,pid,quantity FROM booking WHERE bid=@bid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@bid", bid);
            adpt.Fill(dt);
            return (dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        public void updatestock(string hid, int newStock)
        {
            SqlCommand cmd = new SqlCommand("UPDATE plants SET stock = @newStock WHERE pid = @pid", sqlcon);
            cmd.Parameters.AddWithValue("@newStock", newStock);
            cmd.Parameters.AddWithValue("@pid", hid);
            cmd.ExecuteNonQuery();
        }

        public void updatesinglepaymentstatus(string bid, string pdate,string regid)
        {
            SqlCommand cmd = new SqlCommand("update booking set pdate=@pdate ,status=2 WHERE status=1 and bid=@bid and regid=@rid", sqlcon);
            cmd.Parameters.AddWithValue("@bid", bid);
            cmd.Parameters.AddWithValue("@pdate", pdate);
            cmd.Parameters.AddWithValue("@rid", regid);
            cmd.ExecuteNonQuery();
        }
        public void updatesinglepaymentnotcartstatus(string bid, string pdate,string regid)
        {
            SqlCommand cmd = new SqlCommand("update booking set pdate=@pdate ,status=2 WHERE status=5 and bid=@bid and regid=@rid", sqlcon);
            cmd.Parameters.AddWithValue("@bid", bid);
            cmd.Parameters.AddWithValue("@pdate", pdate);
            cmd.Parameters.AddWithValue("@rid", regid);
            cmd.ExecuteNonQuery();
        }

        public void insertpaymentdate(string rid, string pdate,string regid)
        {
            SqlCommand cmd = new SqlCommand("update booking set pdate=@pdate WHERE regid=@rid AND status=1 and regid=@rid", sqlcon);
            cmd.Parameters.AddWithValue("@pdate", pdate);
            cmd.Parameters.AddWithValue("@rid", regid);
            cmd.ExecuteNonQuery();
        }

        public int forminsertnotcart(string regid)
        {
            SqlCommand cmd = new SqlCommand("SELECT bid FROM booking WHERE regid = @regid and status=5", sqlcon);
            cmd.Parameters.AddWithValue("@regid", regid);

            int bid = Convert.ToInt32(cmd.ExecuteScalar());
            return bid;
        }
        public int getstock(string pid)
        {
            SqlCommand cmd = new SqlCommand("SELECT stock FROM plants WHERE pid = @pid", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);

            int hstock = Convert.ToInt32(cmd.ExecuteScalar());
            return hstock;
        }

        public void insertcart(string regid, string pid, string price, string qty, string tprice, string date)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO booking(pid,regid,price,quantity,total,date,status)VALUES(@pid,@regid,@price,@qty,@tprice,@date,1)", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.Parameters.AddWithValue("@regid", regid);
            cmd.Parameters.AddWithValue("@qty", qty);
            cmd.Parameters.AddWithValue("@price", price);
            cmd.Parameters.AddWithValue("@tprice", tprice);
            cmd.Parameters.AddWithValue("@date", date);
            cmd.ExecuteNonQuery();
        }
        public void insertnotcart(string regid, string pid, string price, string qty, string tprice, string date)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO booking(pid,regid,price,quantity,total,date,status)VALUES(@pid,@regid,@price,@qty,@tprice,@date,5)", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.Parameters.AddWithValue("@regid", regid);
            cmd.Parameters.AddWithValue("@qty", qty);
            cmd.Parameters.AddWithValue("@price", price);
            cmd.Parameters.AddWithValue("@tprice", tprice);
            cmd.Parameters.AddWithValue("@date", date);
            cmd.ExecuteNonQuery();
        }
        internal DataTable deleteinsertnotcart(string bid, string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("update booking set status=6 where bid=@bid and status=5 and regid=@regid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@bid", bid);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable viewcart(string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT p.pname, p.image, p.price, b.quantity, b.total, b.bid  FROM plants p INNER JOIN booking b ON p.pid = b.pid WHERE b.regid = @regid and b.status=1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }

        internal DataTable deletecart(string bid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("update booking set status=4 where bid=@bid and status=1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@bid", bid);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getdatabydate(String cdate)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT c.bid, c.quantity, c.price, c.total, c.date,ac.pname, ac.image " + "FROM booking c " + "INNER JOIN plants ac ON c.pid = ac.pid " + " where date=@cdate", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cdate", cdate);
            adpt.Fill(dt);
            return dt;
        }

        internal DataTable getrid_name(string email)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select regid,fullname from registration where email=@email", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@email", email);
            adpt.Fill(dt);
            return dt;
        }

        internal int viewcarttotal(string regid)
        {
            int total = 0;
            SqlCommand cmd = new SqlCommand("SELECT SUM(total) AS GrandTotal FROM booking WHERE regid = @regid AND status = 1", sqlcon);
            cmd.Parameters.AddWithValue("@regid", regid);
            object result = cmd.ExecuteScalar();
            if (result != DBNull.Value)
                total = Convert.ToInt32(result);
            return total;
        }

        public void updatepaymentstatus(string regid)
        {
            SqlCommand cmd = new SqlCommand("UPDATE booking SET status=2 WHERE regid=@regid AND status=1 ", sqlcon);
            cmd.Parameters.AddWithValue("@regid", regid);
            cmd.ExecuteNonQuery();
        }
        internal DataTable getreportitems(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter(
                "SELECT c.bid,c.regid,c.quantity,c.price, c.total,c.date,ac.pname " +
                "FROM booking c " +
                "INNER JOIN plants ac ON c.pid = ac.pid " +
                "WHERE  c.pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable geitemreport()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where status !=2;", sqlcon);

            adpt.Fill(dt);
            return dt;
        }
        internal DataTable geitemrreport()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where status=1 ;", sqlcon);

            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getdatabydatead(String cdate)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT c.bid,c.regid, c.quantity, c.price, c.total, c.date,ac.pname, ac.image " + "FROM booking c " + "INNER JOIN plants ac ON c.pid = ac.pid " + " where date=@cdate", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cdate", cdate);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable ggetreportitems(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter(
                "SELECT c.bid,c.regid,c.quantity,c.price, c.total,c.date,ac.pname " +
                "FROM booking c " +
                "INNER JOIN plants ac ON c.pid = ac.pid " +
                "WHERE  ac.cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable viewbooking(string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT h.pid,h.pname, h.image, h.price, b.quantity, b.total,b.bid,b.date FROM plants h INNER JOIN booking b ON h.pid = b.pid WHERE b.regid = @regid and b.status=2", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }
        public DataTable getBookingById(string bid)
        {
            SqlCommand cmd = new SqlCommand("SELECT pid, quantity ,total FROM booking WHERE bid=@bid", sqlcon);
            cmd.Parameters.AddWithValue("@bid", bid);
            SqlDataAdapter adpt = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable cancelbooking(string bid, string date)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("update booking set status=3 , date=@date where bid=@bid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@bid", bid);
            adpt.SelectCommand.Parameters.AddWithValue("@date", date);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getbookingcancelbydate(string date, string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT h.pid,h.pname, h.image, h.price, b.quantity, b.total,b.bid,b.date FROM plants h INNER JOIN booking b ON h.pid = b.pid WHERE b.regid = @regid and b.status=3 and b.date=@date", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@date", date);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }
        public void insertfeedback(string rid, string name, string email, string feedback, string fdate)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO feedback(regid, fullname, email, feedback, fdate,status) VALUES(@rid, @full_name, @email, @feedback, @fdate,1)", sqlcon);
            cmd.Parameters.AddWithValue("@rid", rid);
            cmd.Parameters.AddWithValue("@full_name", name);
            cmd.Parameters.AddWithValue("@email", email);

            cmd.Parameters.AddWithValue("@feedback", feedback);
            cmd.Parameters.AddWithValue("@fdate", fdate);
            cmd.ExecuteNonQuery();
        }
        internal DataTable getfeedback()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from feedback", sqlcon);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable cart(string regid)
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.pname,p.image from booking b join plants p on b.pid=p.pid where b.regid=@regid and b.status=1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);

            adpt.Fill(dt);
            return dt;
        }
        internal DataTable cartt(string regid)
        {

            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.pname,p.image from booking b join plants p on b.pid=p.pid where b.regid=@regid and b.status=5", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);

            adpt.Fill(dt);
            return dt;
        }
        public void insertbilling(string firstname, string lastname, string address, string apartment, string town, string state, string pin, string phone)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO billing (firstname,lastname,address,apartment,town,state,pin,phone)VALUES(@firstname,@lastname,@address,@apartment,@town,@state,@pin,@phone)", sqlcon);
            cmd.Parameters.AddWithValue("@firstname", firstname);
            cmd.Parameters.AddWithValue("@lastname", lastname);

            cmd.Parameters.AddWithValue("@address", address);
            cmd.Parameters.AddWithValue("@apartment", apartment);
            cmd.Parameters.AddWithValue("@town", town);
            cmd.Parameters.AddWithValue("@state", state);
            cmd.Parameters.AddWithValue("@pin", pin);
            cmd.Parameters.AddWithValue("@phone", phone);

            cmd.ExecuteNonQuery();
        }
        internal DataTable gethomehimage(string pname)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where pname=@pname", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@pname", pname);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable viewhidhome(string pname)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from plants where pname=@pname", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@pname", pname);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getdatabydatee(string date, string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT h.pid,h.pname, h.image,  h.price, b.quantity, b.total,b.bid,b.date FROM plants h INNER JOIN booking b ON h.pid = b.pid WHERE b.regid = @regid and b.status=2 and b.date=@pdate", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@pdate", date);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getbookingcancelbydatee(string date)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT h.pid,h.pname, h.image, h.price,b.regid, b.quantity, b.total,b.bid,b.date FROM plants h INNER JOIN booking b ON h.pid = b.pid WHERE  b.status=3 and b.date=@date", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@date", date);

            adpt.Fill(dt);
            return dt;

        }
        internal DataTable getdatausers()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from registration where status=1", sqlcon);
            adpt.Fill(dt);
            return dt;
        }

        internal DataTable viewprofile(string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from registration where regid=@regid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }
        public bool checkphone(string c_number)
        {
            SqlCommand cmd = new SqlCommand("SELECT COUNT(*)FROM registration WHERE phn=@c_number AND status=1", sqlcon);
            cmd.Parameters.AddWithValue("@c_number", c_number);
            int count = (int)cmd.ExecuteScalar();
            return count > 0;
        }
        public void updateprofile(string full_name, string c_number, string rid)
        {


            SqlCommand cmd = new SqlCommand("UPDATE registration SET fullname=@full_name , phn=@c_number  WHERE regid=@regid AND status=1", sqlcon);
            cmd.Parameters.AddWithValue("@full_name", full_name);
            cmd.Parameters.AddWithValue("@c_number", c_number);

            cmd.Parameters.AddWithValue("@regid", rid);
            cmd.ExecuteNonQuery();
        }
        public bool EmailExists(string email)
        {
            SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM registration WHERE email = @email AND status = 1", sqlcon);
            cmd.Parameters.AddWithValue("@email", email);
            int count = (int)cmd.ExecuteScalar();
            return count > 0;
        }
        public void UpdatePassword(string email, string pass)
        {
            SqlCommand cmd = new SqlCommand("UPDATE registration SET password = @pass WHERE email = @email AND status = 1", sqlcon);
            cmd.Parameters.AddWithValue("@pass", pass);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.ExecuteNonQuery();
        }
        //get bid hid qty for stock adding when cancelled
        public void addStock(string hid, int qty)
        {
            SqlCommand cmd = new SqlCommand("UPDATE plants SET stock = stock + @qty WHERE pid=@hid", sqlcon);
            cmd.Parameters.AddWithValue("@qty", qty);
            cmd.Parameters.AddWithValue("@hid", hid);
            cmd.ExecuteNonQuery();
        }
        internal DataTable getpaybydate(string date, string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter(@"
        SELECT h.pid, h.pname, h.image, h.price, 
               b.quantity, b.total, b.bid, b.pdate, b.status
        FROM plants h 
        INNER JOIN booking b ON h.pid = b.pid 
        WHERE b.regid = @regid 
          AND b.date = @date 
          AND b.status IN (2, 3)", sqlcon);

            adpt.SelectCommand.Parameters.AddWithValue("@date", date);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable checkemail_phone(string email, string c_number)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select email,phn from registration where email=@email or phn=@c_number and status=1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@email", email);
            adpt.SelectCommand.Parameters.AddWithValue("@c_number", c_number);
            adpt.Fill(dt);
            return dt;
        }


    }

}



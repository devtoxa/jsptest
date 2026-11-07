package com.address;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class AddressDAO {

	String url, user, pwd;

	public AddressDAO() {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			url = "jdbc:oracle:thin:@localhost:1521:xe";
			user = "scott";
			pwd = "tiger";
		} catch (ClassNotFoundException e) {
			throw new RuntimeException(e);
		}
	}

	public int addrCount(String field, String word) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		int count = -1;
		String sql;
		try {
			con = DriverManager.getConnection(url, user, pwd);
			if (word.equals("")) {
				sql = "select count(*) from address";
			} else {
				sql = "select count(*) from address where " + field + " like '%" + word + "%'";

			}
			st = con.createStatement();
			rs = st.executeQuery(sql);

			if (rs.next()) {
				count = rs.getInt(1);
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		} finally {
			closeConnection(rs, st, null, con);
		}
		return count;
	}

	public ArrayList<Address> addrList(String field, String word) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		ArrayList<Address> arr = new ArrayList<>();
		try {
			con = DriverManager.getConnection(url, user, pwd);

			String sql = "";
			if (word.equals("")) {

				sql = "select * from address";
			} else {
				sql = "select * from address where " + field + " like '%" + word + "%'";
			}
			st = con.createStatement();
			rs = st.executeQuery(sql);
			while (rs.next()) {
				Address addr = new Address();
				addr.setAddr(rs.getString("addr"));
				addr.setName(rs.getString("name"));
				addr.setNum(rs.getInt("num"));
				addr.setTel(rs.getString("tel"));
				addr.setZipcode(rs.getString("zipcode"));
				arr.add(addr);
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		} finally {
			closeConnection(rs, st, null, con);
			// con, st, rs close()
		}
		return arr;
	}

	public Address addrView(int num) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;

		Address addr = null;
		try {
			con = DriverManager.getConnection(url, user, pwd);
			String sql = "select * from address where num =" + num;
			st = con.createStatement();

			rs = st.executeQuery(sql);

			if (rs.next()) {
				addr = new Address();
				addr.setAddr(rs.getString("addr"));
				addr.setName(rs.getString("name"));
				addr.setNum(rs.getInt("num"));
				addr.setTel(rs.getString("tel"));
				addr.setZipcode(rs.getString("zipcode"));
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		} finally {
			closeConnection(rs, st, null, con);
			// con, st, rs close()
		}
		return addr;
	}

	public ArrayList<ZipCode> zipcodeRead(String dong) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		ArrayList<ZipCode> zarr = new ArrayList<>();
		try {
			con = DriverManager.getConnection(url, user, pwd);
			st = con.createStatement();

			String sql = "select * from zipcode where dong like '%" + dong + "%'";
			rs = st.executeQuery(sql);
			while (rs.next()) {
				ZipCode zipCode = new ZipCode();
				zipCode.setZipcode(rs.getString("zipcode"));
				zipCode.setSido(rs.getString("sido"));
				zipCode.setGugun(rs.getString("gugun"));
				zipCode.setDong(rs.getString("dong"));
				zipCode.setBunji(rs.getString("bunji"));
				zipCode.setSeq(rs.getInt("seq"));
				zarr.add(zipCode);
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		} finally {
			closeConnection(null, st, null, con);
		}
		return zarr;
	}

	public int addrInsert(Address ad) {
		// Connection, Statement , PreparedStatement
		Connection con = null;
		PreparedStatement ps = null;
		int result = -1;
		try {
			con = DriverManager.getConnection(url, user, pwd);
			String sql = "insert into address(num,name,addr,zipcode,tel) values(address_seq.nextval, ?, ?, ?, ?)";
			ps = con.prepareStatement(sql);
			ps.setString(1, ad.getName());
			ps.setString(2, ad.getAddr());
			ps.setString(3, ad.getZipcode());
			ps.setString(4, ad.getTel());
			result = ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		} finally {
			closeConnection(null, null, ps, con);
		}
		return result;
	}

	public int addrUpdate(Address ad) {
		// Connection, Statement , PreparedStatement
		Connection con = null;
		PreparedStatement ps = null;
		int result = -1;
		try {
			con = DriverManager.getConnection(url, user, pwd);
			String sql = "update address set name =?, addr=?, tel=?, zipcode=? where num=?";
			ps = con.prepareStatement(sql);
			ps.setString(1, ad.getName());
			ps.setString(2, ad.getAddr());
			ps.setString(3, ad.getTel());
			ps.setString(4, ad.getZipcode());
			ps.setInt(5, ad.getNum());
			result = ps.executeUpdate();

		} catch (SQLException e) {
			throw new RuntimeException(e);
		} finally {
			closeConnection(null, null, ps, con);
		}
		return result;
	}

	public int addrDelete(int num) {
		Connection con = null;
		Statement st = null;
		int result = -1;
		try {
			con = DriverManager.getConnection(url, user, pwd);
			String sql = "delete from address where num = ?";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, num);
			result = pstmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		} finally {
			closeConnection(null, st, null, con);
		}
		return result;

	}

	private void closeConnection(ResultSet rs, Statement st, PreparedStatement ps, Connection con) {
		try {
			if (rs != null) {
				rs.close();
			}
			if (st != null) {
				st.close();
			}
			if (ps != null) {
				ps.close();
			}
			if (con != null) {
				con.close();
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

}

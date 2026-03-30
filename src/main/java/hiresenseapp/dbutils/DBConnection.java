package hiresenseapp.dbutils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	private static Connection conn;
        public static void openconnection(String dburl,String username,String password) {
        	try {
        		conn=DriverManager.getConnection(dburl,username,password);
        		System.out.println("connected successfully to the data base  ");
        		
        	}catch(SQLException ex) {
        		System.out.println("can not open the connwction in db connection ");
        		ex.printStackTrace();
        	}
        }
        public static Connection getConnection()throws  SQLException{
        	if (conn==null) {
        		throw new SQLException ("connection not opened ");
        	}
        	return conn;
        }
        
        public static void closeconnection() {
        	if (conn!=null) {
        		try {
        			conn.close();
        			System.out.println("connection closed succesfully ");
        		}catch(SQLException ex) {
        			System.out.println("can not close the connection in dbconnection ");
        			ex.printStackTrace();
        		}
        	}
        }
}

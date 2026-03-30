package hiresenseapp.dbutils;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

public class AppInitializer implements ServletContextListener {
	@Override
	public void contextInitialized(ServletContextEvent sce) {
		ServletContext ctxt = sce.getServletContext();
		String dburl = ctxt.getInitParameter("dburl");
		String username = ctxt.getInitParameter("username");
		String password = ctxt.getInitParameter("password");
		DBConnection.openconnection(dburl, username, password);
		String appName = ctxt.getInitParameter("appName");
		ctxt.setAttribute("appName", appName);

	}

	@Override
	public void contextDestroyed(ServletContextEvent sce) {
		DBConnection.closeconnection();
	}

}

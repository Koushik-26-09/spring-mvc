package p1;

import org.hibernate.Session;
import org.hibernate.cfg.Configuration;

public class HibernateSession {
	private static Session session=null;
	
	public static Session getSession() throws Exception{
		if(session==null) {
			Configuration conf=new Configuration();
			conf.configure("hibernate.cfg.xml");
			session=conf.buildSessionFactory().openSession();	
		}
		return session;
	}

	public static void setSession(Session session) {
		HibernateSession.session = session;
	}
}

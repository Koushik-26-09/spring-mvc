package p2;

import java.util.List;
import java.util.Map;

import javax.persistence.Query;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import org.springframework.stereotype.Repository;

@Repository
public class ApplicationDOA {	
	Session session =null;
	
	public ApplicationDOA() {
		Configuration conf=new Configuration();
		conf.configure("hibernate.cfg.xml");
		session=conf.buildSessionFactory().openSession();
		
	}
	
	public void storeRegister(UserDTO ob) throws Exception{
		
		Transaction tx= session.beginTransaction();
		session.persist(ob);
		tx.commit();	
		
	}
public List<Map<String,Object>> checkUser(UserDTO ob) throws Exception{
		
		Transaction tx= session.beginTransaction();
		Query x=session.createNamedQuery("UserDTO.checkUser");
		x.setParameter("n1",ob.getUsername());
		x.setParameter("n2", ob.getPassword());
		List<Map<String,Object>> l1 =x.getResultList();
		tx.commit();
		
		return l1;
		
		
		
				
	}
	
}

package p1;
 
import java.util.List;
import java.util.Map;
 
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
 
public class UserDAO {
	public void registerUser(UserDTO ob) throws Exception {
		Session session=HibernateSession.getSession();
		Transaction tx=session.beginTransaction();
		session.persist(ob);
		tx.commit();
	}
	
	public void createAcc(AccountHeadEntity ob) throws Exception {
		Session session=HibernateSession.getSession();
		Transaction tx=session.beginTransaction();
		session.persist(ob);
		tx.commit();

	}
	public UserDTO checkUser(UserDTO ob) throws Exception {
		Session session=HibernateSession.getSession();
		Transaction tx=session.beginTransaction();
		Query q=session.createNamedQuery("UserDTO.checkuser");
		q.setParameter("n1", ob.getUsername());
		q.setParameter("n2", ob.getPassword());
		UserDTO l1=(UserDTO) q.getSingleResult();
		tx.commit();
		return l1;
	}
	public List<AccountHeadEntity> findAllAccounts(String username) throws Exception {
	    Session session = HibernateSession.getSession();
	    return session.createNamedQuery("AccountHeadEntity.findAll", AccountHeadEntity.class)
	                  .setParameter("username", username)
	                  .getResultList();
	}

	public List<AccountHeadEntity> findAccountsByType(String username, String atype) throws Exception {
	    Session session = HibernateSession.getSession();
	    return session.createNamedQuery("AccountHeadEntity.findByType", AccountHeadEntity.class)
	                  .setParameter("username", username)
	                  .setParameter("atype", atype)
	                  .getResultList();
	}

}
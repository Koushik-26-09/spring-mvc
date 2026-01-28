package p1;
 
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;
 
import org.hibernate.annotations.NamedQueries;
import org.hibernate.annotations.NamedQuery;
 
@Entity
@Table(name="useraccounts")
@NamedQueries({
		@NamedQuery(query="from UserDTO where username=:n1 and password=:n2", name = "UserDTO.checkuser")
	
})
public class UserDTO {
	@Id
	
	private String username;
	@Column
	private String password;
	private String pan;
	private String aadhar;
	private String email;
	
	public String getPan() {
		return pan;
	}
	public void setPan(String pan) {
		this.pan = pan;
	}
	public String getAadhar() {
		return aadhar;
	}
	public void setAadhar(String aadhar) {
		this.aadhar = aadhar;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	
	
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
}
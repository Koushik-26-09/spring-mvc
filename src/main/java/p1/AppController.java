package p1;

import java.net.http.HttpResponse;
import java.util.List;

import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping
public class AppController {
    
    UserDAO dao = new UserDAO();
    
    @GetMapping("/register1")
    public String f0() {
        return "register"; // returns register.jsp
    }
    
    @PostMapping("/register")
    public String register(@RequestParam String username,
            @RequestParam String password,
            @RequestParam String pan,
            @RequestParam String aadhar,
            @RequestParam String email,
            ModelMap mp) {
			UserDTO dto = new UserDTO();
			dto.setUsername(username);
			dto.setPassword(password);
			dto.setPan(pan);
			dto.setAadhar(aadhar);
			dto.setEmail(email);
			try {
				dao.registerUser(dto);
				return "success"; 
			} catch (Exception e) {
				mp.put("msg", e.getMessage());
				return "login";
			}
		}
    
    @GetMapping("/login1")
    public String f1() {
        return "login"; 
    }
    
    @GetMapping("/logout")
    public String f2(HttpSession session) throws Exception {
    	session.invalidate();
    	HibernateSession.getSession().close();
    	HibernateSession.setSession(null);
    	
    	
		return "login";
    	
    }
    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        ModelMap mp,HttpSession session) {
        UserDTO dto = new UserDTO();
        dto.setUsername(username);
        dto.setPassword(password);
        
        try {
            UserDTO l1 = dao.checkUser(dto);
            if (l1 == null) {
                throw new Exception("Invalid User");
            }
            
            session.setAttribute("username", username);
            User.name=(username.trim()).replaceAll(" " , "");
            return "home"; 
        } catch (Exception e) {
            mp.put("msg", e.getMessage());
            return "login";
        }
    }
    
    @GetMapping("/createAccount")
    public String f5()
    {
     	return "createAccount";
    }
    @PostMapping("/accounthead")
    
    public String newaccounthead(@RequestParam String aname,
                        @RequestParam String description,
                        @RequestParam String atype,
                        @RequestParam String balance,
                        ModelMap mp ,HttpSession session) {
        AccountHeadEntity dto = new AccountHeadEntity();
        dto.setAccname(aname);
        UserDAO dao=new UserDAO();
        dto.setDescription(description);
        dto.setAtype(atype);
        dto.setInitialbalance(Long.parseLong(balance));
        dto.setCurrentbalance(Long.parseLong(balance));
        dto.setUsername(User.name);
        
        /*
        String username = (String) session.getAttribute("username");
        dto.setUsername(username);
        */
        try {
            dao.createAcc(dto);
    
            mp.put("msg","Account added");
            return "home"; 
        } catch (Exception e) {
            mp.put("msg", e.getMessage());
            return "home";
        }
    }
    
    @GetMapping("/reports")
    public String showReports(ModelMap mp, HttpSession session) throws Exception {
        String username = (String) session.getAttribute("username");
        if (username == null) {
            return "login";
        }
        
        List<AccountHeadEntity> accounts = dao.findAllAccounts(username);
        mp.put("accounts", accounts);
        mp.put("selected", "ALL");
        return "reports";
    }

    @PostMapping("/reportsFilter")
    public String filterReports(@RequestParam String filter, ModelMap mp, HttpSession session) throws Exception {
        String username = (String) session.getAttribute("username");
        if (username == null) {
            return "login";
        }

        List<AccountHeadEntity> accounts;
        if ("ALL".equalsIgnoreCase(filter)) {
            accounts = dao.findAllAccounts(username);
        } else {
            accounts = dao.findAccountsByType(username, filter.toLowerCase());
        }

        mp.put("accounts", accounts);
        mp.put("selected", filter);
        return "reports";
    }
    @GetMapping("/home")
    public String homePage(HttpSession session, ModelMap mp) {
        String username = (String) session.getAttribute("username");
        if (username == null) {
            return "login";
        }
        mp.put("username", username);
        return "home"; 
    }

}

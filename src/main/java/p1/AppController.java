package p1;

import java.net.http.HttpResponse;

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
                           ModelMap mp) {
        UserDTO dto = new UserDTO();
        dto.setUsername(username);
        dto.setPassword(password);
        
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
            
            return "home"; 
        } catch (Exception e) {
            mp.put("msg", e.getMessage());
            return "login";
        }
    }
}

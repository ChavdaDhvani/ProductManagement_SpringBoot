package com.dhvani;

import java.security.Principal;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController
{
	@Autowired
	ProductDB db;
	
	@Autowired
	private UserRepository userRepo;
	
	@Autowired
	private BCryptPasswordEncoder passwordEncoder;
	
	@GetMapping("/login")
	public String loginPage()
	{
		return "login";
	}
	@PostMapping("/login")
	public String loginUser(
	        @RequestParam String email,
	        @RequestParam String password,
	        Model model,
	        HttpSession session) {

	    Optional<WebUser> userOpt = userRepo.findByEmail(email);

	    if (userOpt.isEmpty()) {
	        model.addAttribute("error", "Invalid email or password");
	        return "login";
	    }

	    WebUser user = userOpt.get();

	    // 🔐 compare entered password with DB password
	    if (!passwordEncoder.matches(password, user.getPassword())) {
	        model.addAttribute("error", "Invalid email or password");
	        return "login";
	    }

	    // ✅ login success
	    session.setAttribute("loggedUser", user);

	    return "redirect:/products"; // or dashboard page
	}

	
	@GetMapping("/register")
	public String registerPage()
	{
		return "register";
	}
	
	@PostMapping("/register")
	public String registerUser(
	        @RequestParam String name,
	        @RequestParam String email,
	        @RequestParam String password,
	        Model model) {

	    if (userRepo.findByEmail(email).isPresent()) {
	        model.addAttribute("error", "Email already exists");
	        return "register";
	    }

	    WebUser user = new WebUser();
	    user.setName(name);
	    user.setEmail(email);
	    user.setPassword(passwordEncoder.encode(password)); // 🔐 IMPORTANT

	    userRepo.save(user); // ✅ DATABASE HIT

	    return "redirect:/login";
	    
	}


	@GetMapping("/products")
	public String getAllProducts(Model m)
	{
		List<Product> products = (List<Product>)db.findAll();
		m.addAttribute("products", products);
		
		return "products";
	}
	
	@GetMapping("/search")
	public String getProduct(@RequestParam String name, Model m)
	{
		Product product = db.findByName(name);
		m.addAttribute("product", product);
		return "searchResult";
	}
	
	
	
	@GetMapping("/product")
	public String showAddProductForm() {
	    return "addProduct";   // addProduct.jsp
	}
	@PostMapping("/product")
	public String setProduct(@ModelAttribute Product p)
	{
		db.save(p);
		return "redirect:/products";
	}
	
	
	
    @GetMapping("/editProduct")
	public String editProduct(@RequestParam int id, Model m)
	{
		Optional<Product> product = db.findById(id);
		
		if(product.isPresent())
		{
			m.addAttribute("product",product.get());
			return "editProduct";
		}
		return "redirect:/products";
	}
    
	@PostMapping("/updateProduct")
	public String updateProduct(Product newData)
	{
		Optional<Product> exist = db.findById(newData.getId());
		
		if(exist.isPresent()) {
			
			Product p1 = exist.get();
			p1.setName(newData.getName());
			p1.setOwner(newData.getOwner());
			p1.setPlace(newData.getPlace());
			p1.setType(newData.getType());
			p1.setWarranty(newData.getWarranty());
			
			db.save(p1);
		}
		return "redirect:/products";
	}
	
	
	
	
	@PostMapping("/deleteProduct")
	public String deleteProduct(@RequestParam int id)
	{
		if (db.existsById(id))
		{
			db.deleteById(id);
		}
		
		return "redirect:/products";
	}
	
	
}



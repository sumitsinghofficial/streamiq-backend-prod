package si.streamiq;

import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.GetMapping;



@RestController
@RequestMapping("/api/v1")
public class HealthController {
	
	
	@GetMapping()
	public String getStatus() {
		return "It is up";
	}
	

}

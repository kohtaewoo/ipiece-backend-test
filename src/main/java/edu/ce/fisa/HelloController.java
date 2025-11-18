package edu.ce.fisa;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @GetMapping("/healthz")
    public String health() {
        return "ok";
    }

    @GetMapping("/hello")
    public String hello() {
        return "hello from ipiece-backend-test";
    }
}
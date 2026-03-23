package examples.UsuariosPositivos;

import com.intuit.karate.junit5.Karate;

public class createUserRunner {
    @Karate.Test
    Karate getUsers(){
        return Karate.run("users").relativeTo(getClass());
    }
}

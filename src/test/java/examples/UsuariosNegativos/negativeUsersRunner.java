package examples.UsuariosNegativos;

import com.intuit.karate.junit5.Karate;

public class negativeUsersRunner {
    @Karate.Test
    Karate getUsers(){
        return Karate.run("negativeUsers").relativeTo(getClass());
    }
}

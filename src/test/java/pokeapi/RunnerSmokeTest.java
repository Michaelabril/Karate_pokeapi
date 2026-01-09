package pokeapi;

import com.intuit.karate.junit5.Karate;

class RunnerAllTest {

    @Karate.Test
    Karate runAll() {
        return Karate.run("classpath:features")
                .tags("@smoke,@regression")
                .outputCucumberJson(true);
    }
}

# Projeto contempla um CRUD

- GET
- POST
- PUT
- DELETE

# Arquivos importantes

- src/test/java/karate-config.js
- src/test/java/runners/ExecucaoGeralTestRunner.java
- src/test/java/runners/GetUsuarioTestRunner.java

# @Tags smoke

- Podemos ter tags na Feature (testa todos os Scenarios) ou nos Scenarios (testa apenas aquele Scenario).
- No arquivo: ExecucaoGeralTestRunner.java, basta descomentar a linha: builder.tags("@smoke"), para funcionar a execução por @tags.

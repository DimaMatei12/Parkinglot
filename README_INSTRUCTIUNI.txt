====================================================================
  PARKING LOT - Jakarta EE 11 (Laboratoarele 4, 5, 6, 7 si 8)
====================================================================

PASUL 1: Porneste MySQL Server si ruleaza:
   -> dublu-click pe  1_setup_mysql.bat
   (creeaza baza de date 'parkinglot' si userul 'ParkingLotUser')

PASUL 2: Copiaza driverul MySQL si configureaza GlassFish 8:
   -> Asigura-te ca ai descarcat mysql-connector-j-8.0.xx.jar
      (daca e in Downloads, scriptul il gaseste si il copiaza singur!)
   -> dublu-click pe  2_setup_glassfish.bat
   (creeaza Connection Pool, JDBC Resource si Security Realm automat)

PASUL 3: Deschide proiectul in IntelliJ IDEA:
   -> File -> Open -> selecteaza acest folder 'ParkingLot'
   -> File -> Project Structure -> seteaza Project SDK la JDK 25
   -> Asteapta sa se incarce Gradle (butonul Refresh din panoul Gradle)
   -> Modifica numele tau in: src/main/webapp/WEB-INF/pages/footer.jsp
   -> Edit Configurations -> '+' -> GlassFish Server -> Local
      * Application server: GlassFish 8.x
      * Deployment -> '+' -> Artifact ->
        Gradle : com.parking : parkinglot-1.0-SNAPSHOT.war (exploded)
   -> Apasa RUN (JPA va crea automat tabelele users, cars, usergroups)

PASUL 4: Insereaza contul admin, grupurile si masinile de test:
   -> dublu-click pe  3_seed_admin_and_cars.bat

PASUL 5: Testeaza in browser:
   -> Apasa Login si conecteaza-te cu:
      Username: admin
      Password: admin
====================================================================

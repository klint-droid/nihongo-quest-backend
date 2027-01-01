# Third-Party Open-Source Notices — Nihongo Quest (Backend)

Generated from `pom.xml`, `mvnw dependency:tree`, and local Maven POM metadata on **2027-01-01**.
Total resolved artifacts: **133** (15 direct declared in `pom.xml`, 118 transitive).

## Dual-License Elections & Special Notices

- **`ch.qos.logback:logback-classic` / `logback-core` (`1.6.8`)** — Dual-licensed `EPL-2.0 OR LGPL-2.1-only`. Elected **`EPL-2.0`**.
- **`jakarta.annotation:jakarta.annotation-api:3.0.0`** — Dual-licensed `EPL-2.0 OR GPL-2.0-only w/ Classpath Exception`. Elected **`EPL-2.0`**.
- **`jakarta.transaction:jakarta.transaction-api:2.0.1`** — Dual-licensed `EPL-2.0 OR GPL-2.0-only w/ Classpath Exception`. Elected **`EPL-2.0`**.
- **`jakarta.persistence:jakarta.persistence-api:3.2.0`** — Dual-licensed `EPL-2.0 OR EDL-1.0`. Elected **`EDL-1.0` (`BSD-3-Clause`)**.
- **`com.mysql:mysql-connector-j:26.10.0`** — Licensed under **`GPL-2.0-only w/ Universal FOSS Exception v1.0`**. Used as a runtime JDBC driver in private SaaS deployment (Render). If this backend JAR or Docker image is redistributed externally as closed-source software, replace with MariaDB Connector/J (`LGPL-2.1-or-later`) or obtain a commercial license.
- **Container Base Image (`Dockerfile`)** — `eclipse-temurin:25-jdk` / `eclipse-temurin:25-jre` (OpenJDK, `GPL-2.0-only w/ Classpath Exception`).
- **Bulk Import Script (`scripts/import_jlpt_data.py`)** — Python 3 standard library only (zero third-party pip packages).
- **Kanji Data Attribution (`V9__bulk_kanji.sql`)** — Imported via [`kanjiapi.dev`](https://kanjiapi.dev/). Kanji readings, meanings, and stroke counts are derived from the **KANJIDIC2** dictionary file, property of the **Electronic Dictionary Research and Development Group (EDRDG)** ([edrdg.org](https://www.edrdg.org/wiki/index.php/KANJIDIC_Project)), licensed under **Creative Commons Attribution-ShareAlike 3.0 Unported (`CC BY-SA 3.0`)**.

## Complete Resolved Maven Dependency Inventory (133)

| Group ID | Artifact ID | Version | Scope | Declared License(s) |
|---|---|---|---|---|
| `ch.qos.logback` | `logback-classic` | `1.6.8` | compile | EPL-2.0 / LGPL-2.1-only |
| `ch.qos.logback` | `logback-core` | `1.6.8` | compile | EPL-2.0 / LGPL-2.1-only |
| `com.fasterxml` | `classmate` | `1.8.0` | compile | Apache License, Version 2.0 |
| `com.fasterxml.jackson.core` | `jackson-annotations` | `2.21` | compile | The Apache Software License, Version 2.0 |
| `com.fasterxml.jackson.core` | `jackson-core` | `2.21.9` | runtime | The Apache Software License, Version 2.0 |
| `com.fasterxml.jackson.core` | `jackson-databind` | `2.21.9` | runtime | The Apache Software License, Version 2.0 |
| `com.jayway.jsonpath` | `json-path` | `3.0.0` | test | The Apache Software License, Version 2.0 |
| `com.mysql` | `mysql-connector-j` | `26.10.0` | runtime | The GNU General Public License, v2 with Universal FOSS Exception, v1.0 |
| `com.sun.istack` | `istack-commons-runtime` | `4.1.2` | runtime | Eclipse Distribution License - v 1.0 |
| `com.vaadin.external.google` | `android-json` | `0.0.20131108.vaadin1` | test | Apache License 2.0 |
| `com.zaxxer` | `HikariCP` | `7.1.0` | compile | The Apache Software License, Version 2.0 |
| `commons-logging` | `commons-logging` | `1.4.0` | compile | Apache-2.0 |
| `io.jsonwebtoken` | `jjwt-api` | `0.12.6` | compile | Apache License, Version 2.0 |
| `io.jsonwebtoken` | `jjwt-impl` | `0.12.6` | runtime | Apache License, Version 2.0 |
| `io.jsonwebtoken` | `jjwt-jackson` | `0.12.6` | runtime | Apache License, Version 2.0 |
| `io.micrometer` | `micrometer-commons` | `1.18.1` | compile | The Apache Software License, Version 2.0 |
| `io.micrometer` | `micrometer-observation` | `1.18.1` | compile | The Apache Software License, Version 2.0 |
| `jakarta.activation` | `jakarta.activation-api` | `2.1.4` | runtime | EDL 1.0 |
| `jakarta.annotation` | `jakarta.annotation-api` | `3.0.0` | compile | EPL 2.0 / GPL2 w/ CPE |
| `jakarta.inject` | `jakarta.inject-api` | `2.0.1` | runtime | The Apache Software License, Version 2.0 |
| `jakarta.persistence` | `jakarta.persistence-api` | `3.2.0` | compile | Eclipse Public License v. 2.0 / Eclipse Distribution License v. 1.0 |
| `jakarta.transaction` | `jakarta.transaction-api` | `2.0.1` | compile | EPL 2.0 / GPL2 w/ CPE |
| `jakarta.validation` | `jakarta.validation-api` | `3.1.1` | compile | Apache License 2.0 |
| `jakarta.xml.bind` | `jakarta.xml.bind-api` | `4.0.5` | runtime | Eclipse Distribution License - v 1.0 |
| `net.bytebuddy` | `byte-buddy` | `1.18.17` | runtime | Apache License, Version 2.0 |
| `net.bytebuddy` | `byte-buddy-agent` | `1.18.17` | test | Apache License, Version 2.0 |
| `net.minidev` | `accessors-smart` | `2.6.1` | test | The Apache Software License, Version 2.0 |
| `net.minidev` | `json-smart` | `2.6.1` | test | The Apache Software License, Version 2.0 |
| `org.antlr` | `antlr4-runtime` | `4.13.2` | compile | BSD-3-Clause |
| `org.apache.logging.log4j` | `log4j-api` | `2.26.1` | compile | Apache-2.0 |
| `org.apache.logging.log4j` | `log4j-to-slf4j` | `2.26.1` | compile | Apache-2.0 |
| `org.apache.tomcat.embed` | `tomcat-embed-core` | `11.0.30` | compile | Apache License, Version 2.0 |
| `org.apache.tomcat.embed` | `tomcat-embed-el` | `11.0.30` | compile | Apache License, Version 2.0 |
| `org.apache.tomcat.embed` | `tomcat-embed-websocket` | `11.0.30` | compile | Apache License, Version 2.0 |
| `org.apiguardian` | `apiguardian-api` | `1.1.2` | test | The Apache License, Version 2.0 |
| `org.aspectj` | `aspectjweaver` | `1.9.27` | compile | Eclipse Public License - v 2.0 |
| `org.assertj` | `assertj-core` | `3.27.7` | test | Apache-2.0 |
| `org.awaitility` | `awaitility` | `4.3.0` | test | Apache 2.0 |
| `org.eclipse.angus` | `angus-activation` | `2.0.3` | runtime | EDL 1.0 |
| `org.flywaydb` | `flyway-core` | `12.11.0` | compile | Apache License, Version 2.0 |
| `org.flywaydb` | `flyway-mysql` | `12.11.0` | compile | Apache License, Version 2.0 |
| `org.glassfish.jaxb` | `jaxb-core` | `4.0.9` | runtime | Eclipse Distribution License - v 1.0 |
| `org.glassfish.jaxb` | `jaxb-runtime` | `4.0.9` | runtime | Eclipse Distribution License - v 1.0 |
| `org.glassfish.jaxb` | `txw2` | `4.0.9` | runtime | Eclipse Distribution License - v 1.0 |
| `org.hamcrest` | `hamcrest` | `3.0` | test | BSD-3-Clause |
| `org.hibernate.models` | `hibernate-models` | `1.1.2` | runtime | Apache License Version 2.0 |
| `org.hibernate.orm` | `hibernate-core` | `7.4.18.Final` | compile | Apache License, Version 2.0 |
| `org.hibernate.validator` | `hibernate-validator` | `9.1.6.Final` | compile | Apache License 2.0 |
| `org.jboss.logging` | `jboss-logging` | `3.6.3.Final` | compile | Apache License 2.0 |
| `org.jspecify` | `jspecify` | `1.0.1` | compile | The Apache License, Version 2.0 |
| `org.junit.jupiter` | `junit-jupiter` | `6.1.3` | test | Eclipse Public License v2.0 |
| `org.junit.jupiter` | `junit-jupiter-api` | `6.1.3` | test | Eclipse Public License v2.0 |
| `org.junit.jupiter` | `junit-jupiter-engine` | `6.1.3` | test | Eclipse Public License v2.0 |
| `org.junit.jupiter` | `junit-jupiter-params` | `6.1.3` | test | Eclipse Public License v2.0 |
| `org.junit.platform` | `junit-platform-commons` | `6.1.3` | test | Eclipse Public License v2.0 |
| `org.junit.platform` | `junit-platform-engine` | `6.1.3` | test | Eclipse Public License v2.0 |
| `org.mockito` | `mockito-core` | `5.24.0` | test | MIT |
| `org.mockito` | `mockito-junit-jupiter` | `5.24.0` | test | MIT |
| `org.objenesis` | `objenesis` | `3.3` | test | Apache License, Version 2.0 |
| `org.opentest4j` | `opentest4j` | `1.3.0` | test | The Apache License, Version 2.0 |
| `org.ow2.asm` | `asm` | `9.11.1` | test | BSD-3-Clause |
| `org.skyscreamer` | `jsonassert` | `1.5.3` | test | The Apache Software License, Version 2.0 |
| `org.slf4j` | `jul-to-slf4j` | `2.0.20` | compile | MIT |
| `org.slf4j` | `slf4j-api` | `2.0.20` | compile | MIT |
| `org.springframework` | `spring-aop` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-aspects` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-beans` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-context` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-core` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-expression` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-jdbc` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-orm` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-test` | `7.1.1` | test | Apache License, Version 2.0 |
| `org.springframework` | `spring-tx` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-web` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework` | `spring-webmvc` | `7.1.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-autoconfigure` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-data-commons` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-data-jpa` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-data-jpa-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-flyway` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-hibernate` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-http-converter` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-jackson` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-jdbc` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-jdbc-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-jpa` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-jpa-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-persistence` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-resttestclient` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-security` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-security-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-servlet` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-sql` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-data-jpa` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-data-jpa-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-flyway` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-flyway-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-jackson` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-jackson-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-jdbc` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-jdbc-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-logging` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-security` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-security-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-tomcat` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-tomcat-runtime` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-validation` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-validation-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-webmvc` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-starter-webmvc-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-test-autoconfigure` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-tomcat` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-transaction` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-validation` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-web-server` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-webmvc` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.boot` | `spring-boot-webmvc-test` | `4.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.data` | `spring-data-commons` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.data` | `spring-data-jpa` | `4.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.security` | `spring-security-config` | `7.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.security` | `spring-security-core` | `7.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.security` | `spring-security-crypto` | `7.2.1` | compile | Apache License, Version 2.0 |
| `org.springframework.security` | `spring-security-test` | `7.2.1` | test | Apache License, Version 2.0 |
| `org.springframework.security` | `spring-security-web` | `7.2.1` | compile | Apache License, Version 2.0 |
| `org.xmlunit` | `xmlunit-core` | `2.14.0` | test | The Apache Software License, Version 2.0 |
| `org.yaml` | `snakeyaml` | `2.7` | compile | Apache License, Version 2.0 |
| `tools.jackson.core` | `jackson-core` | `3.1.9` | compile | The Apache Software License, Version 2.0 |
| `tools.jackson.core` | `jackson-databind` | `3.1.9` | compile | The Apache Software License, Version 2.0 |

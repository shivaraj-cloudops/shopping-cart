# Spring Boot Shopping Cart — Historical Demo

**Java 8 · Spring Boot 1.5.3 · Spring Security · JPA · H2 · Thymeleaf · Docker**

Legacy full-stack shopping cart example, with a session-based cart, login/registration, product browsing and checkout. Useful as a comparison branch to the restored Ekart sample.

| Path | Purpose |
| --- | --- |
| [src](src) | Controllers, entities, services, templates and tests |
| [pom.xml](pom.xml) | Maven application build |
| [docker/Dockerfile](docker/Dockerfile) | Container recipe |
| [scripts/run_docker.sh](scripts/run_docker.sh) | Local build and container helper |
| [deploymentservice.yml](deploymentservice.yml) | Historical deployment and service |

## Local evaluation

Use a compatible Java 8 and Maven environment. This framework is old, so keep it isolated. Configure a fresh local administrator password.

```bash
read -rsp 'Local admin password: ' SHOPPING_CART_ADMIN_PASSWORD; echo
export SHOPPING_CART_ADMIN_PASSWORD
mvn -B clean test package
mvn spring-boot:run
```

Open http://localhost:8070/home only after successful startup. Use `bash scripts/run_docker.sh` for the local container workflow after reviewing the Dockerfile. Do not apply the Kubernetes file before replacing its historical image reference with one you control.

The admin password binding, test setup, Maven coverage configuration and local Docker helper have been corrected. Local build and runtime remain unverified; this is not a secure deployed store.

## Attribution

Restored public fork of [shopping-cart](https://github.com/shivarajkonnur45/shopping-cart). Historical upstream contributors and commit history are retained. No independent authorship or production deployment is claimed.

[Engineering profile and project directory](https://github.com/shivarajknr1997-hub)

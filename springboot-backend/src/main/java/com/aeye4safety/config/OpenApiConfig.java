package com.aeye4safety.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import io.swagger.v3.core.jackson.ModelResolver;
import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {
    private static final String BEARER = "bearerAuth";

    @Bean
    public ModelResolver modelResolver(ObjectMapper objectMapper) {
        return new ModelResolver(objectMapper);
    }

    @Bean
    public OpenAPI aiSafetyOpenApi() {
        return new OpenAPI()
                .info(new Info()
                        .title("A-Eye Safety4U API")
                        .version("1.0.0")
                        .description("""
                                AI powered food label scanner. Upload a photo of an ingredient list:
                                a multimodal NVIDIA model (nemotron-3.5-super-vl) reads the label directly
                                from the photo, the ingredients are matched against the MySQL knowledge base,
                                the same model writes a personalised safety assessment and the scan is stored.

                                **How to test:** call `POST /api/auth/login` with `admin` / `admin123`,
                                copy `access_token`, click **Authorize** and paste it.""")
                        .contact(new Contact().name("A-Eye Safety4U team")))
                .addSecurityItem(new SecurityRequirement().addList(BEARER))
                .components(new Components().addSecuritySchemes(BEARER, new SecurityScheme()
                        .name(BEARER)
                        .type(SecurityScheme.Type.HTTP)
                        .scheme("bearer")
                        .bearerFormat("JWT")));
    }
}

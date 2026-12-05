package com.aeye4safety;

import com.aeye4safety.config.AppProperties;
import com.aeye4safety.service.AiInferenceService;
import com.aeye4safety.service.NvidiaAiClient;
import com.aeye4safety.service.VisionService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.TestPropertySource;

import static org.assertj.core.api.Assertions.assertThat;

@SpringBootTest
@TestPropertySource(properties = {
        "spring.datasource.url=jdbc:h2:mem:aisafety4u;DB_CLOSE_DELAY=-1",
        "spring.datasource.driver-class-name=org.h2.Driver",
        "spring.datasource.username=sa",
        "spring.datasource.password="
})
class ContextLoadsTest {
    @Autowired AppProperties props;
    @Autowired NvidiaAiClient client;
    @Autowired VisionService vision;
    @Autowired AiInferenceService ai;

    @Test
    void aiPropertiesAreBound() {
        assertThat(props.ai().model()).isEqualTo("nvidia/nemotron-3.5-super-vl-120b-a12b");
        assertThat(props.ai().chatUrl()).isEqualTo("https://integrate.api.nvidia.com/v1/chat/completions");
        assertThat(props.ai().modelsUrl()).isEqualTo("https://integrate.api.nvidia.com/v1/models");
        assertThat(props.ai().maxImageBytes()).isPositive();
    }

    @Test
    void visionAndAiBeansShareTheSameEndpoint() {
        assertThat(client.apiUrl()).isEqualTo(props.ai().chatUrl());
        assertThat(ai.getModel()).isEqualTo(props.ai().model());

        assertThat(vision.isConfigured()).isEqualTo(client.isConfigured());
    }
}

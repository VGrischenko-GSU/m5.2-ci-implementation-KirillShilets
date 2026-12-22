package io.spring.api.exception;

import com.fasterxml.jackson.core.JsonGenerator;
import java.io.IOException;
import java.util.Collections;
import org.junit.Test;
import static org.junit.Assert.assertThrows;
import static org.mockito.Mockito.doThrow;
import static org.mockito.Mockito.mock;

public class ErrorResourceSerializerTest {
    @Test
    public void propagatesGeneratorFailure() throws Exception {
        JsonGenerator generator = mock(JsonGenerator.class);
        doThrow(new IOException("write failed")).when(generator).writeString("invalid");
        ErrorResource error = new ErrorResource(Collections.singletonList(
            new FieldErrorResource("user", "email", "invalid", "invalid")));
        assertThrows(IOException.class, () -> new ErrorResourceSerializer().serialize(error, generator, null));
    }
}

package io.spring.infrastructure.mybatis;

import java.sql.PreparedStatement;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.Calendar;
import org.joda.time.DateTime;
import org.junit.Test;
import org.mockito.ArgumentCaptor;
import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotSame;
import static org.junit.Assert.assertNull;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

public class DateTimeHandlerTest {
    @Test
    public void createsAnIndependentUtcCalendarForEachCall() throws Exception {
        PreparedStatement statement = mock(PreparedStatement.class);
        DateTimeHandler handler = new DateTimeHandler();
        DateTime time = new DateTime(0L);
        handler.setParameter(statement, 1, time, null);
        handler.setParameter(statement, 1, time, null);
        ArgumentCaptor<Calendar> calendars = ArgumentCaptor.forClass(Calendar.class);
        verify(statement, times(2)).setTimestamp(eq(1), eq(new Timestamp(0L)), calendars.capture());
        assertNotSame(calendars.getAllValues().get(0), calendars.getAllValues().get(1));
        assertEquals("UTC", calendars.getValue().getTimeZone().getID());
    }

    @Test
    public void handlesNullParameterAndReadsTimestampsInUtc() throws Exception {
        PreparedStatement statement = mock(PreparedStatement.class);
        DateTimeHandler handler = new DateTimeHandler();
        handler.setParameter(statement, 1, null, null);
        verify(statement).setTimestamp(eq(1), eq(null), org.mockito.ArgumentMatchers.any(Calendar.class));

        ResultSet results = mock(ResultSet.class);
        CallableStatement callable = mock(CallableStatement.class);
        when(results.getTimestamp(eq("created"), org.mockito.ArgumentMatchers.any(Calendar.class))).thenReturn(new Timestamp(1234L));
        when(results.getTimestamp(eq(2), org.mockito.ArgumentMatchers.any(Calendar.class))).thenReturn(null);
        when(callable.getTimestamp(eq(3), org.mockito.ArgumentMatchers.any(Calendar.class))).thenReturn(new Timestamp(4321L));
        assertEquals(1234L, handler.getResult(results, "created").getMillis());
        assertNull(handler.getResult(results, 2));
        assertEquals(4321L, handler.getResult(callable, 3).getMillis());
    }
}

package model;

import java.sql.Timestamp;

public class TypingResult {
    private int id;
    private int userId;
    private int wpm;
    private double accuracy;
    private int errors;
    private Timestamp testDate;

    public TypingResult() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public int getWpm() { return wpm; }
    public void setWpm(int wpm) { this.wpm = wpm; }
    public double getAccuracy() { return accuracy; }
    public void setAccuracy(double accuracy) { this.accuracy = accuracy; }
    public int getErrors() { return errors; }
    public void setErrors(int errors) { this.errors = errors; }
    public Timestamp getTestDate() { return testDate; }
    public void setTestDate(Timestamp testDate) { this.testDate = testDate; }
}

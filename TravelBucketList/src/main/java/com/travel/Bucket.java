package com.travel;

public class Bucket {
    private int id;
    private String place;
    private String description;
    private boolean visited;

    public Bucket() {}

    public Bucket(int id, String place, String description, boolean visited) {
        this.id = id;
        this.place = place;
        this.description = description;
        this.visited = visited;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getPlace() { return place; }
    public void setPlace(String place) { this.place = place; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public boolean isVisited() { return visited; }
    public void setVisited(boolean visited) { this.visited = visited; }
}

package com.travel;

import java.sql.*;
import java.util.*;

public class BucketDAO {
    Connection conn = DBConnect.getConnection();

    public boolean addBucket(Bucket b) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO bucketlist(place, description, visited) VALUES(?,?,?)");
            ps.setString(1, b.getPlace());
            ps.setString(2, b.getDescription());
            ps.setBoolean(3, b.isVisited());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public List<Bucket> getAllBuckets() {
        List<Bucket> list = new ArrayList<>();
        try {
            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM bucketlist");
            while(rs.next()) {
                list.add(new Bucket(
                    rs.getInt("id"),
                    rs.getString("place"),
                    rs.getString("description"),
                    rs.getBoolean("visited")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Bucket getBucketById(int id) {
        try {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM bucketlist WHERE id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                return new Bucket(
                    rs.getInt("id"),
                    rs.getString("place"),
                    rs.getString("description"),
                    rs.getBoolean("visited")
                );
            }
        } catch(Exception e) { e.printStackTrace(); }
        return null;
    }

    public boolean updateBucket(Bucket b) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE bucketlist SET place=?, description=?, visited=? WHERE id=?");
            ps.setString(1, b.getPlace());
            ps.setString(2, b.getDescription());
            ps.setBoolean(3, b.isVisited());
            ps.setInt(4, b.getId());
            return ps.executeUpdate() > 0;
        } catch(Exception e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteBucket(int id) {
        try {
            PreparedStatement ps = conn.prepareStatement("DELETE FROM bucketlist WHERE id=?");
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch(Exception e) { e.printStackTrace(); }
        return false;
    }
}

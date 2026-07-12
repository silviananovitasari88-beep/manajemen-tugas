package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Tugas;
import util.DBConnection;

public class TugasDAO {

    public List<Tugas> getAllTugas() {
        List<Tugas> list = new ArrayList<>();
        String sql = "SELECT * FROM tugas ORDER BY deadline ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Tugas t = new Tugas();
                t.setId(rs.getInt("id"));
                t.setJudul(rs.getString("judul"));
                t.setDeskripsi(rs.getString("deskripsi"));
                t.setMatkul(rs.getString("matkul"));
                t.setDeadline(rs.getString("deadline"));
                t.setPrioritas(rs.getString("prioritas"));
                t.setStatus(rs.getString("status"));
                list.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public List<Tugas> getTugasByUser(int userId) {

        List<Tugas> list = new ArrayList<>();
        String sql = "SELECT * FROM tugas WHERE user_id = ? AND status != 'arsip' ORDER BY deadline ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Tugas t = new Tugas();
                t.setId(rs.getInt("id"));
                t.setJudul(rs.getString("judul"));
                t.setDeskripsi(rs.getString("deskripsi"));
                t.setMatkul(rs.getString("matkul"));
                t.setDeadline(rs.getString("deadline"));
                t.setPrioritas(rs.getString("prioritas"));
                t.setStatus(rs.getString("status"));

                list.add(t);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public boolean setSelesai(int id) {
        String sql = "UPDATE tugas SET status = 'selesai' WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean tambahTugas(Tugas t) {

        String sql =
            "INSERT INTO tugas (judul, deskripsi, matkul, deadline, prioritas, status, user_id) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, t.getJudul());
            ps.setString(2, t.getDeskripsi());
            ps.setString(3, t.getMatkul());
            ps.setString(4, t.getDeadline());
            ps.setString(5, t.getPrioritas());
            ps.setString(6, t.getStatus());
            ps.setInt(7, t.getUserId());

            return ps.executeUpdate() > 0;

        }
        	catch (Exception e) {
            e.printStackTrace();
            return false;
            }
        }
        
        public void tandaiSelesai(int id) {
            String sql = "UPDATE tugas SET status='selesai' WHERE id=?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, id);
                ps.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
         }
        }
            
            public void hapusTugas(int id) {
                String sql = "UPDATE tugas SET status = 'arsip' WHERE id = ?";
                try (Connection conn = DBConnection.getConnection();
                     PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, id);
                    ps.executeUpdate();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            
            public List<Tugas> getAllTugasByUser(int userId) {
                List<Tugas> list = new ArrayList<>();
                String sql = "SELECT * FROM tugas WHERE user_id = ? ORDER BY deadline ASC";
                try (Connection conn = DBConnection.getConnection();
                     PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, userId);
                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
                        Tugas t = new Tugas();
                        t.setId(rs.getInt("id"));
                        t.setJudul(rs.getString("judul"));
                        t.setDeskripsi(rs.getString("deskripsi"));
                        t.setMatkul(rs.getString("matkul"));
                        t.setDeadline(rs.getString("deadline"));
                        t.setPrioritas(rs.getString("prioritas"));
                        t.setStatus(rs.getString("status"));
                        list.add(t);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                return list;
            }
                
                public Tugas getTugasById(int id) {
                    String sql = "SELECT * FROM tugas WHERE id = ?";
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, id);
                        ResultSet rs = ps.executeQuery();
                        if (rs.next()) {
                            Tugas t = new Tugas();
                            t.setId(rs.getInt("id"));
                            t.setUserId(rs.getInt("user_id"));
                            t.setJudul(rs.getString("judul"));
                            t.setDeskripsi(rs.getString("deskripsi"));
                            t.setMatkul(rs.getString("matkul"));
                            t.setDeadline(rs.getString("deadline"));
                            t.setPrioritas(rs.getString("prioritas"));
                            t.setStatus(rs.getString("status"));
                            return t;
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    return null;
                }
                 
                public boolean updateTugas(Tugas t) {
                    String sql = "UPDATE tugas SET judul=?, deskripsi=?, matkul=?, deadline=?, prioritas=? WHERE id=?";
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setString(1, t.getJudul());
                        ps.setString(2, t.getDeskripsi());
                        ps.setString(3, t.getMatkul());
                        ps.setString(4, t.getDeadline());
                        ps.setString(5, t.getPrioritas());
                        ps.setInt(6, t.getId());
                        return ps.executeUpdate() > 0;
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    return false;
            }
    }
package model;

public class Tugas {
    private int id;
    private String judul;
    private String deskripsi;
    private String matkul;
    private String deadline;
    private String prioritas;
    private int userId;
   
    // Constructor Kosong
    public Tugas() {}

    // Getter dan Setter Lengkap
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getJudul() { return judul; }
    public void setJudul(String judul) { this.judul = judul; }
    
    public String getDeskripsi() { return deskripsi; }
    public void setDeskripsi(String deskripsi) { this.deskripsi = deskripsi; }
    
    public String getMatkul() { return matkul; }
    public void setMatkul(String matkul) { this.matkul = matkul; }
    
    public String getDeadline() { return deadline; }
    public void setDeadline(String deadline) { this.deadline = deadline; }
    
    public String getPrioritas() { return prioritas; }
    public void setPrioritas(String prioritas) { this.prioritas = prioritas; }
    
    private String status;
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }
}

package com.example.demo.pojo;

public class mmmodelWithBLOBs extends mmmodel {
    private String enc;

    private String pca;

    private String model;

    public String getEnc() {
        return enc;
    }

    public void setEnc(String enc) {
        this.enc = enc == null ? null : enc.trim();
    }

    public String getPca() {
        return pca;
    }

    public void setPca(String pca) {
        this.pca = pca == null ? null : pca.trim();
    }

    public String getModel() {
        return model;
    }

    public void setModel(String model) {
        this.model = model == null ? null : model.trim();
    }
}
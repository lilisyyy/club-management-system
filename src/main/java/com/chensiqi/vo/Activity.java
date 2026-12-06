package com.chensiqi.vo;

/**
 * 活动实体类
 */
public class Activity {

    private int aid;            // 活动ID
    private String aname;       // 活动名称
    private double fee;         // 活动费用
    private String description; // 活动描述
    private int cid;            // 所属社团ID
    private String cname;       // 社团名称（联表冗余字段）

    /**
     * 无参构造函数
     */
    public Activity() {
    }

    // Getter 与 Setter 方法

    public int getAid() {
        return aid;
    }

    public void setAid(int aid) {
        this.aid = aid;
    }

    public String getAname() {
        return aname;
    }

    public void setAname(String aname) {
        this.aname = aname;
    }

    public double getFee() {
        return fee;
    }

    public void setFee(double fee) {
        this.fee = fee;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getCid() {
        return cid;
    }

    public void setCid(int cid) {
        this.cid = cid;
    }

    public String getCname() {
        return cname;
    }

    public void setCname(String cname) {
        this.cname = cname;
    }
}
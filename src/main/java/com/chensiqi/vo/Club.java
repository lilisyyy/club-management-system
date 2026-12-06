package com.chensiqi.vo;

/**
 * 社团实体类
 */
public class Club {

    private int cid;
    private String cname;

    /**
     * 无参构造函数
     */
    public Club() {
    }

    /**
     * 带参构造函数
     */
    public Club(int cid, String cname) {
        this.cid = cid;
        this.cname = cname;
    }

    // Getter 与 Setter 方法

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
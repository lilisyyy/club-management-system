package com.chensiqi.utils;

import java.security.MessageDigest;

/**
 * MD5加密工具类
 * 实现密码32位不可逆加密，满足网站安全要求
 */
public class MD5Utils {
    /**
     * 字符串MD5加密
     * @param source 原始明文密码
     * @return 32位密文
     */
    public static String encrypt(String source) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] bytes = md.digest(source.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) {
                String hex = Integer.toHexString(b & 0xff);
                if (hex.length() == 1) {
                    sb.append("0");
                }
                sb.append(hex);
            }
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
package cn.edu.hit.ices.conf;

import org.hibernate.dialect.MySQL57Dialect;

public class MySQL5DialectUTF8 extends MySQL57Dialect {
    @Override
    public String getTableTypeString() {
        return " ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";
    }
}
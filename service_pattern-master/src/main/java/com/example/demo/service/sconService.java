package com.example.demo.service;

import com.example.demo.pojo.scon;
import com.example.demo.pojo.sconKey;

public interface sconService {
    scon selectscon(sconKey key);
    int insertscon(scon scon);
}

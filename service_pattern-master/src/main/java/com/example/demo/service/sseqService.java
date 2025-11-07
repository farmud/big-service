package com.example.demo.service;

import com.example.demo.pojo.sseq;

import java.util.List;

public interface sseqService {
    int insertsseq(sseq sseq);
    List<sseq> searchsseq(sseq sseq);
}

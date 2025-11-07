package com.example.demo.service;

        import com.example.demo.pojo.sp;
        import com.example.demo.pojo.sp_old;

        import java.util.List;

public interface spService {
    List findsp();
    List findspbyid(String rpid);
    List<sp> findspbyall(sp sp);
    List<sp> findspbyspt(sp sp, String cons);
    List<sp> findprocessbyall(sp sp);
    List findspid();
    List findspname();
    List findspfunc();
    List findspfield();
    int addsp(sp sp);
    int delsp(sp sp);
    int updatesp(sp_old sp_old);
    int upsp(sp sp);
    sp selectsp(String spid);
}

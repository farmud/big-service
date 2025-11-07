package cn.edu.hit.ices.utils;

import cn.edu.hit.ices.service.entity.SoftDeletable;
import org.springframework.data.domain.Example;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.function.Supplier;

public class DBUtils {
    public static <T extends SoftDeletable<ID>,ID> boolean delete(ID id, JpaRepository<T, ID> repository){
        if (id==null){
            return false;
        }

        Optional<T> optionalT = repository.findById(id);
        if (optionalT.isPresent()){
            T resource = optionalT.get();
            resource.setRemoved(true);
            repository.saveAndFlush(resource);
        }
        return false;
    }
    public static <T,ID> T getById(ID id, JpaRepository<T, ID> repository){
        return repository.findById(id).orElse(null);
    }
    public static <T extends SoftDeletable,ID> List<T> list(JpaRepository<T, ID> repository, Supplier<T> supplier){
        T t = supplier.get();
//        t.setId(null);
        t.setRemoved(false);
        Example<T> example = Example.of(t);
        return repository.findAll(example);
    }
    public static <T,ID> Page<T> query(JpaRepository<T,ID> repository, Example<T> example,int page,int limit){
        if (page<0){
            page=0;
        }
        if (limit<=0){
            limit=10;
        }
        return repository.findAll(example, PageRequest.of(page,limit));
    }
    public static <T,ID> T create(T context,JpaRepository<T, ID> repository){
        return repository.saveAndFlush(context);
    }
    public static <T extends SoftDeletable<ID>,ID> T update(ID id, T context,JpaRepository<T, ID> repository){
        if (id==null){
            return null;
        }
        Optional<T> resource = repository.findById(id);
        if (resource.isPresent()){
            context.setId(id);
            return repository.saveAndFlush(context);
        }
        return null;
    }

}

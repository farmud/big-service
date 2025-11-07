package cn.edu.hit.ices.service.entity;

//import javax.persistence.*;
import java.io.Serializable;

//@Entity
//@Inheritance(strategy= InheritanceType.TABLE_PER_CLASS)
public interface SoftDeletable<ID> extends Serializable {
//    protected boolean removed;
//    @Id
//    protected ID id;

//    public boolean getRemoved();

    public void setRemoved(boolean removed);

    public ID getId();

    public void setId(ID id);

    //    public static final SoftDeletable REMOVED_EXAMPLE = new SoftDeletable(true);
//    public static final SoftDeletable NOT_REMOVED_EXAMPLE = new SoftDeletable(false);
}

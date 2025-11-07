package cn.edu.hit.ices.utils.data;

import java.util.Observable;
import java.util.Observer;
import java.util.function.Consumer;
import java.util.function.Predicate;

public class ConsistentPersist {
    static class RepositoryObservable<T> extends Observable{
        public synchronized void addObserver(RepositoryObserver<T> o) {
            super.addObserver(o.asObserver());
        }

        public void fireEvent(DataOperation<T> operation) {
            super.setChanged();
            super.notifyObservers(operation);
        }
    }
    static class DataOperation<T>{
        OperationType type;
        T value;

        public DataOperation() {
        }

        public DataOperation(OperationType type, T value) {
            this.type = type;
            this.value = value;
        }
    }
    enum OperationType{
        CREATE,UPDATE,DELETE,SELECT
    }
    @FunctionalInterface
    interface RepositoryObserver<T> {
        void update(OperationType type, T value);
        default Observer asObserver(){
            return (o,args)->update(((DataOperation<T>) args).type, ((DataOperation<T>) args).value);
        }
    }

    public static void main(String[] args) {
        RepositoryObservable<Integer> observable = new RepositoryObservable<>();
        observable.addObserver((RepositoryObserver<Integer>) (type, value) -> System.out.println(value));
        observable.addObserver((RepositoryObserver<Integer>) (o, arg)-> System.out.println("ob2:\t"+arg));
        observable.fireEvent(new DataOperation<>(OperationType.CREATE,1));
        observable.fireEvent(new DataOperation<>(OperationType.CREATE,2));
    }

    static<T> RepositoryObserver<T> asObserver(Predicate<OperationType> predicate, Consumer<T> consumer) {
        return (type, value) -> {
          if (predicate.test(type)){
              consumer.accept(value);
          }
        };
    }
}

package ices.bigservice.require.utils;

import ices.bigservice.require.bean.process.MatchResultWithInfo;
import ices.bigservice.require.domain.Require;
import ices.bigservice.require.domain.Restrict;

/**
 * 用于深复制对象
 */
public interface CloneUtil {

    static Require deepClone(Require source) {
        return new Require(source);
    }

    static MatchResultWithInfo deepClone(MatchResultWithInfo source) {
        return new MatchResultWithInfo(source);
    }

    static Restrict deepClone(Restrict source) {
        return new Restrict(source);
    }
}

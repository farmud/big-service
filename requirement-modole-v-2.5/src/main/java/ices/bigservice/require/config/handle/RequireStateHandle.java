package ices.bigservice.require.config.handle;

import ices.bigservice.require.domain.RequireState;
import org.apache.ibatis.type.JdbcType;
import org.apache.ibatis.type.MappedJdbcTypes;
import org.apache.ibatis.type.MappedTypes;
import org.apache.ibatis.type.TypeHandler;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * 读写数据库RequireState枚举转化
 */
@MappedTypes(RequireState.class)
@MappedJdbcTypes(JdbcType.INTEGER)
public class RequireStateHandle implements TypeHandler<RequireState> {
    @Override
    public void setParameter(PreparedStatement preparedStatement, int i, RequireState requireState, JdbcType jdbcType) throws SQLException {
        preparedStatement.setInt(i, requireState.getType());
    }

    @Override
    public RequireState getResult(ResultSet resultSet, String s) throws SQLException {
        return RequireState.int2Enum(resultSet.getInt(s));
    }

    @Override
    public RequireState getResult(ResultSet resultSet, int i) throws SQLException {
        return RequireState.int2Enum(resultSet.getInt(i));
    }

    @Override
    public RequireState getResult(CallableStatement callableStatement, int i) throws SQLException {
        return RequireState.int2Enum(callableStatement.getInt(i));
    }
}

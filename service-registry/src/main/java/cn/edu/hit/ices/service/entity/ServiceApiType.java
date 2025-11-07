package cn.edu.hit.ices.service.entity;

public enum ServiceApiType{
  /**
   * @see ServiceApiType#REQUEST
   */
  @Deprecated
  SYNC_REQUEST,
  /**
   * replace by BEFORE
   * @see ServiceApiType#BEFORE
   */
  @Deprecated
  ASYNC_REQUEST,
  /**
   * @see ServiceApiType#AFTER
   */
  @Deprecated
  FINISH,
  INITINITALIZE,
  BEFORE,
  AFTER,
  VIEW,
  REQUEST
}

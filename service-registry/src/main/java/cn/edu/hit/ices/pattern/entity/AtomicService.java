package cn.edu.hit.ices.pattern.entity;

import org.neo4j.ogm.annotation.GeneratedValue;
import org.neo4j.ogm.annotation.Id;
import org.neo4j.ogm.annotation.NodeEntity;

@NodeEntity
/**
 * mirror of the cn.edu.hit.ices.service.entity.Service in neo4j
 * 这个类是Service在Neo4j中的镜像，同样的对于相关的一些其它对象(提供商、领域、Feature)也提供副本
 */
public class AtomicService {
    @Id
    @GeneratedValue
    private Long nodeId;

    /**
     * mirror from cn.edu.hit.ices.service.entity.Service 's id
     * @see cn.edu.hit.ices.service.entity.Service
     */
    private Long serviceId;
    private String serviceName;

}

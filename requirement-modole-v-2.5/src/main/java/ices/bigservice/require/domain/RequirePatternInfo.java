package ices.bigservice.require.domain;

import ices.bigservice.require.utils.DateUtil;
import ices.bigservice.require.utils.RewriteParam;

import java.util.Date;
import java.util.HashMap;
import java.util.Map;

/**
 * 需求模式相关信息
 */
public class RequirePatternInfo{
    public String name;
    public int rpId;
    public int frequency;
    public String description;
    public String domain;
    private Date timestamp;
    private Date fresh;
    private int support;
    private String md5;
    private static final Map<String, Float> scoreMap = new HashMap<>();
    public float calcScore() {
//        TODO 这里mouthDiff为0是因为rp的创建时间都想相同，没有比较意义
        if (!scoreMap.containsKey(md5)) {
            int mouthDiff = 0;
//        Date now = new Date();
//        int mouthDiff = DateUtil.getMonthDiff(now, fresh);
            float score = mouthDiff * RewriteParam.RP_FRESH_POWER + frequency * RewriteParam.RP_FREQUENCY_POWER;
            if (score > 80) {
                score = 80 + score / 200f;
            }
            scoreMap.put(md5, score);
        }


        return scoreMap.get(md5);
    }

    public String getMd5() {
        return md5;
    }

    public void setMd5(String md5) {
        this.md5 = md5;
    }

    public Date getTimestamp() {
        return timestamp;
    }

    public Date getFresh() {
        return fresh;
    }

    public void setFresh(Date fresh) {
        this.fresh = fresh;
    }

    public int getSupport() {
        return support;
    }

    public void setSupport(int support) {
        this.support = support;
    }

    public void setTimestamp(Date timestamp) {
        this.timestamp = timestamp;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getRpId() {
        return rpId;
    }

    public void setRpId(int rpId) {
        this.rpId = rpId;
    }

    public int getFrequency() {
        return frequency;
    }

    public void setFrequency(int frequency) {
        this.frequency = frequency;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDomain() {
        return domain;
    }

    public void setDomain(String domain) {
        this.domain = domain;
    }

    @Override
    public String toString() {
        return "RequirePatternInfo{" +
            "name='" + name + '\'' +
            ", rpId=" + rpId +
            ", frequency=" + frequency +
            ", description='" + description + '\'' +
            ", domain='" + domain + '\'' +
            ", timestamp=" + timestamp +
            ", fresh=" + fresh +
            ", support=" + support +
            ", md5='" + md5 + '\'' +
            '}';
    }
}

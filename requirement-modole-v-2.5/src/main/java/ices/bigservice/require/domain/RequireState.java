package ices.bigservice.require.domain;

public enum RequireState {
    COMMIT(0),
    MATCH_RP(1),
    MATCH_SP(2),
    GENERATE_PLAN(3),
    TEMP_SAVE(4);

    private int type;

    RequireState(int type) {
        this.type = type;
    }

    public int getType() {
        return type;
    }

    public static RequireState int2Enum(int sexType) {
        RequireState[] types = RequireState.values();
        for (RequireState type : types) {
            if (type.getType() == sexType) {
                return type;
            }
        }

        return RequireState.COMMIT;
    }

}

---@param obj Object
function bhvCameraLakitu_init(obj)
    run_anomaly_hooks(HOOK_ANOMALY_BHV_INIT, obj)
end

---@param obj Object
function bhvCameraLakitu_loop(obj)
    run_anomaly_hooks(HOOK_ANOMALY_BHV_UPDATE, obj)
end

id_bhvCameraLakitu = hook_behavior(id_bhvCameraLakitu, OBJ_LIST_LEVEL, false, bhvCameraLakitu_init, bhvCameraLakitu_loop, "bhvCameraLakitu")
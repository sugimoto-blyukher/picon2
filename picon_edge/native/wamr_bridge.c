#include <stdint.h>
#include <stdio.h>
#include "wasm_export.h"

int32_t run_wasm_add(
    uint8_t *buffer,
    uint32_t size,
    uint32_t a,
    uint32_t b,
    uint32_t *result
)
{
    char error[128] = {0};

    wasm_module_t module = NULL;
    wasm_module_inst_t instance = NULL;
    wasm_exec_env_t env = NULL;
    int32_t status = -1;

    if (!wasm_runtime_init())
        return -1;

    module = wasm_runtime_load(
        buffer, size, error, sizeof(error)
    );

    if (!module)
        goto cleanup;

    instance = wasm_runtime_instantiate(
        module, 64 * 1024, 0,
        error, sizeof(error)
    );

    if (!instance)
        goto cleanup;

    env = wasm_runtime_create_exec_env(
        instance, 64 * 1024
    );

    if (!env)
        goto cleanup;

    wasm_function_inst_t func =
        wasm_runtime_lookup_function(
            instance, "add"
        );

    if (!func)
        goto cleanup;

    uint32_t argv[2] = {a, b};

    if (!wasm_runtime_call_wasm(env, func, 2, argv)) {
        fprintf(stderr, "%s\n",
                wasm_runtime_get_exception(instance));
        goto cleanup;
    }

    *result = argv[0];
    status = 0;

cleanup:
    if (status != 0 && error[0])
        fprintf(stderr, "%s\n", error);

    if (env)
        wasm_runtime_destroy_exec_env(env);

    if (instance)
        wasm_runtime_deinstantiate(instance);

    if (module)
        wasm_runtime_unload(module);

    wasm_runtime_destroy();

    return status;
}
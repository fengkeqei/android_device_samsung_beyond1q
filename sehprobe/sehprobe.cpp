/*
 * Probe Samsung's SehCameraProvider extension (ISehCameraProvider).
 *
 * Why this is awkward:
 *  - AOSP's IServiceManager hands back a generic BpHwBase proxy; the vendor
 *    stub's _hidl_sehGetCameraIdList() needs the BpHwSehCameraProvider object
 *    that the vendor library itself builds, so the handle must come from
 *    ISehCameraProvider::getService() inside that library.
 *  - android::sp<T> is non-trivially-returnable, so on AArch64 the result is
 *    returned through x8 (hidden sret). A POD return type would be passed in
 *    x0 and corrupt the call - hence SpOut with a destructor.
 *  - _hidl_sehGetCameraIdList() takes android::hardware::IInterface*, which is
 *    a secondary base of BpHwSehCameraProvider. Without the vendor's generated
 *    headers the offset is unknown, so candidate offsets are tried in forked
 *    children; a wrong guess only kills the child.
 */
#include <cstdio>
#include <cstdint>
#include <cstring>
#include <dlfcn.h>
#include <functional>
#include <string>
#include <vector>

#include <sys/wait.h>
#include <unistd.h>

#include <android/hardware/camera/common/1.0/types.h>
#include <hidl/HidlSupport.h>

using ::android::hardware::hidl_string;
using ::android::hardware::hidl_vec;
using ::android::hardware::camera::common::V1_0::Status;

namespace {

/* sp<T> comes back through x8; a destructor forces that convention. */
struct SpOut {
    void* p;
    ~SpOut() {}
};

struct SehReturnVoid {
    uint8_t raw[16];
    ~SehReturnVoid() {}
};

using GetServiceFn = SpOut (*)(const std::string&, bool);
using SehGetCameraIdListFn = SehReturnVoid (*)(
        void* iinterface, void* instrumentor,
        std::function<void(Status, const hidl_vec<hidl_string>&)>);

constexpr const char* kGetServiceSym =
        "_ZN6vendor7samsung8hardware6camera8provider4V4_018ISehCameraProvider10getServiceERKNSt3__112basic_stringIcNS6_11char_traitsIcEENS6_9allocatorIcEEEEb";

constexpr const char* kSehGetListSym =
        "_ZN6vendor7samsung8hardware6camera8provider4V4_021BpHwSehCameraProvider24_hidl_sehGetCameraIdListEPN7android8hardware10IInterfaceEPNS7_7details16HidlInstrumentorENSt3__18functionIFvNS7_6camera6common4V1_06StatusERKNS7_8hidl_vecINS7_11hidl_stringEEEEEE";

SehGetCameraIdListFn g_sehGetList = nullptr;

void tryOffset(void* basePtr, size_t off) {
    auto cb = [](Status status, const hidl_vec<hidl_string>& list) {
        printf("  callback: status=%d count=%zu\n", (int)status, list.size());
        for (size_t i = 0; i < list.size(); i++) {
            printf("    id[%zu] = \"%s\"\n", i, list[i].c_str());
        }
        fflush(stdout);
    };
    SehReturnVoid ret = g_sehGetList(static_cast<char*>(basePtr) + off, nullptr, cb);
    (void)ret;
}

}  // namespace

int main() {
    const char* paths[] = {
            "/vendor/lib64/vendor.samsung.hardware.camera.provider@4.0.so",
            "/system/lib64/vendor.samsung.hardware.camera.provider@4.0.so",
    };
    void* handle = nullptr;
    for (const char* p : paths) {
        handle = dlopen(p, RTLD_NOW | RTLD_LOCAL);
        if (handle) break;
    }
    if (!handle) {
        printf("dlopen failed: %s\n", dlerror());
        return 1;
    }

    auto getService = reinterpret_cast<GetServiceFn>(dlsym(handle, kGetServiceSym));
    g_sehGetList = reinterpret_cast<SehGetCameraIdListFn>(dlsym(handle, kSehGetListSym));
    printf("getService=%p sehGetList=%p\n", (void*)getService, (void*)g_sehGetList);
    fflush(stdout);
    if (!getService || !g_sehGetList) return 2;

    SpOut svc = getService(std::string("legacy/0"), false);
    printf("BpHwSehCameraProvider -> %p\n", svc.p);
    fflush(stdout);
    if (!svc.p) return 3;

    for (size_t off = 0; off <= 0x400; off += 8) {
        pid_t pid = fork();
        if (pid == 0) {
            /* Re-acquire per child: a wrong offset can corrupt the shared
             * RefBase refcount, which lives in COW-shared memory. */
            SpOut fresh = getService(std::string("legacy/0"), false);
            if (fresh.p == nullptr) _exit(9);
            printf("=== try offset 0x%zx (obj %p) ===\n", off, fresh.p);
            fflush(stdout);
            tryOffset(fresh.p, off);
            printf("=== offset 0x%zx returned ===\n", off);
            fflush(stdout);
            _exit(0);
        }
        int st = 0;
        waitpid(pid, &st, 0);
        if (WIFEXITED(st)) {
            printf("offset 0x%zx: exit=%d\n", off, WEXITSTATUS(st));
            if (WEXITSTATUS(st) == 0) {
                printf(">>> usable offset: 0x%zx\n", off);
                break;
            }
        } else if (WIFSIGNALED(st)) {
            printf("offset 0x%zx: signal %d\n", off, WTERMSIG(st));
        }
        fflush(stdout);
    }
    return 0;
}

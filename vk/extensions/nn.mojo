from std.ffi import OwnedDLHandle, CStringSpan, c_char
from std.memory import ArcPointer
from vk.core_functions import GlobalFunctions
from vk.structs import *


struct ViSurface(Copyable):
    var _dlhandle: ArcPointer[OwnedDLHandle]
    var _create_vi_surface: def(
        instance: Instance,
        p_create_info: Ptr[ViSurfaceCreateInfoNN, ImmUnsafeUntrackedOrigin],
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
        p_surface: Ptr[SurfaceKHR, MutUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result

    def __init__[
        T: GlobalFunctions
    ](out self, global_functions: T, instance: Instance):
        self._dlhandle = global_functions.get_dlhandle()
        var get_instance_proc_addr = (
            global_functions.get_dlhandle()[].get_function[
                def(
                    instance: Instance,
                    p_name: CStringSpan[ImmStaticOrigin],
                ) thin abi("C") -> PFN_vkVoidFunction
            ]("vkGetInstanceProcAddr")
        )
        self._create_vi_surface = Ptr(
            to=get_instance_proc_addr(
                instance, "vkCreateViSurfaceNN".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._create_vi_surface)]()[]

    def create_vi_surface[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        instance: Instance,
        create_info: ViSurfaceCreateInfoNN,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
        mut surface: SurfaceKHR,
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCreateViSurfaceNN.html
        """
        return self._create_vi_surface(
            instance,
            Ptr(to=create_info)
            .unsafe_bitcast[ViSurfaceCreateInfoNN]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=surface)
            .unsafe_bitcast[SurfaceKHR]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

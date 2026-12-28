from std.ffi import OwnedDLHandle, CStringSpan, c_char
from std.memory import ArcPointer
from vk.core_functions import GlobalFunctions
from vk.structs import *


struct IosSurface(Copyable):
    var _dlhandle: ArcPointer[OwnedDLHandle]
    var _create_ios_surface: def(
        instance: Instance,
        p_create_info: Ptr[IOSSurfaceCreateInfoMVK, ImmUnsafeUntrackedOrigin],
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
        self._create_ios_surface = Ptr(
            to=get_instance_proc_addr(
                instance, "vkCreateIOSSurfaceMVK".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._create_ios_surface)]()[]

    def create_ios_surface[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        instance: Instance,
        create_info: IOSSurfaceCreateInfoMVK,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
        mut surface: SurfaceKHR,
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCreateIOSSurfaceMVK.html
        """
        return self._create_ios_surface(
            instance,
            Ptr(to=create_info)
            .unsafe_bitcast[IOSSurfaceCreateInfoMVK]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=surface)
            .unsafe_bitcast[SurfaceKHR]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )


struct MacosSurface(Copyable):
    var _dlhandle: ArcPointer[OwnedDLHandle]
    var _create_mac_os_surface: def(
        instance: Instance,
        p_create_info: Ptr[MacOSSurfaceCreateInfoMVK, ImmUnsafeUntrackedOrigin],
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
        self._create_mac_os_surface = Ptr(
            to=get_instance_proc_addr(
                instance, "vkCreateMacOSSurfaceMVK".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._create_mac_os_surface)]()[]

    def create_mac_os_surface[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        instance: Instance,
        create_info: MacOSSurfaceCreateInfoMVK,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
        mut surface: SurfaceKHR,
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCreateMacOSSurfaceMVK.html
        """
        return self._create_mac_os_surface(
            instance,
            Ptr(to=create_info)
            .unsafe_bitcast[MacOSSurfaceCreateInfoMVK]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=surface)
            .unsafe_bitcast[SurfaceKHR]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

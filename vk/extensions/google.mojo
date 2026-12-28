from std.ffi import OwnedDLHandle, CStringSpan, c_char
from std.memory import ArcPointer
from vk.core_functions import GlobalFunctions
from vk.structs import *


struct DisplayTiming(Copyable):
    var _dlhandle: ArcPointer[OwnedDLHandle]
    var _get_refresh_cycle_duration: def(
        device: Device,
        swapchain: SwapchainKHR,
        p_display_timing_properties: Ptr[
            RefreshCycleDurationGOOGLE, MutUnsafeUntrackedOrigin
        ],
    ) thin abi("C") -> Result
    var _get_past_presentation_timing: def(
        device: Device,
        swapchain: SwapchainKHR,
        p_presentation_timing_count: Ptr[UInt32, MutUnsafeUntrackedOrigin],
        p_presentation_timings: Optional[
            Ptr[PastPresentationTimingGOOGLE, MutUnsafeUntrackedOrigin]
        ],
    ) thin abi("C") -> Result

    def __init__[
        T: GlobalFunctions
    ](out self, global_functions: T, device: Device):
        self._dlhandle = global_functions.get_dlhandle()
        var get_device_proc_addr = (
            global_functions.get_dlhandle()[].get_function[
                def(
                    device: Device, p_name: CStringSpan[ImmStaticOrigin]
                ) thin abi("C") -> PFN_vkVoidFunction
            ]("vkGetDeviceProcAddr")
        )
        self._get_refresh_cycle_duration = Ptr(
            to=get_device_proc_addr(
                device, "vkGetRefreshCycleDurationGOOGLE".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._get_refresh_cycle_duration)]()[]
        self._get_past_presentation_timing = Ptr(
            to=get_device_proc_addr(
                device, "vkGetPastPresentationTimingGOOGLE".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._get_past_presentation_timing)]()[]

    def get_refresh_cycle_duration(
        self,
        device: Device,
        swapchain: SwapchainKHR,
        mut display_timing_properties: RefreshCycleDurationGOOGLE,
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetRefreshCycleDurationGOOGLE.html
        """
        return self._get_refresh_cycle_duration(
            device,
            swapchain,
            Ptr(to=display_timing_properties)
            .unsafe_bitcast[RefreshCycleDurationGOOGLE]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def get_past_presentation_timing[
        p_presentation_timings_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        swapchain: SwapchainKHR,
        mut presentation_timing_count: UInt32,
        p_presentation_timings: Optional[
            Ptr[PastPresentationTimingGOOGLE, p_presentation_timings_origin]
        ],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetPastPresentationTimingGOOGLE.html
        """
        return self._get_past_presentation_timing(
            device,
            swapchain,
            Ptr(to=presentation_timing_count)
            .unsafe_bitcast[UInt32]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
            Ptr(to=p_presentation_timings).unsafe_bitcast[
                Optional[
                    Ptr[PastPresentationTimingGOOGLE, MutUnsafeUntrackedOrigin]
                ]
            ]()[],
        )

    def get_past_presentation_timing[
        p_presentation_timings_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](self, device: Device, swapchain: SwapchainKHR) -> ListResult[
        PastPresentationTimingGOOGLE
    ]:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetPastPresentationTimingGOOGLE.html
        """
        var list = List[PastPresentationTimingGOOGLE]()
        var count: UInt32 = 0
        var result = Result.INCOMPLETE
        while result == Result.INCOMPLETE:
            result = self._get_past_presentation_timing(
                device,
                swapchain,
                Ptr(to=count)
                .unsafe_bitcast[UInt32]()
                .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                Optional[
                    Ptr[PastPresentationTimingGOOGLE, MutUnsafeUntrackedOrigin]
                ](),
            )
            if result == Result.SUCCESS:
                list.reserve(Int(count))
                result = self._get_past_presentation_timing(
                    device,
                    swapchain,
                    Ptr(to=count)
                    .unsafe_bitcast[UInt32]()
                    .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                    list.unsafe_ptr().unsafe_origin_cast[
                        MutUnsafeUntrackedOrigin
                    ](),
                )
                list._len = Int(count)
        return ListResult(list^, result)

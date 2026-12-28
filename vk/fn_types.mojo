from .structs import *


comptime PFN_vkInternalAllocationNotification = def(
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    size: UInt,
    allocation_type: InternalAllocationType,
    allocation_scope: SystemAllocationScope,
) thin abi("C")


comptime PFN_vkInternalFreeNotification = def(
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    size: UInt,
    allocation_type: InternalAllocationType,
    allocation_scope: SystemAllocationScope,
) thin abi("C")


comptime PFN_vkReallocationFunction = def(
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    p_original: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    size: UInt,
    alignment: UInt,
    allocation_scope: SystemAllocationScope,
) thin abi("C") -> Ptr[NoneType, MutUnsafeUntrackedOrigin]


comptime PFN_vkAllocationFunction = def(
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    size: UInt,
    alignment: UInt,
    allocation_scope: SystemAllocationScope,
) thin abi("C") -> Ptr[NoneType, MutUnsafeUntrackedOrigin]


comptime PFN_vkFreeFunction = def(
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    p_memory: Ptr[NoneType, MutUnsafeUntrackedOrigin],
) thin abi("C")


comptime PFN_vkVoidFunction = def() thin abi("C")


comptime PFN_vkDebugReportCallbackEXT = def(
    flags: DebugReportFlagsEXT,
    object_type: DebugReportObjectTypeEXT,
    object: UInt64,
    location: UInt,
    message_code: Int32,
    p_layer_prefix: CStringSpan[ImmUnsafeUntrackedOrigin],
    p_message: CStringSpan[ImmUnsafeUntrackedOrigin],
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
) thin abi("C") -> Bool32


comptime PFN_vkDebugUtilsMessengerCallbackEXT = def(
    message_severity: DebugUtilsMessageSeverityFlagBitsEXT,
    message_types: DebugUtilsMessageTypeFlagsEXT,
    p_callback_data: Ptr[
        DebugUtilsMessengerCallbackDataEXT, ImmUnsafeUntrackedOrigin
    ],
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
) thin abi("C") -> Bool32


comptime PFN_vkFaultCallbackFunction = def(
    unrecorded_faults: Bool32,
    fault_count: UInt32,
    p_faults: Ptr[FaultData, ImmUnsafeUntrackedOrigin],
) thin abi("C")


comptime PFN_vkDeviceMemoryReportCallbackEXT = def(
    p_callback_data: Ptr[DeviceMemoryReportCallbackDataEXT, ImmUnsafeUntrackedOrigin],
    p_user_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
) thin abi("C")


comptime PFN_vkGetInstanceProcAddrLUNARG = def(
    instance: Instance, p_name: CStringSpan[ImmUnsafeUntrackedOrigin]
) thin abi("C") -> PFN_vkVoidFunction

comptime DescriptorUpdateTemplateKHR = DescriptorUpdateTemplate
comptime SamplerYcbcrConversionKHR = SamplerYcbcrConversion
comptime PrivateDataSlotEXT = PrivateDataSlot


struct Instance(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt):
        self._value = value

    def value(self) -> UInt:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Instance(", hex(self._value), ")")


struct PhysicalDevice(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt):
        self._value = value

    def value(self) -> UInt:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("PhysicalDevice(", hex(self._value), ")")


struct Device(Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable):
    var _value: UInt
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt):
        self._value = value

    def value(self) -> UInt:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Device(", hex(self._value), ")")


struct Queue(Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable):
    var _value: UInt
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt):
        self._value = value

    def value(self) -> UInt:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Queue(", hex(self._value), ")")


struct CommandBuffer(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt):
        self._value = value

    def value(self) -> UInt:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("CommandBuffer(", hex(self._value), ")")


struct DeviceMemory(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DeviceMemory(", hex(self._value), ")")


struct CommandPool(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("CommandPool(", hex(self._value), ")")


struct Buffer(Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Buffer(", hex(self._value), ")")


struct BufferView(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("BufferView(", hex(self._value), ")")


struct Image(Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Image(", hex(self._value), ")")


struct ImageView(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("ImageView(", hex(self._value), ")")


struct ShaderModule(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("ShaderModule(", hex(self._value), ")")


struct Pipeline(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Pipeline(", hex(self._value), ")")


struct PipelineLayout(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("PipelineLayout(", hex(self._value), ")")


struct Sampler(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Sampler(", hex(self._value), ")")


struct DescriptorSet(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DescriptorSet(", hex(self._value), ")")


struct DescriptorSetLayout(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DescriptorSetLayout(", hex(self._value), ")")


struct DescriptorPool(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DescriptorPool(", hex(self._value), ")")


struct Fence(Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Fence(", hex(self._value), ")")


struct Semaphore(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Semaphore(", hex(self._value), ")")


struct Event(Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Event(", hex(self._value), ")")


struct QueryPool(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("QueryPool(", hex(self._value), ")")


struct Framebuffer(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("Framebuffer(", hex(self._value), ")")


struct RenderPass(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("RenderPass(", hex(self._value), ")")


struct PipelineCache(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("PipelineCache(", hex(self._value), ")")


struct PipelineBinaryKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("PipelineBinaryKHR(", hex(self._value), ")")


struct IndirectCommandsLayoutNV(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("IndirectCommandsLayoutNV(", hex(self._value), ")")


struct IndirectCommandsLayoutEXT(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("IndirectCommandsLayoutEXT(", hex(self._value), ")")


struct IndirectExecutionSetEXT(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("IndirectExecutionSetEXT(", hex(self._value), ")")


struct DescriptorUpdateTemplate(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DescriptorUpdateTemplate(", hex(self._value), ")")


struct SamplerYcbcrConversion(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("SamplerYcbcrConversion(", hex(self._value), ")")


struct ValidationCacheEXT(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("ValidationCacheEXT(", hex(self._value), ")")


struct AccelerationStructureKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("AccelerationStructureKHR(", hex(self._value), ")")


struct AccelerationStructureNV(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("AccelerationStructureNV(", hex(self._value), ")")


struct PerformanceConfigurationINTEL(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("PerformanceConfigurationINTEL(", hex(self._value), ")")


struct BufferCollectionFUCHSIA(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("BufferCollectionFUCHSIA(", hex(self._value), ")")


struct DeferredOperationKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DeferredOperationKHR(", hex(self._value), ")")


struct PrivateDataSlot(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("PrivateDataSlot(", hex(self._value), ")")


struct CuModuleNVX(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("CuModuleNVX(", hex(self._value), ")")


struct CuFunctionNVX(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("CuFunctionNVX(", hex(self._value), ")")


struct OpticalFlowSessionNV(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("OpticalFlowSessionNV(", hex(self._value), ")")


struct MicromapEXT(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("MicromapEXT(", hex(self._value), ")")


struct ShaderEXT(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("ShaderEXT(", hex(self._value), ")")


struct TensorARM(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("TensorARM(", hex(self._value), ")")


struct TensorViewARM(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("TensorViewARM(", hex(self._value), ")")


struct DataGraphPipelineSessionARM(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DataGraphPipelineSessionARM(", hex(self._value), ")")


struct DisplayKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DisplayKHR(", hex(self._value), ")")


struct DisplayModeKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DisplayModeKHR(", hex(self._value), ")")


struct SurfaceKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("SurfaceKHR(", hex(self._value), ")")


struct SwapchainKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("SwapchainKHR(", hex(self._value), ")")


struct DebugReportCallbackEXT(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DebugReportCallbackEXT(", hex(self._value), ")")


struct DebugUtilsMessengerEXT(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("DebugUtilsMessengerEXT(", hex(self._value), ")")


struct VideoSessionKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("VideoSessionKHR(", hex(self._value), ")")


struct VideoSessionParametersKHR(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("VideoSessionParametersKHR(", hex(self._value), ")")


struct SemaphoreSciSyncPoolNV(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("SemaphoreSciSyncPoolNV(", hex(self._value), ")")


struct CudaModuleNV(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("CudaModuleNV(", hex(self._value), ")")


struct CudaFunctionNV(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt64
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt64):
        self._value = value

    def value(self) -> UInt64:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("CudaFunctionNV(", hex(self._value), ")")


struct ExternalComputeQueueNV(
    Boolable, Equatable, Hashable, TrivialRegisterPassable, Writable
):
    var _value: UInt
    comptime NULL = Self(value=0)

    def __init__(out self, *, value: UInt):
        self._value = value

    def value(self) -> UInt:
        return self._value

    def __bool__(self) -> Bool:
        return self._value != 0

    def write_to(self, mut writer: Some[Writer]):
        writer.write("ExternalComputeQueueNV(", hex(self._value), ")")

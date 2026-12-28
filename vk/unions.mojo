from std.memory import unsafe_memcpy
from std.math import ceildiv
from std.sys import size_of
from .structs import *


comptime Ptr = Pointer


struct ClearColorValue(ImplicitlyCopyable):
    comptime _size = max(
        size_of[Array[Float32, Int(4)]](),
        size_of[Array[Int32, Int(4)]](),
        size_of[Array[UInt32, Int(4)]](),
    )
    comptime _AlignType = UInt32
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: Array[Float32, Int(4)]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Array[Float32, Int(4)]](),
        )

    def __init__(out self, value: Array[Int32, Int(4)]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Array[Int32, Int(4)]](),
        )

    def __init__(out self, value: Array[UInt32, Int(4)]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Array[UInt32, Int(4)]](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct ClearValue(ImplicitlyCopyable):
    comptime _size = max(
        size_of[ClearColorValue](),
        size_of[ClearDepthStencilValue](),
    )
    comptime _AlignType = UInt32
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: ClearColorValue):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[ClearColorValue](),
        )

    def __init__(out self, value: ClearDepthStencilValue):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[ClearDepthStencilValue](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct ClusterAccelerationStructureOpInputNV(ImplicitlyCopyable):
    comptime _size = max(
        size_of[
            Ptr[
                ClusterAccelerationStructureClustersBottomLevelInputNV,
                MutUnsafeUntrackedOrigin,
            ]
        ](),
        size_of[
            Ptr[
                ClusterAccelerationStructureTriangleClusterInputNV,
                MutUnsafeUntrackedOrigin,
            ]
        ](),
        size_of[
            Ptr[
                ClusterAccelerationStructureMoveObjectsInputNV,
                MutUnsafeUntrackedOrigin,
            ]
        ](),
    )
    comptime _AlignType = UInt
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(
        out self,
        value: Ptr[
            ClusterAccelerationStructureClustersBottomLevelInputNV,
            MutUnsafeUntrackedOrigin,
        ],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[
                    ClusterAccelerationStructureClustersBottomLevelInputNV,
                    MutUnsafeUntrackedOrigin,
                ]
            ](),
        )

    def __init__(
        out self,
        value: Ptr[
            ClusterAccelerationStructureTriangleClusterInputNV,
            MutUnsafeUntrackedOrigin,
        ],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[
                    ClusterAccelerationStructureTriangleClusterInputNV,
                    MutUnsafeUntrackedOrigin,
                ]
            ](),
        )

    def __init__(
        out self,
        value: Ptr[
            ClusterAccelerationStructureMoveObjectsInputNV,
            MutUnsafeUntrackedOrigin,
        ],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[
                    ClusterAccelerationStructureMoveObjectsInputNV,
                    MutUnsafeUntrackedOrigin,
                ]
            ](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct PerformanceCounterResultKHR(ImplicitlyCopyable):
    comptime _size = max(
        size_of[Int32](),
        size_of[Int64](),
        size_of[UInt32](),
        size_of[UInt64](),
        size_of[Float32](),
        size_of[Float64](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: Int32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Int32](),
        )

    def __init__(out self, value: Int64):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Int64](),
        )

    def __init__(out self, value: UInt32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[UInt32](),
        )

    def __init__(out self, value: UInt64):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[UInt64](),
        )

    def __init__(out self, value: Float32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Float32](),
        )

    def __init__(out self, value: Float64):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Float64](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct PerformanceValueDataINTEL(ImplicitlyCopyable):
    comptime _size = max(
        size_of[UInt32](),
        size_of[UInt64](),
        size_of[Float32](),
        size_of[Bool32](),
        size_of[CStringSpan[ImmUnsafeUntrackedOrigin]](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: UInt32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[UInt32](),
        )

    def __init__(out self, value: UInt64):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[UInt64](),
        )

    def __init__(out self, value: Float32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Float32](),
        )

    def __init__(out self, value: Bool32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Bool32](),
        )

    def __init__(out self, value: CStringSpan[ImmUnsafeUntrackedOrigin]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[CStringSpan[ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct PipelineExecutableStatisticValueKHR(ImplicitlyCopyable):
    comptime _size = max(
        size_of[Bool32](),
        size_of[Int64](),
        size_of[UInt64](),
        size_of[Float64](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: Bool32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Bool32](),
        )

    def __init__(out self, value: Int64):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Int64](),
        )

    def __init__(out self, value: UInt64):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[UInt64](),
        )

    def __init__(out self, value: Float64):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Float64](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct DeviceOrHostAddressKHR(ImplicitlyCopyable):
    comptime _size = max(
        size_of[DeviceAddress](),
        size_of[Ptr[NoneType, MutUnsafeUntrackedOrigin]](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: DeviceAddress):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DeviceAddress](),
        )

    def __init__(out self, value: Ptr[NoneType, MutUnsafeUntrackedOrigin]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[NoneType, MutUnsafeUntrackedOrigin]](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct DeviceOrHostAddressConstKHR(ImplicitlyCopyable):
    comptime _size = max(
        size_of[DeviceAddress](),
        size_of[Ptr[NoneType, ImmUnsafeUntrackedOrigin]](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: DeviceAddress):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DeviceAddress](),
        )

    def __init__(out self, value: Ptr[NoneType, ImmUnsafeUntrackedOrigin]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[NoneType, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct DeviceOrHostAddressConstAMDX(ImplicitlyCopyable):
    comptime _size = max(
        size_of[DeviceAddress](),
        size_of[Ptr[NoneType, ImmUnsafeUntrackedOrigin]](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: DeviceAddress):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DeviceAddress](),
        )

    def __init__(out self, value: Ptr[NoneType, ImmUnsafeUntrackedOrigin]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[NoneType, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct AccelerationStructureGeometryDataKHR(ImplicitlyCopyable):
    comptime _size = max(
        size_of[AccelerationStructureGeometryTrianglesDataKHR](),
        size_of[AccelerationStructureGeometryAabbsDataKHR](),
        size_of[AccelerationStructureGeometryInstancesDataKHR](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(
        out self, value: AccelerationStructureGeometryTrianglesDataKHR
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[AccelerationStructureGeometryTrianglesDataKHR](),
        )

    def __init__(out self, value: AccelerationStructureGeometryAabbsDataKHR):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[AccelerationStructureGeometryAabbsDataKHR](),
        )

    def __init__(
        out self, value: AccelerationStructureGeometryInstancesDataKHR
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[AccelerationStructureGeometryInstancesDataKHR](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct IndirectExecutionSetInfoEXT(ImplicitlyCopyable):
    comptime _size = max(
        size_of[Ptr[IndirectExecutionSetPipelineInfoEXT, ImmUnsafeUntrackedOrigin]](),
        size_of[Ptr[IndirectExecutionSetShaderInfoEXT, ImmUnsafeUntrackedOrigin]](),
    )
    comptime _AlignType = UInt
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(
        out self,
        value: Ptr[IndirectExecutionSetPipelineInfoEXT, ImmUnsafeUntrackedOrigin],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[IndirectExecutionSetPipelineInfoEXT, ImmUnsafeUntrackedOrigin]
            ](),
        )

    def __init__(
        out self,
        value: Ptr[IndirectExecutionSetShaderInfoEXT, ImmUnsafeUntrackedOrigin],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[IndirectExecutionSetShaderInfoEXT, ImmUnsafeUntrackedOrigin]
            ](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct IndirectCommandsTokenDataEXT(ImplicitlyCopyable):
    comptime _size = max(
        size_of[
            Ptr[IndirectCommandsPushConstantTokenEXT, ImmUnsafeUntrackedOrigin]
        ](),
        size_of[
            Ptr[IndirectCommandsVertexBufferTokenEXT, ImmUnsafeUntrackedOrigin]
        ](),
        size_of[Ptr[IndirectCommandsIndexBufferTokenEXT, ImmUnsafeUntrackedOrigin]](),
        size_of[
            Ptr[IndirectCommandsExecutionSetTokenEXT, ImmUnsafeUntrackedOrigin]
        ](),
    )
    comptime _AlignType = UInt
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(
        out self,
        value: Ptr[IndirectCommandsPushConstantTokenEXT, ImmUnsafeUntrackedOrigin],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[IndirectCommandsPushConstantTokenEXT, ImmUnsafeUntrackedOrigin]
            ](),
        )

    def __init__(
        out self,
        value: Ptr[IndirectCommandsVertexBufferTokenEXT, ImmUnsafeUntrackedOrigin],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[IndirectCommandsVertexBufferTokenEXT, ImmUnsafeUntrackedOrigin]
            ](),
        )

    def __init__(
        out self,
        value: Ptr[IndirectCommandsIndexBufferTokenEXT, ImmUnsafeUntrackedOrigin],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[IndirectCommandsIndexBufferTokenEXT, ImmUnsafeUntrackedOrigin]
            ](),
        )

    def __init__(
        out self,
        value: Ptr[IndirectCommandsExecutionSetTokenEXT, ImmUnsafeUntrackedOrigin],
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[IndirectCommandsExecutionSetTokenEXT, ImmUnsafeUntrackedOrigin]
            ](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct DescriptorDataEXT(ImplicitlyCopyable):
    comptime _size = max(
        size_of[Ptr[Sampler, ImmUnsafeUntrackedOrigin]](),
        size_of[Ptr[DescriptorImageInfo, ImmUnsafeUntrackedOrigin]](),
        size_of[Ptr[DescriptorAddressInfoEXT, ImmUnsafeUntrackedOrigin]](),
        size_of[DeviceAddress](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: Ptr[Sampler, ImmUnsafeUntrackedOrigin]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[Sampler, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(out self, value: Ptr[DescriptorImageInfo, ImmUnsafeUntrackedOrigin]):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[DescriptorImageInfo, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(
        out self, value: Ptr[DescriptorAddressInfoEXT, ImmUnsafeUntrackedOrigin]
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[DescriptorAddressInfoEXT, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(out self, value: DeviceAddress):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DeviceAddress](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct AccelerationStructureMotionInstanceDataNV(ImplicitlyCopyable):
    comptime _size = max(
        size_of[AccelerationStructureInstanceKHR](),
        size_of[AccelerationStructureMatrixMotionInstanceNV](),
        size_of[AccelerationStructureSRTMotionInstanceNV](),
    )
    comptime _AlignType = UInt64
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: AccelerationStructureInstanceKHR):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[AccelerationStructureInstanceKHR](),
        )

    def __init__(out self, value: AccelerationStructureMatrixMotionInstanceNV):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[AccelerationStructureMatrixMotionInstanceNV](),
        )

    def __init__(out self, value: AccelerationStructureSRTMotionInstanceNV):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[AccelerationStructureSRTMotionInstanceNV](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct ResourceDescriptorDataEXT(ImplicitlyCopyable):
    comptime _size = max(
        size_of[Ptr[ImageDescriptorInfoEXT, ImmUnsafeUntrackedOrigin]](),
        size_of[Ptr[TexelBufferDescriptorInfoEXT, ImmUnsafeUntrackedOrigin]](),
        size_of[Ptr[DeviceAddressRangeEXT, ImmUnsafeUntrackedOrigin]](),
        size_of[Ptr[TensorViewCreateInfoARM, ImmUnsafeUntrackedOrigin]](),
    )
    comptime _AlignType = UInt
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(
        out self, value: Ptr[ImageDescriptorInfoEXT, ImmUnsafeUntrackedOrigin]
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[ImageDescriptorInfoEXT, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(
        out self, value: Ptr[TexelBufferDescriptorInfoEXT, ImmUnsafeUntrackedOrigin]
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[
                Ptr[TexelBufferDescriptorInfoEXT, ImmUnsafeUntrackedOrigin]
            ](),
        )

    def __init__(
        out self, value: Ptr[DeviceAddressRangeEXT, ImmUnsafeUntrackedOrigin]
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[DeviceAddressRangeEXT, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(
        out self, value: Ptr[TensorViewCreateInfoARM, ImmUnsafeUntrackedOrigin]
    ):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[Ptr[TensorViewCreateInfoARM, ImmUnsafeUntrackedOrigin]](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()


struct DescriptorMappingSourceDataEXT(ImplicitlyCopyable):
    comptime _size = max(
        size_of[DescriptorMappingSourceConstantOffsetEXT](),
        size_of[DescriptorMappingSourcePushIndexEXT](),
        size_of[DescriptorMappingSourceIndirectIndexEXT](),
        size_of[DescriptorMappingSourceIndirectIndexArrayEXT](),
        size_of[DescriptorMappingSourceHeapDataEXT](),
        size_of[UInt32](),
        size_of[DescriptorMappingSourceIndirectAddressEXT](),
        size_of[DescriptorMappingSourceShaderRecordIndexEXT](),
    )
    comptime _AlignType = UInt
    comptime _InnerType = Array[
        Self._AlignType, ceildiv(Self._size, size_of[Self._AlignType]())
    ]
    var _value: Self._InnerType

    def __init__(out self, value: DescriptorMappingSourceConstantOffsetEXT):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DescriptorMappingSourceConstantOffsetEXT](),
        )

    def __init__(out self, value: DescriptorMappingSourcePushIndexEXT):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DescriptorMappingSourcePushIndexEXT](),
        )

    def __init__(out self, value: DescriptorMappingSourceIndirectIndexEXT):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DescriptorMappingSourceIndirectIndexEXT](),
        )

    def __init__(out self, value: DescriptorMappingSourceIndirectIndexArrayEXT):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DescriptorMappingSourceIndirectIndexArrayEXT](),
        )

    def __init__(out self, value: DescriptorMappingSourceHeapDataEXT):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DescriptorMappingSourceHeapDataEXT](),
        )

    def __init__(out self, value: UInt32):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[UInt32](),
        )

    def __init__(out self, value: DescriptorMappingSourceIndirectAddressEXT):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DescriptorMappingSourceIndirectAddressEXT](),
        )

    def __init__(out self, value: DescriptorMappingSourceShaderRecordIndexEXT):
        self._value = zero_init[Self._InnerType]()
        unsafe_memcpy(
            dest=Ptr(to=self._value).unsafe_bitcast[Byte](),
            src=Ptr(to=value).unsafe_bitcast[Byte](),
            count=size_of[DescriptorMappingSourceShaderRecordIndexEXT](),
        )

    def __init__(out self, *, copy: Self):
        self._value = copy._value.copy()

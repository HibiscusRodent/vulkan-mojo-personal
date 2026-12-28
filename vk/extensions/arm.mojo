from std.ffi import OwnedDLHandle, CStringSpan, c_char
from std.memory import ArcPointer
from vk.core_functions import GlobalFunctions
from vk.structs import *


struct Tensors(Copyable):
    var _dlhandle: ArcPointer[OwnedDLHandle]
    var _create_tensor: def(
        device: Device,
        p_create_info: Ptr[TensorCreateInfoARM, ImmUnsafeUntrackedOrigin],
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
        p_tensor: Ptr[TensorARM, MutUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result
    var _destroy_tensor: def(
        device: Device,
        tensor: TensorARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
    ) thin abi("C")
    var _create_tensor_view: def(
        device: Device,
        p_create_info: Ptr[TensorViewCreateInfoARM, ImmUnsafeUntrackedOrigin],
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
        p_view: Ptr[TensorViewARM, MutUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result
    var _destroy_tensor_view: def(
        device: Device,
        tensor_view: TensorViewARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
    ) thin abi("C")
    var _get_tensor_memory_requirements: def(
        device: Device,
        p_info: Ptr[TensorMemoryRequirementsInfoARM, ImmUnsafeUntrackedOrigin],
        p_memory_requirements: Ptr[
            MemoryRequirements2, MutUnsafeUntrackedOrigin
        ],
    ) thin abi("C")
    var _bind_tensor_memory: def(
        device: Device,
        bind_info_count: UInt32,
        p_bind_infos: Ptr[BindTensorMemoryInfoARM, ImmUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result
    var _get_device_tensor_memory_requirements: def(
        device: Device,
        p_info: Ptr[DeviceTensorMemoryRequirementsARM, ImmUnsafeUntrackedOrigin],
        p_memory_requirements: Ptr[
            MemoryRequirements2, MutUnsafeUntrackedOrigin
        ],
    ) thin abi("C")
    var _cmd_copy_tensor: def(
        command_buffer: CommandBuffer,
        p_copy_tensor_info: Ptr[CopyTensorInfoARM, ImmUnsafeUntrackedOrigin],
    ) thin abi("C")
    var _get_physical_device_external_tensor_properties: def(
        physical_device: PhysicalDevice,
        p_external_tensor_info: Ptr[
            PhysicalDeviceExternalTensorInfoARM, ImmUnsafeUntrackedOrigin
        ],
        p_external_tensor_properties: Ptr[
            ExternalTensorPropertiesARM, MutUnsafeUntrackedOrigin
        ],
    ) thin abi("C")
    var _get_tensor_opaque_capture_descriptor_data: def(
        device: Device,
        p_info: Ptr[TensorCaptureDescriptorDataInfoARM, ImmUnsafeUntrackedOrigin],
        p_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result
    var _get_tensor_view_opaque_capture_descriptor_data: def(
        device: Device,
        p_info: Ptr[TensorViewCaptureDescriptorDataInfoARM, ImmUnsafeUntrackedOrigin],
        p_data: Ptr[NoneType, MutUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result

    def __init__[
        T: GlobalFunctions
    ](out self, global_functions: T, instance: Instance, device: Device):
        self._dlhandle = global_functions.get_dlhandle()
        var get_instance_proc_addr = (
            global_functions.get_dlhandle()[].get_function[
                def(
                    instance: Instance,
                    p_name: CStringSpan[ImmStaticOrigin],
                ) thin abi("C") -> PFN_vkVoidFunction
            ]("vkGetInstanceProcAddr")
        )
        var get_device_proc_addr = (
            global_functions.get_dlhandle()[].get_function[
                def(
                    device: Device, p_name: CStringSpan[ImmStaticOrigin]
                ) thin abi("C") -> PFN_vkVoidFunction
            ]("vkGetDeviceProcAddr")
        )
        self._create_tensor = Ptr(
            to=get_device_proc_addr(
                device, "vkCreateTensorARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._create_tensor)]()[]
        self._destroy_tensor = Ptr(
            to=get_device_proc_addr(
                device, "vkDestroyTensorARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._destroy_tensor)]()[]
        self._create_tensor_view = Ptr(
            to=get_device_proc_addr(
                device, "vkCreateTensorViewARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._create_tensor_view)]()[]
        self._destroy_tensor_view = Ptr(
            to=get_device_proc_addr(
                device, "vkDestroyTensorViewARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._destroy_tensor_view)]()[]
        self._get_tensor_memory_requirements = Ptr(
            to=get_device_proc_addr(
                device, "vkGetTensorMemoryRequirementsARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._get_tensor_memory_requirements)]()[]
        self._bind_tensor_memory = Ptr(
            to=get_device_proc_addr(
                device, "vkBindTensorMemoryARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._bind_tensor_memory)]()[]
        self._get_device_tensor_memory_requirements = Ptr(
            to=get_device_proc_addr(
                device,
                "vkGetDeviceTensorMemoryRequirementsARM".as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(self._get_device_tensor_memory_requirements)
        ]()[]
        self._cmd_copy_tensor = Ptr(
            to=get_device_proc_addr(
                device, "vkCmdCopyTensorARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._cmd_copy_tensor)]()[]
        self._get_physical_device_external_tensor_properties = Ptr(
            to=get_instance_proc_addr(
                instance,
                "vkGetPhysicalDeviceExternalTensorPropertiesARM"
                .as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(self._get_physical_device_external_tensor_properties)
        ]()[]
        self._get_tensor_opaque_capture_descriptor_data = Ptr(
            to=get_device_proc_addr(
                device,
                "vkGetTensorOpaqueCaptureDescriptorDataARM".as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(self._get_tensor_opaque_capture_descriptor_data)
        ]()[]
        self._get_tensor_view_opaque_capture_descriptor_data = Ptr(
            to=get_device_proc_addr(
                device,
                "vkGetTensorViewOpaqueCaptureDescriptorDataARM"
                .as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(self._get_tensor_view_opaque_capture_descriptor_data)
        ]()[]

    def create_tensor[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        create_info: TensorCreateInfoARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
        mut tensor: TensorARM,
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCreateTensorARM.html
        """
        return self._create_tensor(
            device,
            Ptr(to=create_info)
            .unsafe_bitcast[TensorCreateInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=tensor)
            .unsafe_bitcast[TensorARM]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def destroy_tensor[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        tensor: TensorARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkDestroyTensorARM.html
        """
        return self._destroy_tensor(
            device,
            tensor,
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
        )

    def create_tensor_view[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        create_info: TensorViewCreateInfoARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
        mut view: TensorViewARM,
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCreateTensorViewARM.html
        """
        return self._create_tensor_view(
            device,
            Ptr(to=create_info)
            .unsafe_bitcast[TensorViewCreateInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=view)
            .unsafe_bitcast[TensorViewARM]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def destroy_tensor_view[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        tensor_view: TensorViewARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkDestroyTensorViewARM.html
        """
        return self._destroy_tensor_view(
            device,
            tensor_view,
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
        )

    def get_tensor_memory_requirements(
        self,
        device: Device,
        info: TensorMemoryRequirementsInfoARM,
        mut memory_requirements: MemoryRequirements2,
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetTensorMemoryRequirementsARM.html
        """
        return self._get_tensor_memory_requirements(
            device,
            Ptr(to=info)
            .unsafe_bitcast[TensorMemoryRequirementsInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=memory_requirements)
            .unsafe_bitcast[MemoryRequirements2]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def bind_tensor_memory[
        p_bind_infos_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        bind_info_count: UInt32,
        p_bind_infos: Ptr[BindTensorMemoryInfoARM, p_bind_infos_origin],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkBindTensorMemoryARM.html
        """
        return self._bind_tensor_memory(
            device,
            bind_info_count,
            Ptr(to=p_bind_infos).unsafe_bitcast[
                Ptr[BindTensorMemoryInfoARM, ImmUnsafeUntrackedOrigin]
            ]()[],
        )

    def get_device_tensor_memory_requirements(
        self,
        device: Device,
        info: DeviceTensorMemoryRequirementsARM,
        mut memory_requirements: MemoryRequirements2,
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetDeviceTensorMemoryRequirementsARM.html
        """
        return self._get_device_tensor_memory_requirements(
            device,
            Ptr(to=info)
            .unsafe_bitcast[DeviceTensorMemoryRequirementsARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=memory_requirements)
            .unsafe_bitcast[MemoryRequirements2]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def cmd_copy_tensor(
        self, command_buffer: CommandBuffer, copy_tensor_info: CopyTensorInfoARM
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCmdCopyTensorARM.html
        """
        return self._cmd_copy_tensor(
            command_buffer,
            Ptr(to=copy_tensor_info)
            .unsafe_bitcast[CopyTensorInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
        )

    def get_physical_device_external_tensor_properties(
        self,
        physical_device: PhysicalDevice,
        external_tensor_info: PhysicalDeviceExternalTensorInfoARM,
        mut external_tensor_properties: ExternalTensorPropertiesARM,
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetPhysicalDeviceExternalTensorPropertiesARM.html
        """
        return self._get_physical_device_external_tensor_properties(
            physical_device,
            Ptr(to=external_tensor_info)
            .unsafe_bitcast[PhysicalDeviceExternalTensorInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=external_tensor_properties)
            .unsafe_bitcast[ExternalTensorPropertiesARM]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def get_tensor_opaque_capture_descriptor_data[
        p_data_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        info: TensorCaptureDescriptorDataInfoARM,
        p_data: Ptr[NoneType, p_data_origin],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetTensorOpaqueCaptureDescriptorDataARM.html
        """
        return self._get_tensor_opaque_capture_descriptor_data(
            device,
            Ptr(to=info)
            .unsafe_bitcast[TensorCaptureDescriptorDataInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_data).unsafe_bitcast[
                Ptr[NoneType, MutUnsafeUntrackedOrigin]
            ]()[],
        )

    def get_tensor_view_opaque_capture_descriptor_data[
        p_data_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        info: TensorViewCaptureDescriptorDataInfoARM,
        p_data: Ptr[NoneType, p_data_origin],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetTensorViewOpaqueCaptureDescriptorDataARM.html
        """
        return self._get_tensor_view_opaque_capture_descriptor_data(
            device,
            Ptr(to=info)
            .unsafe_bitcast[TensorViewCaptureDescriptorDataInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_data).unsafe_bitcast[
                Ptr[NoneType, MutUnsafeUntrackedOrigin]
            ]()[],
        )


struct DataGraph(Copyable):
    var _dlhandle: ArcPointer[OwnedDLHandle]
    var _create_data_graph_pipelines: def(
        device: Device,
        deferred_operation: DeferredOperationKHR,
        pipeline_cache: PipelineCache,
        create_info_count: UInt32,
        p_create_infos: Ptr[DataGraphPipelineCreateInfoARM, ImmUnsafeUntrackedOrigin],
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
        p_pipelines: Ptr[Pipeline, MutUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result
    var _create_data_graph_pipeline_session: def(
        device: Device,
        p_create_info: Ptr[
            DataGraphPipelineSessionCreateInfoARM, ImmUnsafeUntrackedOrigin
        ],
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
        p_session: Ptr[DataGraphPipelineSessionARM, MutUnsafeUntrackedOrigin],
    ) thin abi("C") -> Result
    var _get_data_graph_pipeline_session_bind_point_requirements: def(
        device: Device,
        p_info: Ptr[
            DataGraphPipelineSessionBindPointRequirementsInfoARM,
            ImmUnsafeUntrackedOrigin,
        ],
        p_bind_point_requirement_count: Ptr[UInt32, MutUnsafeUntrackedOrigin],
        p_bind_point_requirements: Optional[
            Ptr[
                DataGraphPipelineSessionBindPointRequirementARM,
                MutUnsafeUntrackedOrigin,
            ]
        ],
    ) thin abi("C") -> Result
    var _get_data_graph_pipeline_session_memory_requirements: def(
        device: Device,
        p_info: Ptr[
            DataGraphPipelineSessionMemoryRequirementsInfoARM,
            ImmUnsafeUntrackedOrigin,
        ],
        p_memory_requirements: Ptr[
            MemoryRequirements2, MutUnsafeUntrackedOrigin
        ],
    ) thin abi("C")
    var _bind_data_graph_pipeline_session_memory: def(
        device: Device,
        bind_info_count: UInt32,
        p_bind_infos: Ptr[
            BindDataGraphPipelineSessionMemoryInfoARM, ImmUnsafeUntrackedOrigin
        ],
    ) thin abi("C") -> Result
    var _destroy_data_graph_pipeline_session: def(
        device: Device,
        session: DataGraphPipelineSessionARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]],
    ) thin abi("C")
    var _cmd_dispatch_data_graph: def(
        command_buffer: CommandBuffer,
        session: DataGraphPipelineSessionARM,
        p_info: Optional[
            Ptr[DataGraphPipelineDispatchInfoARM, ImmUnsafeUntrackedOrigin]
        ],
    ) thin abi("C")
    var _get_data_graph_pipeline_available_properties: def(
        device: Device,
        p_pipeline_info: Ptr[DataGraphPipelineInfoARM, ImmUnsafeUntrackedOrigin],
        p_properties_count: Ptr[UInt32, MutUnsafeUntrackedOrigin],
        p_properties: Optional[
            Ptr[DataGraphPipelinePropertyARM, MutUnsafeUntrackedOrigin]
        ],
    ) thin abi("C") -> Result
    var _get_data_graph_pipeline_properties: def(
        device: Device,
        p_pipeline_info: Ptr[DataGraphPipelineInfoARM, ImmUnsafeUntrackedOrigin],
        properties_count: UInt32,
        p_properties: Ptr[
            DataGraphPipelinePropertyQueryResultARM, MutUnsafeUntrackedOrigin
        ],
    ) thin abi("C") -> Result
    var _get_physical_device_queue_family_data_graph_properties: def(
        physical_device: PhysicalDevice,
        queue_family_index: UInt32,
        p_queue_family_data_graph_property_count: Ptr[
            UInt32, MutUnsafeUntrackedOrigin
        ],
        p_queue_family_data_graph_properties: Optional[
            Ptr[QueueFamilyDataGraphPropertiesARM, MutUnsafeUntrackedOrigin]
        ],
    ) thin abi("C") -> Result
    var _get_physical_device_queue_family_data_graph_processing_engine_properties: def(
        physical_device: PhysicalDevice,
        p_queue_family_data_graph_processing_engine_info: Ptr[
            PhysicalDeviceQueueFamilyDataGraphProcessingEngineInfoARM,
            ImmUnsafeUntrackedOrigin,
        ],
        p_queue_family_data_graph_processing_engine_properties: Ptr[
            QueueFamilyDataGraphProcessingEnginePropertiesARM,
            MutUnsafeUntrackedOrigin,
        ],
    ) thin abi(
        "C"
    )

    def __init__[
        T: GlobalFunctions
    ](out self, global_functions: T, instance: Instance, device: Device):
        self._dlhandle = global_functions.get_dlhandle()
        var get_instance_proc_addr = (
            global_functions.get_dlhandle()[].get_function[
                def(
                    instance: Instance,
                    p_name: CStringSpan[ImmStaticOrigin],
                ) thin abi("C") -> PFN_vkVoidFunction
            ]("vkGetInstanceProcAddr")
        )
        var get_device_proc_addr = (
            global_functions.get_dlhandle()[].get_function[
                def(
                    device: Device, p_name: CStringSpan[ImmStaticOrigin]
                ) thin abi("C") -> PFN_vkVoidFunction
            ]("vkGetDeviceProcAddr")
        )
        self._create_data_graph_pipelines = Ptr(
            to=get_device_proc_addr(
                device, "vkCreateDataGraphPipelinesARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._create_data_graph_pipelines)]()[]
        self._create_data_graph_pipeline_session = Ptr(
            to=get_device_proc_addr(
                device,
                "vkCreateDataGraphPipelineSessionARM".as_c_string_span(),
            )
        ).unsafe_bitcast[type_of(self._create_data_graph_pipeline_session)]()[]
        self._get_data_graph_pipeline_session_bind_point_requirements = Ptr(
            to=get_device_proc_addr(
                device,
                "vkGetDataGraphPipelineSessionBindPointRequirementsARM"
                .as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(
                self._get_data_graph_pipeline_session_bind_point_requirements
            )
        ]()[]
        self._get_data_graph_pipeline_session_memory_requirements = Ptr(
            to=get_device_proc_addr(
                device,
                "vkGetDataGraphPipelineSessionMemoryRequirementsARM"
                .as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(self._get_data_graph_pipeline_session_memory_requirements)
        ]()[]
        self._bind_data_graph_pipeline_session_memory = Ptr(
            to=get_device_proc_addr(
                device,
                "vkBindDataGraphPipelineSessionMemoryARM".as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(self._bind_data_graph_pipeline_session_memory)
        ]()[]
        self._destroy_data_graph_pipeline_session = Ptr(
            to=get_device_proc_addr(
                device,
                "vkDestroyDataGraphPipelineSessionARM".as_c_string_span(),
            )
        ).unsafe_bitcast[type_of(self._destroy_data_graph_pipeline_session)]()[]
        self._cmd_dispatch_data_graph = Ptr(
            to=get_device_proc_addr(
                device, "vkCmdDispatchDataGraphARM".as_c_string_span()
            )
        ).unsafe_bitcast[type_of(self._cmd_dispatch_data_graph)]()[]
        self._get_data_graph_pipeline_available_properties = Ptr(
            to=get_device_proc_addr(
                device,
                "vkGetDataGraphPipelineAvailablePropertiesARM".as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(self._get_data_graph_pipeline_available_properties)
        ]()[]
        self._get_data_graph_pipeline_properties = Ptr(
            to=get_device_proc_addr(
                device,
                "vkGetDataGraphPipelinePropertiesARM".as_c_string_span(),
            )
        ).unsafe_bitcast[type_of(self._get_data_graph_pipeline_properties)]()[]
        self._get_physical_device_queue_family_data_graph_properties = Ptr(
            to=get_instance_proc_addr(
                instance,
                "vkGetPhysicalDeviceQueueFamilyDataGraphPropertiesARM"
                .as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(
                self._get_physical_device_queue_family_data_graph_properties
            )
        ]()[]
        self._get_physical_device_queue_family_data_graph_processing_engine_properties = Ptr(
            to=get_instance_proc_addr(
                instance,
                "vkGetPhysicalDeviceQueueFamilyDataGraphProcessingEnginePropertiesARM"
                .as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(
                self._get_physical_device_queue_family_data_graph_processing_engine_properties
            )
        ]()[]

    def create_data_graph_pipelines[
        p_create_infos_origin: ImmOrigin = ImmUnsafeUntrackedOrigin,
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin,
        p_pipelines_origin: MutOrigin = MutUnsafeUntrackedOrigin,
    ](
        self,
        device: Device,
        deferred_operation: DeferredOperationKHR,
        pipeline_cache: PipelineCache,
        create_info_count: UInt32,
        p_create_infos: Ptr[
            DataGraphPipelineCreateInfoARM, p_create_infos_origin
        ],
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
        p_pipelines: Ptr[Pipeline, p_pipelines_origin],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCreateDataGraphPipelinesARM.html
        """
        return self._create_data_graph_pipelines(
            device,
            deferred_operation,
            pipeline_cache,
            create_info_count,
            Ptr(to=p_create_infos).unsafe_bitcast[
                Ptr[DataGraphPipelineCreateInfoARM, ImmUnsafeUntrackedOrigin]
            ]()[],
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=p_pipelines).unsafe_bitcast[
                Ptr[Pipeline, MutUnsafeUntrackedOrigin]
            ]()[],
        )

    def create_data_graph_pipeline_session[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        create_info: DataGraphPipelineSessionCreateInfoARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
        mut session: DataGraphPipelineSessionARM,
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCreateDataGraphPipelineSessionARM.html
        """
        return self._create_data_graph_pipeline_session(
            device,
            Ptr(to=create_info)
            .unsafe_bitcast[DataGraphPipelineSessionCreateInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=session)
            .unsafe_bitcast[DataGraphPipelineSessionARM]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def get_data_graph_pipeline_session_bind_point_requirements[
        p_bind_point_requirements_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        info: DataGraphPipelineSessionBindPointRequirementsInfoARM,
        mut bind_point_requirement_count: UInt32,
        p_bind_point_requirements: Optional[
            Ptr[
                DataGraphPipelineSessionBindPointRequirementARM,
                p_bind_point_requirements_origin,
            ]
        ],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetDataGraphPipelineSessionBindPointRequirementsARM.html
        """
        return self._get_data_graph_pipeline_session_bind_point_requirements(
            device,
            Ptr(to=info)
            .unsafe_bitcast[
                DataGraphPipelineSessionBindPointRequirementsInfoARM
            ]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=bind_point_requirement_count)
            .unsafe_bitcast[UInt32]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
            Ptr(to=p_bind_point_requirements).unsafe_bitcast[
                Optional[
                    Ptr[
                        DataGraphPipelineSessionBindPointRequirementARM,
                        MutUnsafeUntrackedOrigin,
                    ]
                ]
            ]()[],
        )

    def get_data_graph_pipeline_session_bind_point_requirements[
        p_bind_point_requirements_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        info: DataGraphPipelineSessionBindPointRequirementsInfoARM,
    ) -> ListResult[DataGraphPipelineSessionBindPointRequirementARM]:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetDataGraphPipelineSessionBindPointRequirementsARM.html
        """
        var list = List[DataGraphPipelineSessionBindPointRequirementARM]()
        var count: UInt32 = 0
        var result = Result.INCOMPLETE
        while result == Result.INCOMPLETE:
            result = (
                self._get_data_graph_pipeline_session_bind_point_requirements(
                    device,
                    Ptr(to=info)
                    .unsafe_bitcast[
                        DataGraphPipelineSessionBindPointRequirementsInfoARM
                    ]()
                    .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
                    Ptr(to=count)
                    .unsafe_bitcast[UInt32]()
                    .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                    Optional[
                        Ptr[
                            DataGraphPipelineSessionBindPointRequirementARM,
                            MutUnsafeUntrackedOrigin,
                        ]
                    ](),
                )
            )
            if result == Result.SUCCESS:
                list.reserve(Int(count))
                result = self._get_data_graph_pipeline_session_bind_point_requirements(
                    device,
                    Ptr(to=info)
                    .unsafe_bitcast[
                        DataGraphPipelineSessionBindPointRequirementsInfoARM
                    ]()
                    .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
                    Ptr(to=count)
                    .unsafe_bitcast[UInt32]()
                    .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                    list.unsafe_ptr().unsafe_origin_cast[
                        MutUnsafeUntrackedOrigin
                    ](),
                )
                list._len = Int(count)
        return ListResult(list^, result)

    def get_data_graph_pipeline_session_memory_requirements(
        self,
        device: Device,
        info: DataGraphPipelineSessionMemoryRequirementsInfoARM,
        mut memory_requirements: MemoryRequirements2,
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetDataGraphPipelineSessionMemoryRequirementsARM.html
        """
        return self._get_data_graph_pipeline_session_memory_requirements(
            device,
            Ptr(to=info)
            .unsafe_bitcast[DataGraphPipelineSessionMemoryRequirementsInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=memory_requirements)
            .unsafe_bitcast[MemoryRequirements2]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )

    def bind_data_graph_pipeline_session_memory[
        p_bind_infos_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        bind_info_count: UInt32,
        p_bind_infos: Ptr[
            BindDataGraphPipelineSessionMemoryInfoARM, p_bind_infos_origin
        ],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkBindDataGraphPipelineSessionMemoryARM.html
        """
        return self._bind_data_graph_pipeline_session_memory(
            device,
            bind_info_count,
            Ptr(to=p_bind_infos).unsafe_bitcast[
                Ptr[
                    BindDataGraphPipelineSessionMemoryInfoARM,
                    ImmUnsafeUntrackedOrigin,
                ]
            ]()[],
        )

    def destroy_data_graph_pipeline_session[
        p_allocator_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        session: DataGraphPipelineSessionARM,
        p_allocator: Optional[Ptr[AllocationCallbacks, p_allocator_origin]],
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkDestroyDataGraphPipelineSessionARM.html
        """
        return self._destroy_data_graph_pipeline_session(
            device,
            session,
            Ptr(to=p_allocator).unsafe_bitcast[
                Optional[Ptr[AllocationCallbacks, ImmUnsafeUntrackedOrigin]]
            ]()[],
        )

    def cmd_dispatch_data_graph[
        p_info_origin: ImmOrigin = ImmUnsafeUntrackedOrigin
    ](
        self,
        command_buffer: CommandBuffer,
        session: DataGraphPipelineSessionARM,
        p_info: Optional[Ptr[DataGraphPipelineDispatchInfoARM, p_info_origin]],
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkCmdDispatchDataGraphARM.html
        """
        return self._cmd_dispatch_data_graph(
            command_buffer,
            session,
            Ptr(to=p_info).unsafe_bitcast[
                Optional[
                    Ptr[DataGraphPipelineDispatchInfoARM, ImmUnsafeUntrackedOrigin]
                ]
            ]()[],
        )

    def get_data_graph_pipeline_available_properties[
        p_properties_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        pipeline_info: DataGraphPipelineInfoARM,
        mut properties_count: UInt32,
        p_properties: Optional[
            Ptr[DataGraphPipelinePropertyARM, p_properties_origin]
        ],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetDataGraphPipelineAvailablePropertiesARM.html
        """
        return self._get_data_graph_pipeline_available_properties(
            device,
            Ptr(to=pipeline_info)
            .unsafe_bitcast[DataGraphPipelineInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=properties_count)
            .unsafe_bitcast[UInt32]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
            Ptr(to=p_properties).unsafe_bitcast[
                Optional[
                    Ptr[DataGraphPipelinePropertyARM, MutUnsafeUntrackedOrigin]
                ]
            ]()[],
        )

    def get_data_graph_pipeline_available_properties[
        p_properties_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self, device: Device, pipeline_info: DataGraphPipelineInfoARM
    ) -> ListResult[DataGraphPipelinePropertyARM]:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetDataGraphPipelineAvailablePropertiesARM.html
        """
        var list = List[DataGraphPipelinePropertyARM]()
        var count: UInt32 = 0
        var result = Result.INCOMPLETE
        while result == Result.INCOMPLETE:
            result = self._get_data_graph_pipeline_available_properties(
                device,
                Ptr(to=pipeline_info)
                .unsafe_bitcast[DataGraphPipelineInfoARM]()
                .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
                Ptr(to=count)
                .unsafe_bitcast[UInt32]()
                .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                Optional[
                    Ptr[DataGraphPipelinePropertyARM, MutUnsafeUntrackedOrigin]
                ](),
            )
            if result == Result.SUCCESS:
                list.reserve(Int(count))
                result = self._get_data_graph_pipeline_available_properties(
                    device,
                    Ptr(to=pipeline_info)
                    .unsafe_bitcast[DataGraphPipelineInfoARM]()
                    .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
                    Ptr(to=count)
                    .unsafe_bitcast[UInt32]()
                    .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                    list.unsafe_ptr().unsafe_origin_cast[
                        MutUnsafeUntrackedOrigin
                    ](),
                )
                list._len = Int(count)
        return ListResult(list^, result)

    def get_data_graph_pipeline_properties[
        p_properties_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        device: Device,
        pipeline_info: DataGraphPipelineInfoARM,
        properties_count: UInt32,
        p_properties: Ptr[
            DataGraphPipelinePropertyQueryResultARM, p_properties_origin
        ],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetDataGraphPipelinePropertiesARM.html
        """
        return self._get_data_graph_pipeline_properties(
            device,
            Ptr(to=pipeline_info)
            .unsafe_bitcast[DataGraphPipelineInfoARM]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            properties_count,
            Ptr(to=p_properties).unsafe_bitcast[
                Ptr[
                    DataGraphPipelinePropertyQueryResultARM,
                    MutUnsafeUntrackedOrigin,
                ]
            ]()[],
        )

    def get_physical_device_queue_family_data_graph_properties[
        p_queue_family_data_graph_properties_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self,
        physical_device: PhysicalDevice,
        queue_family_index: UInt32,
        mut queue_family_data_graph_property_count: UInt32,
        p_queue_family_data_graph_properties: Optional[
            Ptr[
                QueueFamilyDataGraphPropertiesARM,
                p_queue_family_data_graph_properties_origin,
            ]
        ],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetPhysicalDeviceQueueFamilyDataGraphPropertiesARM.html
        """
        return self._get_physical_device_queue_family_data_graph_properties(
            physical_device,
            queue_family_index,
            Ptr(to=queue_family_data_graph_property_count)
            .unsafe_bitcast[UInt32]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
            Ptr(to=p_queue_family_data_graph_properties).unsafe_bitcast[
                Optional[
                    Ptr[
                        QueueFamilyDataGraphPropertiesARM,
                        MutUnsafeUntrackedOrigin,
                    ]
                ]
            ]()[],
        )

    def get_physical_device_queue_family_data_graph_properties[
        p_queue_family_data_graph_properties_origin: MutOrigin = MutUnsafeUntrackedOrigin
    ](
        self, physical_device: PhysicalDevice, queue_family_index: UInt32
    ) -> ListResult[QueueFamilyDataGraphPropertiesARM]:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetPhysicalDeviceQueueFamilyDataGraphPropertiesARM.html
        """
        var list = List[QueueFamilyDataGraphPropertiesARM]()
        var count: UInt32 = 0
        var result = Result.INCOMPLETE
        while result == Result.INCOMPLETE:
            result = (
                self._get_physical_device_queue_family_data_graph_properties(
                    physical_device,
                    queue_family_index,
                    Ptr(to=count)
                    .unsafe_bitcast[UInt32]()
                    .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                    Optional[
                        Ptr[
                            QueueFamilyDataGraphPropertiesARM,
                            MutUnsafeUntrackedOrigin,
                        ]
                    ](),
                )
            )
            if result == Result.SUCCESS:
                list.reserve(Int(count))
                result = self._get_physical_device_queue_family_data_graph_properties(
                    physical_device,
                    queue_family_index,
                    Ptr(to=count)
                    .unsafe_bitcast[UInt32]()
                    .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
                    list.unsafe_ptr().unsafe_origin_cast[
                        MutUnsafeUntrackedOrigin
                    ](),
                )
                list._len = Int(count)
        return ListResult(list^, result)

    def get_physical_device_queue_family_data_graph_processing_engine_properties(
        self,
        physical_device: PhysicalDevice,
        queue_family_data_graph_processing_engine_info: PhysicalDeviceQueueFamilyDataGraphProcessingEngineInfoARM,
        mut queue_family_data_graph_processing_engine_properties: QueueFamilyDataGraphProcessingEnginePropertiesARM,
    ):
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkGetPhysicalDeviceQueueFamilyDataGraphProcessingEnginePropertiesARM.html
        """
        return self._get_physical_device_queue_family_data_graph_processing_engine_properties(
            physical_device,
            Ptr(to=queue_family_data_graph_processing_engine_info)
            .unsafe_bitcast[
                PhysicalDeviceQueueFamilyDataGraphProcessingEngineInfoARM
            ]()
            .unsafe_origin_cast[ImmUnsafeUntrackedOrigin](),
            Ptr(to=queue_family_data_graph_processing_engine_properties)
            .unsafe_bitcast[QueueFamilyDataGraphProcessingEnginePropertiesARM]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
        )


struct PerformanceCountersByRegion(Copyable):
    var _dlhandle: ArcPointer[OwnedDLHandle]
    var _enumerate_physical_device_queue_family_performance_counters_by_region: def(
        physical_device: PhysicalDevice,
        queue_family_index: UInt32,
        p_counter_count: Ptr[UInt32, MutUnsafeUntrackedOrigin],
        p_counters: Optional[
            Ptr[PerformanceCounterARM, MutUnsafeUntrackedOrigin]
        ],
        p_counter_descriptions: Optional[
            Ptr[PerformanceCounterDescriptionARM, MutUnsafeUntrackedOrigin]
        ],
    ) thin abi(
        "C"
    ) -> Result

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
        self._enumerate_physical_device_queue_family_performance_counters_by_region = Ptr(
            to=get_instance_proc_addr(
                instance,
                "vkEnumeratePhysicalDeviceQueueFamilyPerformanceCountersByRegionARM"
                .as_c_string_span(),
            )
        ).unsafe_bitcast[
            type_of(
                self._enumerate_physical_device_queue_family_performance_counters_by_region
            )
        ]()[]

    def enumerate_physical_device_queue_family_performance_counters_by_region[
        p_counters_origin: MutOrigin = MutUnsafeUntrackedOrigin,
        p_counter_descriptions_origin: MutOrigin = MutUnsafeUntrackedOrigin,
    ](
        self,
        physical_device: PhysicalDevice,
        queue_family_index: UInt32,
        mut counter_count: UInt32,
        p_counters: Optional[Ptr[PerformanceCounterARM, p_counters_origin]],
        p_counter_descriptions: Optional[
            Ptr[PerformanceCounterDescriptionARM, p_counter_descriptions_origin]
        ],
    ) -> Result:
        """See official vulkan docs for details.

        https://registry.khronos.org/vulkan/specs/latest/man/html/vkEnumeratePhysicalDeviceQueueFamilyPerformanceCountersByRegionARM.html
        """
        return self._enumerate_physical_device_queue_family_performance_counters_by_region(
            physical_device,
            queue_family_index,
            Ptr(to=counter_count)
            .unsafe_bitcast[UInt32]()
            .unsafe_origin_cast[MutUnsafeUntrackedOrigin](),
            Ptr(to=p_counters).unsafe_bitcast[
                Optional[Ptr[PerformanceCounterARM, MutUnsafeUntrackedOrigin]]
            ]()[],
            Ptr(to=p_counter_descriptions).unsafe_bitcast[
                Optional[
                    Ptr[
                        PerformanceCounterDescriptionARM,
                        MutUnsafeUntrackedOrigin,
                    ]
                ]
            ]()[],
        )

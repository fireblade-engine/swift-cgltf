import cgLTF
import Testing

@Test func testCgLTFOptionsAndSizes() throws {
    let options = cgltf_options()
    #expect(options.type == cgltf_file_type_invalid)

    #expect(cgltf_num_components(cgltf_type_scalar) == 1)
    #expect(cgltf_num_components(cgltf_type_vec2) == 2)
    #expect(cgltf_num_components(cgltf_type_vec3) == 3)
    #expect(cgltf_num_components(cgltf_type_vec4) == 4)
    #expect(cgltf_num_components(cgltf_type_mat4) == 16)

    #expect(cgltf_component_size(cgltf_component_type_r_8u) == 1)
    #expect(cgltf_component_size(cgltf_component_type_r_16u) == 2)
    #expect(cgltf_component_size(cgltf_component_type_r_32f) == 4)

    #expect(cgltf_calc_size(cgltf_type_vec3, cgltf_component_type_r_32f) == 12)
}

@Test func testCgLTFParseInvalidData() throws {
    var options = cgltf_options()
    var dataPtr: UnsafeMutablePointer<cgltf_data>?
    let dummyData = [UInt8](repeating: 0, count: 16)

    let result = dummyData.withUnsafeBytes { ptr in
        cgltf_parse(&options, ptr.baseAddress, ptr.count, &dataPtr)
    }

    #expect(result != cgltf_result_success)
    if dataPtr != nil {
        cgltf_free(dataPtr)
    }
}

package nvtt

when ODIN_OS == .Linux {
	foreign import lib "libnvtt.so.30205"
} else when ODIN_OS == .Windows {
	foreign import lib "nvtt.dll"
}

@(default_calling_convention = "c")
foreign lib {
	// `nvttCreateCompressionOptions`
	@(link_name = "nvttCreateCompressionOptions")
	compress_options_create :: proc() -> Compression_Options ---

	// `nvttDestroyCompressionOptions`
	@(link_name = "nvttDestroyCompressionOptions")
	compress_options_destroy :: proc(o: Compression_Options) ---

	// `nvttResetCompressionOptions`
	@(link_name = "nvttResetCompressionOptions")
	compress_options_reset :: proc(o: Compression_Options) ---

	// `nvttSetCompressionOptionsFormat`
	@(link_name = "nvttSetCompressionOptionsFormat")
	compress_options_set_format :: proc(options: Compression_Options, format: Format) ---

	// `nvttSetCompressionOptionsQuality`
	@(link_name = "nvttSetCompressionOptionsQuality")
	compress_options_set_quality :: proc(options: Compression_Options, quality: Quality) ---

	// `nvttSetCompressionOptionsColorWeights`
	@(link_name = "nvttSetCompressionOptionsColorWeights")
	compress_options_set_color_weights :: proc(options: Compression_Options, r, g, b, a: f32) ---

	// `nvttSetCompressionOptionsPixelFormat`
	@(link_name = "nvttSetCompressionOptionsPixelFormat")
	compress_options_set_pixel_format :: proc(options: Compression_Options, bitcount, rmask, gmask, bmask, amask: u32) ---

	// `nvttSetCompressionOptionsPixelType`
	@(link_name = "nvttSetCompressionOptionsPixelType")
	compress_options_set_pixel_type :: proc(options: Compression_Options, pixel_type: Pixel_Type) ---

	// `nvttSetCompressionOptionsPitchAlignment`
	@(link_name = "nvttSetCompressionOptionsPitchAlignment")
	compress_options_set_pitch_alignment :: proc(options: Compression_Options, pitch_alignment: i32) ---

	// `nvttSetCompressionOptionsQuantization`
	@(link_name = "nvttSetCompressionOptionsQuantization")
	compress_options_set_quantization :: proc(options: Compression_Options, color_dithering, alpha_dithering, binary_alpha: bool, alpha_threshold: i32) ---

	// `nvttGetCompressionOptionsD3D9Format`
	@(link_name = "nvttGetCompressionOptionsD3D9Format")
	compress_options_get_d3d9_format :: proc(options: Compression_Options) -> u32 ---

	// `nvttCreateOutputOptions`
	@(link_name = "nvttCreateOutputOptions")
	output_options_create :: proc() -> Output_Options ---

	// `nvttDestroyOutputOptions`
	@(link_name = "nvttDestroyOutputOptions")
	output_options_destroy :: proc(o: Output_Options) ---

	// `nvttResetOutputOptions`
	@(link_name = "nvttResetOutputOptions")
	output_options_reset :: proc(o: Output_Options) ---

	// `nvttSetOutputOptionsFileName`
	@(link_name = "nvttSetOutputOptionsFileName")
	output_options_set_filename :: proc(o: Output_Options, filename: cstring) ---

	// `nvttSetOutputOptionsFileHandle`
	@(link_name = "nvttSetOutputOptionsFileHandle")
	output_options_set_file_handle :: proc(o: Output_Options, fp: rawptr) ---

	// `nvttSetOutputOptionsOutputHandler`
	@(link_name = "nvttSetOutputOptionsOutputHandler")
	output_options_set_output_handler :: proc(o: Output_Options, begin_image_handler: Begin_Image_Handler, output_handler: Output_Handler, end_image_handler: End_Image_Handler) ---

	// `nvttSetOutputOptionsErrorHandler`
	@(link_name = "nvttSetOutputOptionsErrorHandler")
	output_options_set_error_handler :: proc(o: Output_Options, error_handler: Error_Handler) ---

	// `nvttSetOutputOptionsOutputHeader`
	@(link_name = "nvttSetOutputOptionsOutputHeader")
	output_options_set_output_header :: proc(o: Output_Options, b: bool) ---

	// `nvttSetOutputOptionsContainer`
	@(link_name = "nvttSetOutputOptionsContainer")
	output_options_set_container :: proc(o: Output_Options, container: Container) ---

	// `nvttSetOutputOptionsUserVersion`
	@(link_name = "nvttSetOutputOptionsUserVersion")
	output_options_set_user_version :: proc(o: Output_Options, version: i32) ---

	// `nvttSetOutputOptionsSrgbFlag`
	@(link_name = "nvttSetOutputOptionsSrgbFlag")
	output_options_set_srgb_flag :: proc(o: Output_Options, b: bool) ---

	// `nvttCreateContext`
	@(link_name = "nvttCreateContext")
	context_create :: proc() -> Context ---

	// `nvttDestroyContext`
	@(link_name = "nvttDestroyContext")
	context_destroy :: proc(c: Context) ---

	// `nvttSetContextCudaAcceleration`
	@(link_name = "nvttSetContextCudaAcceleration")
	context_set_cuda_acceleration :: proc(c: Context, enable: bool) ---

	// `nvttContextIsCudaAccelerationEnabled`
	@(link_name = "nvttContextIsCudaAccelerationEnabled")
	context_is_cuda_acceleration_enabled :: proc(c: Context) -> bool ---

	// `nvttContextOutputHeader`
	@(link_name = "nvttContextOutputHeader")
	context_output_header :: proc(c: Context, img: Surface, mipmap_count: i32, compression_options: Compression_Options, output_options: Output_Options) -> bool ---

	// `nvttContextCompress`
	@(link_name = "nvttContextCompress")
	context_compress :: proc(c: Context, img: Surface, face, mipmap: i32, compression_options: Compression_Options, output_options: Output_Options) -> bool ---

	// `nvttContextEstimateSize`
	@(link_name = "nvttContextEstimateSize")
	context_estimate_size :: proc(c: Context, img: Surface, mipmap_count: i32, compression_options: Compression_Options) -> i32 ---

	// `nvttContextQuantize`
	@(link_name = "nvttContextQuantize")
	context_quantize :: proc(c: Context, tex: Surface, compression_options: Compression_Options) ---

	// `nvttContextOutputHeaderCube`
	@(link_name = "nvttContextOutputHeaderCube")
	context_output_header_cube :: proc(c: Context, img: Surface_Cube, mipmap_count: i32, compression_options: Compression_Options, output_options: Output_Options) -> bool ---

	// `nvttContextCompressCube`
	@(link_name = "nvttContextCompressCube")
	context_compress_cube :: proc(c: Context, img: Surface_Cube, mipmap: i32, compression_options: Compression_Options, output_options: Output_Options) -> bool ---

	// `nvttContextEstimateSizeCube`
	@(link_name = "nvttContextEstimateSizeCube")
	context_estimate_size_cube :: proc(c: Context, img: Surface_Cube, mipmap_count: i32, compression_options: Compression_Options) -> i32 ---

	// `nvttContextOutputHeaderData`
	@(link_name = "nvttContextOutputHeaderData")
	context_output_header_data :: proc(c: Context, type: Texture_Type, w, h, d, mipmap_count: i32, is_normal_map: bool, compression_options: Compression_Options, output_options: Output_Options) -> bool ---

	// `nvttContextCompressData`
	@(link_name = "nvttContextCompressData")
	context_compress_data :: proc(c: Context, w, h, d, face, mipmap: i32, rgba: [^]f32, compression_options: Compression_Options, output_options: Output_Options) -> bool ---

	// `nvttContextEstimateSizeData`
	@(link_name = "nvttContextEstimateSizeData")
	context_estimate_size_data :: proc(c: Context, w, h, d, mipmap_count: i32, compression_options: Compression_Options) -> i32 ---

	// `nvttContextCompressBatch`
	@(link_name = "nvttContextCompressBatch")
	context_compress_batch :: proc(c: Context, lst: Batch_List, compression_options: Compression_Options) -> bool ---

	// `nvttContextEnableTiming`
	@(link_name = "nvttContextEnableTiming")
	context_enable_timing :: proc(c: Context, enable: bool, detail_level: i32) ---

	// `nvttContextGetTimingContext`
	@(link_name = "nvttContextGetTimingContext")
	context_get_timing_context :: proc(c: Context) -> Timing_Context ---

	// `nvttCreateSurface`
	@(link_name = "nvttCreateSurface")
	surface_create :: proc() -> Surface ---

	// `nvttDestroySurface`
	@(link_name = "nvttDestroySurface")
	surface_destroy :: proc(s: Surface) ---

	// `nvttSurfaceClone`
	@(link_name = "nvttSurfaceClone")
	surface_clone :: proc(s: Surface) -> Surface ---

	// `nvttSetSurfaceWrapMode`
	@(link_name = "nvttSetSurfaceWrapMode")
	surface_set_wrap_mode :: proc(s: Surface, mode: Wrap_Mode) ---

	// `nvttSetSurfaceAlphaMode`
	@(link_name = "nvttSetSurfaceAlphaMode")
	surface_set_alpha_mode :: proc(s: Surface, alpha_mode: Alpha_Mode) ---

	// `nvttSetSurfaceNormalMap`
	@(link_name = "nvttSetSurfaceNormalMap")
	surface_set_normal_map :: proc(s: Surface, is_normal_map: bool) ---

	// `nvttSurfaceIsNull`
	@(link_name = "nvttSurfaceIsNull")
	surface_is_null :: proc(s: Surface) -> bool ---

	// `nvttSurfaceWidth`
	@(link_name = "nvttSurfaceWidth")
	surface_width :: proc(s: Surface) -> i32 ---

	// `nvttSurfaceHeight`
	@(link_name = "nvttSurfaceHeight")
	surface_height :: proc(s: Surface) -> i32 ---

	// `nvttSurfaceDepth`
	@(link_name = "nvttSurfaceDepth")
	surface_depth :: proc(s: Surface) -> i32 ---

	// `nvttSurfaceType`
	@(link_name = "nvttSurfaceType")
	surface_type :: proc(s: Surface) -> Texture_Type ---

	// `nvttSurfaceWrapMode`
	@(link_name = "nvttSurfaceWrapMode")
	surface_wrap_mode :: proc(s: Surface) -> Wrap_Mode ---

	// `nvttSurfaceAlphaMode`
	@(link_name = "nvttSurfaceAlphaMode")
	surface_alpha_mode :: proc(s: Surface) -> Alpha_Mode ---

	// `nvttSurfaceIsNormalMap`
	@(link_name = "nvttSurfaceIsNormalMap")
	surface_is_normal_map :: proc(s: Surface) -> bool ---

	// `nvttSurfaceCountMipmaps`
	@(link_name = "nvttSurfaceCountMipmaps")
	surface_count_mipmaps :: proc(s: Surface, min_size: i32) -> i32 ---

	// `nvttSurfaceAlphaTestCoverage`
	@(link_name = "nvttSurfaceAlphaTestCoverage")
	surface_alpha_test_coverage :: proc(s: Surface, alpha_ref: f32, alpha_channel: i32) -> f32 ---

	// `nvttSurfaceAverage`
	@(link_name = "nvttSurfaceAverage")
	surface_average :: proc(s: Surface, channel, alpha_channel: i32, gamma: f32) -> f32 ---

	// `nvttSurfaceData`
	@(link_name = "nvttSurfaceData")
	surface_data :: proc(s: Surface) -> [^]f32 ---

	// `nvttSurfaceChannel`
	@(link_name = "nvttSurfaceChannel")
	surface_channel :: proc(s: Surface, i: i32) -> [^]f32 ---

	// `nvttSurfaceHistogram`
	@(link_name = "nvttSurfaceHistogram")
	surface_histogram :: proc(s: Surface, channel: i32, range_min, range_max: f32, bin_count: i32, bin_ptr: [^]i32, tc: Timing_Context) ---

	// `nvttSurfaceRange`
	@(link_name = "nvttSurfaceRange")
	surface_range :: proc(s: Surface, channel: i32, range_min, range_max: ^f32, alpha_channel: i32, alpha_ref: f32, tc: Timing_Context) ---

	// `nvttSurfaceLoad`
	@(link_name = "nvttSurfaceLoad")
	surface_load :: proc(s: Surface, filename: cstring, has_alpha: ^bool, expect_signed: bool, tc: Timing_Context) -> bool ---

	// `nvttSurfaceLoadFromMemory`
	@(link_name = "nvttSurfaceLoadFromMemory")
	surface_load_from_memory :: proc(s: Surface, data: rawptr, size_in_bytes: u64, has_alpha: ^bool, expect_signed: bool, tc: Timing_Context) -> bool ---

	// `nvttSurfaceSave`
	@(link_name = "nvttSurfaceSave")
	surface_save :: proc(s: Surface, file_name: cstring, has_alpha, hdr: bool, tc: Timing_Context) -> bool ---

	// `nvttSurfaceSetImage`
	@(link_name = "nvttSurfaceSetImage")
	surface_set_image :: proc(s: Surface, w, h, d: i32, tc: Timing_Context) -> bool ---

	// `nvttSurfaceSetImageData`
	@(link_name = "nvttSurfaceSetImageData")
	surface_set_image_data :: proc(s: Surface, format: Input_Format, w, h, d: i32, data: rawptr, unsigned_to_signed: bool, tc: Timing_Context) -> bool ---

	// `nvttSurfaceSetImageRGBA`
	@(link_name = "nvttSurfaceSetImageRGBA")
	surface_set_image_rgba :: proc(s: Surface, format: Input_Format, w, h, d: i32, r, g, b, a: rawptr, tc: Timing_Context) -> bool ---

	// `nvttSurfaceSetImage2D`
	@(link_name = "nvttSurfaceSetImage2D")
	surface_set_image_2d :: proc(s: Surface, format: Format, w, h: i32, data: rawptr, tc: Timing_Context) -> bool ---

	// `nvttSurfaceSetImage3D`
	@(link_name = "nvttSurfaceSetImage3D")
	surface_set_image_3d :: proc(s: Surface, format: Format, w, h, d: i32, data: rawptr, tc: Timing_Context) -> bool ---

	// `nvttSurfaceResize`
	@(link_name = "nvttSurfaceResize")
	surface_resize :: proc(s: Surface, w, h, d: i32, filter: Resize_Filter, filter_width: f32, params: [^]f32, tc: Timing_Context) ---

	// `nvttSurfaceResizeMax`
	@(link_name = "nvttSurfaceResizeMax")
	surface_resize_max :: proc(s: Surface, max_extent: i32, mode: Round_Mode, filter: Resize_Filter, tc: Timing_Context) ---

	// `nvttSurfaceResizeMaxParams`
	@(link_name = "nvttSurfaceResizeMaxParams")
	surface_resize_max_params :: proc(s: Surface, max_extent: i32, mode: Round_Mode, filter: Resize_Filter, filter_width: f32, params: [^]f32, tc: Timing_Context) ---

	// `nvttSurfaceResizeMakeSquare`
	@(link_name = "nvttSurfaceResizeMakeSquare")
	surface_resize_make_square :: proc(s: Surface, max_extent: i32, mode: Round_Mode, filter: Resize_Filter, tc: Timing_Context) ---

	// `nvttSurfaceBuildNextMipmap`
	@(link_name = "nvttSurfaceBuildNextMipmap")
	surface_build_next_mipmap :: proc(s: Surface, filter: Mipmap_Filter, filter_width: f32, params: [^]f32, min_size: i32, tc: Timing_Context) -> bool ---

	// `nvttSurfaceBuildNextMipmapDefaults`
	@(link_name = "nvttSurfaceBuildNextMipmapDefaults")
	surface_build_next_mipmap_defaults :: proc(s: Surface, filter: Mipmap_Filter, min_size: i32, tc: Timing_Context) -> bool ---

	// `nvttSurfaceBuildNextMipmapSolidColor`
	@(link_name = "nvttSurfaceBuildNextMipmapSolidColor")
	surface_build_next_mipmap_solid_color :: proc(s: Surface, color_components: [^]f32, tc: Timing_Context) -> bool ---

	// `nvttSurfaceCanvasSize`
	@(link_name = "nvttSurfaceCanvasSize")
	surface_canvas_size :: proc(s: Surface, w, h, d: i32, tc: Timing_Context) ---

	// `nvttSurfaceCanMakeNextMipmap`
	@(link_name = "nvttSurfaceCanMakeNextMipmap")
	surface_can_make_next_mipmap :: proc(s: Surface, min_size: i32) -> bool ---

	// `nvttSurfaceToLinear`
	@(link_name = "nvttSurfaceToLinear")
	surface_to_linear :: proc(s: Surface, gamma: f32, tc: Timing_Context) ---

	// `nvttSurfaceToGamma`
	@(link_name = "nvttSurfaceToGamma")
	surface_to_gamma :: proc(s: Surface, gamma: f32, tc: Timing_Context) ---

	// `nvttSurfaceToLinearChannel`
	@(link_name = "nvttSurfaceToLinearChannel")
	surface_to_linear_channel :: proc(s: Surface, channel: i32, gamma: f32, tc: Timing_Context) ---

	// `nvttSurfaceToGammaChannel`
	@(link_name = "nvttSurfaceToGammaChannel")
	surface_to_gamma_channel :: proc(s: Surface, channel: i32, gamma: f32, tc: Timing_Context) ---

	// `nvttSurfaceToSrgb`
	@(link_name = "nvttSurfaceToSrgb")
	surface_to_srgb :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceToSrgbUnclamped`
	@(link_name = "nvttSurfaceToSrgbUnclamped")
	surface_to_srgb_unclamped :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceToLinearFromSrgb`
	@(link_name = "nvttSurfaceToLinearFromSrgb")
	surface_to_linear_from_srgb :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceToLinearFromSrgbUnclamped`
	@(link_name = "nvttSurfaceToLinearFromSrgbUnclamped")
	surface_to_linear_from_srgb_unclamped :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceToXenonSrgb`
	@(link_name = "nvttSurfaceToXenonSrgb")
	surface_to_xenon_srgb :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceToLinearFromXenonSrgb`
	@(link_name = "nvttSurfaceToLinearFromXenonSrgb")
	surface_to_linear_from_xenon_srgb :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceTransform`
	@(link_name = "nvttSurfaceTransform")
	surface_transform :: proc(s: Surface, w0, w1, w2, w3, offset: [4]f32, tc: Timing_Context) ---

	// `nvttSurfaceSwizzle`
	@(link_name = "nvttSurfaceSwizzle")
	surface_swizzle :: proc(s: Surface, r, g, b, a: i32, tc: Timing_Context) ---

	// `nvttSurfaceScaleBias`
	@(link_name = "nvttSurfaceScaleBias")
	surface_scale_bias :: proc(s: Surface, channel: i32, scale, bias: f32, tc: Timing_Context) ---

	// `nvttSurfaceClamp`
	@(link_name = "nvttSurfaceClamp")
	surface_clamp :: proc(s: Surface, channel: i32, low, high: f32, tc: Timing_Context) ---

	// `nvttSurfaceBlend`
	@(link_name = "nvttSurfaceBlend")
	surface_blend :: proc(s: Surface, r, g, b, a, t: f32, tc: Timing_Context) ---

	// `nvttSurfacePremultiplyAlpha`
	@(link_name = "nvttSurfacePremultiplyAlpha")
	surface_premultiply_alpha :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceDemultiplyAlpha`
	@(link_name = "nvttSurfaceDemultiplyAlpha")
	surface_demultiply_alpha :: proc(s: Surface, epsilon: f32, tc: Timing_Context) ---

	// `nvttSurfaceToGreyScale`
	@(link_name = "nvttSurfaceToGreyScale")
	surface_to_grey_scale :: proc(s: Surface, red_scale, green_scale, blue_scale, alpha_scale: f32, tc: Timing_Context) ---

	// `nvttSurfaceSetBorder`
	@(link_name = "nvttSurfaceSetBorder")
	surface_set_border :: proc(s: Surface, r, g, b, a: f32, tc: Timing_Context) ---

	// `nvttSurfaceFill`
	@(link_name = "nvttSurfaceFill")
	surface_fill :: proc(s: Surface, r, g, b, a: f32, tc: Timing_Context) ---

	// `nvttSurfaceScaleAlphaToCoverage`
	@(link_name = "nvttSurfaceScaleAlphaToCoverage")
	surface_scale_alpha_to_coverage :: proc(s: Surface, coverage, alpha_ref: f32, alpha_channel: i32, tc: Timing_Context) ---

	// `nvttSurfaceToRGBM`
	@(link_name = "nvttSurfaceToRGBM")
	surface_to_rgbm :: proc(s: Surface, range, threshold: f32, tc: Timing_Context) ---

	// `nvttSurfaceFromRGBM`
	@(link_name = "nvttSurfaceFromRGBM")
	surface_from_rgbm :: proc(s: Surface, range, threshold: f32, tc: Timing_Context) ---

	// `nvttSurfaceToLM`
	@(link_name = "nvttSurfaceToLM")
	surface_to_lm :: proc(s: Surface, range, threshold: f32, tc: Timing_Context) ---

	// `nvttSurfaceToRGBE`
	@(link_name = "nvttSurfaceToRGBE")
	surface_to_rgbe :: proc(s: Surface, mantissa_bits, exponent_bits: i32, tc: Timing_Context) ---

	// `nvttSurfaceFromRGBE`
	@(link_name = "nvttSurfaceFromRGBE")
	surface_from_rgbe :: proc(s: Surface, mantissa_bits, exponent_bits: i32, tc: Timing_Context) ---

	// `nvttSurfaceToYCoCg`
	@(link_name = "nvttSurfaceToYCoCg")
	surface_to_ycocg :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceBlockScaleCoCg`
	@(link_name = "nvttSurfaceBlockScaleCoCg")
	surface_block_scale_cocg :: proc(s: Surface, bits: i32, threshold: f32, tc: Timing_Context) ---

	// `nvttSurfaceFromYCoCg`
	@(link_name = "nvttSurfaceFromYCoCg")
	surface_from_ycocg :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceToLUVW`
	@(link_name = "nvttSurfaceToLUVW")
	surface_to_luvw :: proc(s: Surface, range: f32, tc: Timing_Context) ---

	// `nvttSurfaceFromLUVW`
	@(link_name = "nvttSurfaceFromLUVW")
	surface_from_luvw :: proc(s: Surface, range: f32, tc: Timing_Context) ---

	// `nvttSurfaceAbs`
	@(link_name = "nvttSurfaceAbs")
	surface_abs :: proc(s: Surface, channel: i32, tc: Timing_Context) ---

	// `nvttSurfaceConvolve`
	@(link_name = "nvttSurfaceConvolve")
	surface_convolve :: proc(s: Surface, channel, kernel_size: i32, kernel_data: [^]f32, tc: Timing_Context) ---

	// `nvttSurfaceToLogScale`
	@(link_name = "nvttSurfaceToLogScale")
	surface_to_log_scale :: proc(s: Surface, channel: i32, base: f32, tc: Timing_Context) ---

	// `nvttSurfaceFromLogScale`
	@(link_name = "nvttSurfaceFromLogScale")
	surface_from_log_scale :: proc(s: Surface, channel: i32, base: f32, tc: Timing_Context) ---

	// `nvttSurfaceSetAtlasBorder`
	@(link_name = "nvttSurfaceSetAtlasBorder")
	surface_set_atlas_border :: proc(s: Surface, w, h: i32, r, g, b, a: f32, tc: Timing_Context) ---

	// `nvttSurfaceToneMap`
	@(link_name = "nvttSurfaceToneMap")
	surface_tone_map :: proc(s: Surface, tm: Tone_Mapper, parameters: [^]f32, tc: Timing_Context) ---

	// `nvttSurfaceBinarize`
	@(link_name = "nvttSurfaceBinarize")
	surface_binarize :: proc(s: Surface, channel: i32, threshold: f32, dither: bool, tc: Timing_Context) ---

	// `nvttSurfaceQuantize`
	@(link_name = "nvttSurfaceQuantize")
	surface_quantize :: proc(s: Surface, channel, bits: i32, exact_end_points, dither: bool, tc: Timing_Context) ---

	// `nvttSurfaceToNormalMap`
	@(link_name = "nvttSurfaceToNormalMap")
	surface_to_normal_map :: proc(s: Surface, sm, medium, big, large: f32, tc: Timing_Context) ---

	// `nvttSurfaceNormalizeNormalMap`
	@(link_name = "nvttSurfaceNormalizeNormalMap")
	surface_normalize_normal_map :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceTransformNormals`
	@(link_name = "nvttSurfaceTransformNormals")
	surface_transform_normals :: proc(s: Surface, xform: Normal_Transform, tc: Timing_Context) ---

	// `nvttSurfaceReconstructNormals`
	@(link_name = "nvttSurfaceReconstructNormals")
	surface_reconstruct_normals :: proc(s: Surface, xform: Normal_Transform, tc: Timing_Context) ---

	// `nvttSurfaceToCleanNormalMap`
	@(link_name = "nvttSurfaceToCleanNormalMap")
	surface_to_clean_normal_map :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfacePackNormals`
	@(link_name = "nvttSurfacePackNormals")
	surface_pack_normals :: proc(s: Surface, scale, bias: f32, tc: Timing_Context) ---

	// `nvttSurfaceExpandNormals`
	@(link_name = "nvttSurfaceExpandNormals")
	surface_expand_normals :: proc(s: Surface, scale, bias: f32, tc: Timing_Context) ---

	// `nvttSurfaceCreateToksvigMap`
	@(link_name = "nvttSurfaceCreateToksvigMap")
	surface_create_toksvig_map :: proc(s: Surface, power: f32, tc: Timing_Context) -> Surface ---

	// `nvttSurfaceCreateCleanMap`
	@(link_name = "nvttSurfaceCreateCleanMap")
	surface_create_clean_map :: proc(s: Surface, tc: Timing_Context) -> Surface ---

	// `nvttSurfaceFlipX`
	@(link_name = "nvttSurfaceFlipX")
	surface_flip_x :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceFlipY`
	@(link_name = "nvttSurfaceFlipY")
	surface_flip_y :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceFlipZ`
	@(link_name = "nvttSurfaceFlipZ")
	surface_flip_z :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceCreateSubImage`
	@(link_name = "nvttSurfaceCreateSubImage")
	surface_create_sub_image :: proc(s: Surface, x0, x1, y0, y1, z0, z1: i32, tc: Timing_Context) -> Surface ---

	// `nvttSurfaceCopyChannel`
	@(link_name = "nvttSurfaceCopyChannel")
	surface_copy_channel :: proc(s: Surface, src_image: Surface, src_channel, dst_channel: i32, tc: Timing_Context) -> bool ---

	// `nvttSurfaceAddChannel`
	@(link_name = "nvttSurfaceAddChannel")
	surface_add_channel :: proc(s: Surface, src_image: Surface, src_channel, dst_channel: i32, scale: f32, tc: Timing_Context) -> bool ---

	// `nvttSurfaceCopy`
	@(link_name = "nvttSurfaceCopy")
	surface_copy :: proc(s: Surface, src_image: Surface, xsrc, ysrc, zsrc, xsize, ysize, zsize, xdst, ydst, zdst: i32, tc: Timing_Context) -> bool ---

	// `nvttSurfaceToGPU`
	@(link_name = "nvttSurfaceToGPU")
	surface_to_gpu :: proc(s: Surface, perform_copy: bool, tc: Timing_Context) ---

	// `nvttSurfaceToCPU`
	@(link_name = "nvttSurfaceToCPU")
	surface_to_cpu :: proc(s: Surface, tc: Timing_Context) ---

	// `nvttSurfaceGPUData`
	@(link_name = "nvttSurfaceGPUData")
	surface_gpu_data :: proc(s: Surface) -> [^]f32 ---

	// `nvttSurfaceGPUDataMutable`
	@(link_name = "nvttSurfaceGPUDataMutable")
	surface_gpu_data_mutable :: proc(s: Surface) -> [^]f32 ---

	// `nvttCreateSurfaceSet`
	@(link_name = "nvttCreateSurfaceSet")
	surface_set_create :: proc() -> Surface_Set ---

	// `nvttDestroySurfaceSet`
	@(link_name = "nvttDestroySurfaceSet")
	surface_set_destroy :: proc(surface_set: Surface_Set) ---

	// `nvttResetSurfaceSet`
	@(link_name = "nvttResetSurfaceSet")
	surface_set_reset :: proc(surface_set: Surface_Set) ---

	// `nvttSurfaceSetGetTextureType`
	@(link_name = "nvttSurfaceSetGetTextureType")
	surface_set_get_texture_type :: proc(surface_set: Surface_Set) -> Texture_Type ---

	// `nvttSurfaceSetGetFaceCount`
	@(link_name = "nvttSurfaceSetGetFaceCount")
	surface_set_get_face_count :: proc(surface_set: Surface_Set) -> i32 ---

	// `nvttSurfaceSetGetMipmapCount`
	@(link_name = "nvttSurfaceSetGetMipmapCount")
	surface_set_get_mipmap_count :: proc(surface_set: Surface_Set) -> i32 ---

	// `nvttSurfaceSetGetWidth`
	@(link_name = "nvttSurfaceSetGetWidth")
	surface_set_get_width :: proc(surface_set: Surface_Set) -> i32 ---

	// `nvttSurfaceSetGetHeight`
	@(link_name = "nvttSurfaceSetGetHeight")
	surface_set_get_height :: proc(surface_set: Surface_Set) -> i32 ---

	// `nvttSurfaceSetGetDepth`
	@(link_name = "nvttSurfaceSetGetDepth")
	surface_set_get_depth :: proc(surface_set: Surface_Set) -> i32 ---

	// `nvttSurfaceSetGetSurface`
	@(link_name = "nvttSurfaceSetGetSurface")
	surface_set_get_surface :: proc(surface_set: Surface_Set, face_id, mip_id: i32, expect_signed: bool) -> Surface ---

	// `nvttSurfaceSetLoadDDS`
	@(link_name = "nvttSurfaceSetLoadDDS")
	surface_set_load_dds :: proc(surface_set: Surface_Set, file_name: cstring, force_normal: bool) -> bool ---

	// `nvttSurfaceSetLoadDDSFromMemory`
	@(link_name = "nvttSurfaceSetLoadDDSFromMemory")
	surface_set_load_dds_from_memory :: proc(surface_set: Surface_Set, data: rawptr, size_in_bytes: u64, force_normal: bool) -> bool ---

	// `nvttSurfaceSetSaveImage`
	@(link_name = "nvttSurfaceSetSaveImage")
	surface_set_save_image :: proc(surface_set: Surface_Set, file_name: cstring, face_id, mip_id: i32) -> bool ---

	// `nvttCreateCubeSurface`
	@(link_name = "nvttCreateCubeSurface")
	surface_cube_create :: proc() -> Surface_Cube ---

	// `nvttDestroyCubeSurface`
	@(link_name = "nvttDestroyCubeSurface")
	surface_cube_destroy :: proc(s: Surface_Cube) -> bool ---

	// `nvttCubeSurfaceIsNull`
	@(link_name = "nvttCubeSurfaceIsNull")
	surface_cube_is_null :: proc(s: Surface_Cube) -> bool ---

	// `nvttCubeSurfaceEdgeLength`
	@(link_name = "nvttCubeSurfaceEdgeLength")
	surface_cube_edge_length :: proc(s: Surface_Cube) -> i32 ---

	// `nvttCubeSurfaceCountMipmaps`
	@(link_name = "nvttCubeSurfaceCountMipmaps")
	surface_cube_count_mipmaps :: proc(s: Surface_Cube) -> i32 ---

	// `nvttCubeSurfaceLoad`
	@(link_name = "nvttCubeSurfaceLoad")
	surface_cube_load :: proc(s: Surface_Cube, file_name: cstring, mipmap: i32) -> bool ---

	// `nvttCubeSurfaceLoadFromMemory`
	@(link_name = "nvttCubeSurfaceLoadFromMemory")
	surface_cube_load_from_memory :: proc(s: Surface_Cube, data: rawptr, size_in_bytes: u64, mipmap: i32) -> bool ---

	// `nvttCubeSurfaceSave`
	@(link_name = "nvttCubeSurfaceSave")
	surface_cube_save :: proc(s: Surface_Cube, file_name: cstring) -> bool ---

	// `nvttCubeSurfaceFace`
	@(link_name = "nvttCubeSurfaceFace")
	surface_cube_face :: proc(s: Surface_Cube, face: i32) -> Surface ---

	// `nvttCubeSurfaceFold`
	@(link_name = "nvttCubeSurfaceFold")
	surface_cube_fold :: proc(s: Surface_Cube, img: Surface, layout: Cube_Layout) ---

	// `nvttCubeSurfaceUnfold`
	@(link_name = "nvttCubeSurfaceUnfold")
	surface_cube_unfold :: proc(s: Surface_Cube, layout: Cube_Layout) -> Surface ---

	// `nvttCubeSurfaceAverage`
	@(link_name = "nvttCubeSurfaceAverage")
	surface_cube_average :: proc(s: Surface_Cube, channel: i32) -> f32 ---

	// `nvttCubeSurfaceRange`
	@(link_name = "nvttCubeSurfaceRange")
	surface_cube_range :: proc(s: Surface_Cube, channel: i32, minimum_ptr, maximum_ptr: ^f32) ---

	// `nvttCubeSurfaceClamp`
	@(link_name = "nvttCubeSurfaceClamp")
	surface_cube_clamp :: proc(s: Surface_Cube, channel: i32, low, high: f32) ---

	// `nvttCubeSurfaceIrradianceFilter`
	@(link_name = "nvttCubeSurfaceIrradianceFilter")
	surface_cube_irradiance_filter :: proc(s: Surface_Cube, size: i32, fixup_method: Edge_Fixup) -> Surface_Cube ---

	// `nvttCubeSurfaceCosinePowerFilter`
	@(link_name = "nvttCubeSurfaceCosinePowerFilter")
	surface_cube_cosine_power_filter :: proc(s: Surface_Cube, size: i32, cosine_power: f32, fixup_method: Edge_Fixup) -> Surface_Cube ---

	// `nvttCubeSurfaceFastResample`
	@(link_name = "nvttCubeSurfaceFastResample")
	surface_cube_fast_resample :: proc(s: Surface_Cube, size: i32, fixup_method: Edge_Fixup) -> Surface_Cube ---

	// `nvttCubeSurfaceToLinear`
	@(link_name = "nvttCubeSurfaceToLinear")
	surface_cube_to_linear :: proc(s: Surface_Cube, gamma: f32) ---

	// `nvttCubeSurfaceToGamma`
	@(link_name = "nvttCubeSurfaceToGamma")
	surface_cube_to_gamma :: proc(s: Surface_Cube, gamma: f32) ---

	// `nvttCreateBatchList`
	@(link_name = "nvttCreateBatchList")
	batch_list_create :: proc() -> Batch_List ---

	// `nvttDestroyBatchList`
	@(link_name = "nvttDestroyBatchList")
	batch_list_destroy :: proc(bl: Batch_List) ---

	// `nvttBatchListClear`
	@(link_name = "nvttBatchListClear")
	batch_list_clear :: proc(bl: Batch_List) ---

	// `nvttBatchListAppend`
	@(link_name = "nvttBatchListAppend")
	batch_list_append :: proc(bl: Batch_List, img: Surface, face, mipmap: i32, output_options: Output_Options) ---

	// `nvttBatchListGetSize`
	@(link_name = "nvttBatchListGetSize")
	batch_list_get_size :: proc(bl: Batch_List) -> u32 ---

	// `nvttBatchListGetItem`
	@(link_name = "nvttBatchListGetItem")
	batch_list_get_item :: proc(bl: Batch_List, i: u32, img: ^Surface, face, mipmap: ^i32, output_options: ^Output_Options) ---

	// `nvttErrorString`
	@(link_name = "nvttErrorString")
	error_string :: proc(e: Error) -> cstring ---

	// `nvttVersion`
	@(link_name = "nvttVersion")
	version :: proc() -> u32 ---

	// `nvttSetMessageCallback`
	@(link_name = "nvttSetMessageCallback")
	set_message_callback :: proc(callback: Message_Callback, user_data: rawptr) -> bool ---

	// `nvttRmsError`
	@(link_name = "nvttRmsError")
	rms_error :: proc(reference: Surface, img: Surface, tc: Timing_Context) -> f32 ---

	// `nvttRmsAlphaError`
	@(link_name = "nvttRmsAlphaError")
	rms_alpha_error :: proc(reference: Surface, img: Surface, tc: Timing_Context) -> f32 ---

	// `nvttRmsCIELabError`
	@(link_name = "nvttRmsCIELabError")
	rms_cie_lab_error :: proc(reference: Surface, img: Surface, tc: Timing_Context) -> f32 ---

	// `nvttAngularError`
	@(link_name = "nvttAngularError")
	angular_error :: proc(reference: Surface, img: Surface, tc: Timing_Context) -> f32 ---

	// `nvttDiff`
	@(link_name = "nvttDiff")
	diff :: proc(reference: Surface, img: Surface, scale: f32, tc: Timing_Context) -> Surface ---

	// `nvttRmsToneMappedError`
	@(link_name = "nvttRmsToneMappedError")
	rms_tone_mapped_error :: proc(reference: Surface, img: Surface, exposure: f32, tc: Timing_Context) -> f32 ---

	// `nvttHistogram`
	@(link_name = "nvttHistogram")
	histogram :: proc(img: Surface, width, height: i32, tc: Timing_Context) -> Surface ---

	// `nvttHistogramRange`
	@(link_name = "nvttHistogramRange")
	histogram_range :: proc(img: Surface, min_range, max_range: f32, width: i32, height: i32, tc: Timing_Context) -> Surface ---

	// `nvttGetTargetExtent`
	@(link_name = "nvttGetTargetExtent")
	get_target_extent :: proc(width, height, depth: ^i32, max_extent: i32, round_mode: Round_Mode, texture_type: Texture_Type, tc: Timing_Context) ---

	// `nvttCountMipmaps`
	@(link_name = "nvttCountMipmaps")
	count_mipmaps :: proc(w, h, d: i32, tc: Timing_Context) -> i32 ---

	// `nvttCreateTimingContext`
	@(link_name = "nvttCreateTimingContext")
	timing_context_create :: proc(detail_level: i32) -> Timing_Context ---

	// `nvttDestroyTimingContext`
	@(link_name = "nvttDestroyTimingContext")
	timing_context_destroy :: proc(timing_context: Timing_Context) ---

	// `nvttTimingContextSetDetailLevel`
	@(link_name = "nvttTimingContextSetDetailLevel")
	timing_context_set_detail_level :: proc(timing_context: Timing_Context, detail_level: i32) ---

	// `nvttTimingContextGetRecordCount`
	@(link_name = "nvttTimingContextGetRecordCount")
	timing_context_get_record_count :: proc(timing_context: Timing_Context) -> i32 ---

	// `nvttTimingContextGetRecord`
	@(link_name = "nvttTimingContextGetRecord")
	timing_context_get_record :: proc(timing_context: Timing_Context, i: i32, description: [^]u8, seconds: ^f64) ---

	// `nvttTimingContextGetRecordSafe`
	@(link_name = "nvttTimingContextGetRecordSafe")
	timing_context_get_record_safe :: proc(timing_context: Timing_Context, i: i32, out_description: [^]u8, out_description_size: int, seconds: ^f64) -> int ---

	// `nvttTimingContextPrintRecords`
	@(link_name = "nvttTimingContextPrintRecords")
	timing_context_print_records :: proc(timing_context: Timing_Context) ---
}

Message_Callback :: #type proc "c" (message: cstring, user_data: rawptr)
Begin_Image_Handler :: #type proc "c" (
	size: i32,
	width: i32,
	height: i32,
	depth: i32,
	face: i32,
	miplevel: i32,
) -> bool
End_Image_Handler :: #type proc "c" () -> bool
Error_Handler :: #type proc "c" (error: Error) -> rawptr
Output_Handler :: #type proc "c" (data: rawptr, size: i32) -> bool

// `NvttAlphaMode`
Alpha_Mode :: enum (i32) {
	None,
	Transparency,
	Premultiplied,
}

// `NvttBatchList`
Batch_List :: distinct rawptr

// `NvttCompressionOptions`
Compression_Options :: distinct rawptr

// `NvttContainer`
Container :: enum (i32) {
	DDS,
	DDS10,
}

// `NvttContext`
Context :: distinct rawptr

// `NvttCubeLayout`
Cube_Layout :: enum (i32) {
	Vertical_Cross,
	Horizontal_Cross,
	Column,
	Row,
	Latitude_Longitude,
}

// `NvttEdgeFixup`
Edge_Fixup :: enum (i32) {
	None,
	Stretch,
	Warp,
	Average,
}

// `NvttError`
Error :: enum (i32) {
	None,
	Unknown = None,
	Invalid_Input,
	Unsupported_Feature,
	CUDA_Error,
	File_Open,
	File_Write,
	Unsupported_Output_Format,
	Messaging,
	Out_Of_Host_Memory,
	Out_Of_Device_Memory,
	Output_Write,
}

// `NvttFormat`
Format :: enum (i32) {
	// No compression.
	RGB,
	RGBA = RGB,

	// DX9 formats.
	DXT1,
	DXT1a,
	DXT3,
	DXT5,
	DXT5n,

	// DX10 formats.
	BC1 = DXT1,
	BC1a = DXT1a,
	BC2 = DXT3,
	BC3 = DXT5,
	BC3n = DXT5n,
	BC4,
	BC4S,
	ATI2,
	BC5,
	BC5S,
	DXT1n,
	CTX1,
	BC6U,
	BC6S,
	BC7,
	BC3_RGBM,
	ASTC_LDR_4x4,
	ASTC_LDR_5x4,
	ASTC_LDR_5x5,
	ASTC_LDR_6x5,
	ASTC_LDR_6x6,
	ASTC_LDR_8x5,
	ASTC_LDR_8x6,
	ASTC_LDR_8x8,
	ASTC_LDR_10x5,
	ASTC_LDR_10x6,
	ASTC_LDR_10x8,
	ASTC_LDR_10x10,
	ASTC_LDR_12x10,
	ASTC_LDR_12x12,
}

// `NvttCPUInputBuffer`
Input_Buffer_CPU :: distinct rawptr

// `NvttGPUInputBuffer`
Input_Buffer_GPU :: distinct rawptr

// `NvttInputFormat`
Input_Format :: enum (i32) {
	BGRA_8UB,
	BGRA_8SB,
	RGBA_16F,
	RGBA_32F,
	R_32F,
}

// `NvttMipmapFilter`
Mipmap_Filter :: enum (i32) {
	Box,
	Triangle,
	Kaiser,
	Mitchell,
	Min,
	Max,
}

// `NvttNormalTransform`
Normal_Transform :: enum (i32) {
	Orthographic,
	Stereographic,
	Paraboloid,
	Quartic,
}

// `NvttOutputOptions`
Output_Options :: distinct rawptr

// `NvttPixelType`
Pixel_Type :: enum (i32) {
	Unsigned_Norm,
	Signed_Norm,
	Unsigned_Int,
	Signed_Int,
	Float,
	Unsigned_Float,
	Shared_Exp,
}

// `NvttQuality`
Quality :: enum (i32) {
	Fastest,
	Normal,
	Production,
	Highest,
}

// `NvttSurface`
Surface :: distinct rawptr

// `NvttCubeSurface`
Surface_Cube :: distinct rawptr

// `NvttSurfaceSet`
Surface_Set :: distinct rawptr

// `NvttTextureType`
Texture_Type :: enum (i32) {
	D2,
	Cube,
	D3,
}

// `NvttResizeFilter`
Resize_Filter :: enum (i32) {
	Box,
	Triangle,
	Kaiser,
	Mitchell,
	Min,
	Max,
}

// `NvttRoundMode`
Round_Mode :: enum (i32) {
	None,
	To_Next_Power_Of_Two,
	To_Nearest_Power_Of_Two,
	To_Previous_Power_Of_Two,
}

// `NvttTimingContext`
Timing_Context :: distinct rawptr

// `NvttToneMapper`
Tone_Mapper :: enum (i32) {
	Linear,
	Reinhard,
	Halo,
	Lightmap,
}

// `ValueType`
Value_Type :: enum (i32) {
	UINT8,
	SINT8,
	F32,
}

// `NvttWrapMode`
Wrap_Mode :: enum (i32) {
	Clamp,
	Repeat,
	Mirror,
}

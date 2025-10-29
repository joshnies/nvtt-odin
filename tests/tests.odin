package tests

import "base:runtime"
import "core:log"
import "core:testing"

import nvtt "../"

@(test)
compress_options_create :: proc(t: ^testing.T) {
	o := nvtt.compress_options_create()
	if o == nil {
		testing.fail_now(t, "failed to create compression options")
	}
	nvtt.compress_options_destroy(o)
}

@(test)
output_options_create :: proc(t: ^testing.T) {
	o := nvtt.output_options_create()
	if o == nil {
		testing.fail_now(t, "failed to create output options")
	}
	nvtt.output_options_destroy(o)
}

@(test)
context_create :: proc(t: ^testing.T) {
	c := nvtt.context_create()
	if c == nil {
		testing.fail_now(t, "failed to create context")
	}
	nvtt.context_destroy(c)
}

@(test)
context_cuda :: proc(t: ^testing.T) {
	c := nvtt.context_create()
	defer nvtt.context_destroy(c)

	nvtt.context_set_cuda_acceleration(c, true)
	testing.expect(
		t,
		nvtt.context_is_cuda_acceleration_enabled(c),
		"failed to enable CUDA acceleration",
	)
}

@(test)
surface_create :: proc(t: ^testing.T) {
	s := nvtt.surface_create()
	defer if s != nil {
		nvtt.surface_destroy(s)
	}

	testing.expect(t, s != nil, "failed to create surface")
	testing.expect(t, nvtt.surface_is_null(s), "surface should be null until a property is set")

	ok := nvtt.surface_set_image(s, 1024, 1024, 1, nil)
	testing.expect(t, ok, "failed to set image")
	testing.expect(
		t,
		nvtt.surface_is_null(s) == false,
		"surface is still null after setting image",
	)
}

@(test)
surface_clone :: proc(t: ^testing.T) {
	s := nvtt.surface_create()
	if s == nil {
		testing.fail_now(t, "failed to create original surface")
	}
	defer nvtt.surface_destroy(s)

	nvtt.surface_set_image(s, 1024, 1024, 1, nil) // make surface non-null
	if nvtt.surface_is_null(s) {
		testing.fail_now(t, "surface is null after setting image")
	}

	scloned := nvtt.surface_clone(s)
	testing.expect(t, scloned != nil, "failed to clone surface")
	testing.expect(t, s != scloned, "surface ptrs are equal")
	nvtt.surface_destroy(scloned)
}

@(test)
surface_cube_create :: proc(t: ^testing.T) {
	s := nvtt.surface_cube_create()
	defer if s != nil {
		nvtt.surface_cube_destroy(s)
	}

	testing.expect(t, s != nil, "failed to create surface")
	testing.expect(
		t,
		nvtt.surface_cube_is_null(s),
		"surface should be null until a property is set",
	)
}

@(test)
batch_list :: proc(t: ^testing.T) {
	list := nvtt.batch_list_create()
	if list == nil {
		testing.fail_now(t, "failed to create batch list")
	}
	defer nvtt.batch_list_destroy(list)

	output_options := nvtt.output_options_create()
	defer nvtt.output_options_destroy(output_options)

	surface := nvtt.surface_create()
	defer nvtt.surface_destroy(surface)
	nvtt.surface_set_image(surface, 1024, 1024, 1, nil)

	nvtt.batch_list_append(list, surface, 0, 0, output_options)
	if nvtt.batch_list_get_size(list) != 1 {
		testing.fail_now(t, "batch list was not appended to")
	}

	{ 	// nvtt.batch_list_get_item
		face, mipmap: i32
		item_surface: nvtt.Surface
		item_output_options: nvtt.Output_Options

		nvtt.batch_list_get_item(list, 0, &item_surface, &face, &mipmap, &item_output_options)

		testing.expect(t, item_surface == surface, "surface ptrs are not equal")
		testing.expect(
			t,
			item_output_options == output_options,
			"output options ptrs are not equal",
		)
		testing.expect(t, face == 0, "face index is not 0")
		testing.expect(t, mipmap == 0, "mipmap index is not 0")
	}

	nvtt.batch_list_clear(list)
	if nvtt.batch_list_get_size(list) != 0 {
		testing.fail_now(t, "batch list was not cleared")
	}
}

@(test)
error_string :: proc(t: ^testing.T) {
	all_errors := []nvtt.Error{.Invalid_Input, .CUDA_Error, .Output_Write}
	for error in all_errors {
		s := nvtt.error_string(error)
		testing.expect(t, s != nil, "error string is nil")
		testing.expect(t, len(s) != 0, "error string is empty")
	}
}

@(test)
version :: proc(t: ^testing.T) {
	testing.expect(t, nvtt.version() == 30205)
}

@(test)
set_message_callback :: proc(t: ^testing.T) {
	ok := nvtt.set_message_callback(example_message_callback, nil)
	testing.expect(t, ok, "failed to set message callback")
}

example_message_callback :: proc "c" (message: cstring, user_data: rawptr) {
	context = runtime.default_context()
	log.infof("[nvtt] %s", message)
}

@(test)
timing_context_create :: proc(t: ^testing.T) {
	c := nvtt.timing_context_create(detail_level = 1)
	if c == nil {
		testing.fail_now(t, "failed to create timing context")
	}
	nvtt.timing_context_destroy(c)
}

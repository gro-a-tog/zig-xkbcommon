const xkb = @import("xkbcommon.zig");

pub const Format = enum(c_int) {
    text_v1 = 1,
};

pub const Table = opaque {
    pub const CompileFlags = enum(c_int) {
        no_flags = 0,
    };

    extern fn xkb_compose_table_new_from_locale(context: *xkb.Context, locale: [*:0]const u8, flags: CompileFlags) ?*Table;
    pub const newFromLocale = xkb_compose_table_new_from_locale;

    // TODO
    //extern fn xkb_compose_table_new_from_file(context: *xkb.Context, file: *FILE, locale: [*:0]const u8, format: Format, flags: CompileFlags) ?*Table;
    //pub const newFromFile = xkb_compose_table_new_from_file;

    extern fn xkb_compose_table_new_from_buffer(context: *xkb.Context, buffer: [*]const u8, length: usize, locale: [*:0]const u8, format: Format, flags: CompileFlags) ?*Table;
    pub const newFromBuffer = xkb_compose_table_new_from_buffer;

    extern fn xkb_compose_table_ref(table: *Table) *Table;
    pub const ref = xkb_compose_table_ref;

    extern fn xkb_compose_table_unref(table: *Table) void;
    pub const unref = xkb_compose_table_unref;
};

pub const State = opaque {
    pub const Flags = enum(c_int) {
        no_flags = 0,
    };

    pub const Status = enum(c_int) {
        nothing,
        composing,
        composed,
        cancelled,
    };

    pub const FeedResult = enum(c_int) {
        ignored,
        accepted,
    };

    extern fn xkb_compose_state_new(table: *Table, flags: Flags) ?*State;
    pub const new = xkb_compose_state_new;

    extern fn xkb_compose_state_ref(state: *State) *State;
    pub const ref = xkb_compose_state_ref;

    extern fn xkb_compose_state_unref(state: *State) void;
    pub const unref = xkb_compose_state_unref;

    extern fn xkb_compose_state_get_compose_table(state: *State) *Table;
    pub const getComposeTable = xkb_compose_state_get_compose_table;

    extern fn xkb_compose_state_feed(state: *State, keysym: xkb.Keysym) FeedResult;
    pub const feed = xkb_compose_state_feed;

    extern fn xkb_compose_state_reset(state: *State) void;
    pub const reset = xkb_compose_state_reset;

    extern fn xkb_compose_state_get_status(state: *State) Status;
    pub const getStatus = xkb_compose_state_get_status;

    extern fn xkb_compose_state_get_utf8(state: *State, buffer: [*]u8, size: usize) c_int;
    pub fn getUtf8(state: *State, buffer: []u8) usize {
        return @intCast(@max(0, xkb_compose_state_get_utf8(state, buffer.ptr, buffer.len)));
    }

    extern fn xkb_compose_state_get_one_sym(state: *State) xkb.Keysym;
    pub const getOneSym = xkb_compose_state_get_one_sym;
};

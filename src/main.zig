const std = @import("std");
const TCPServer = @import("TCPServer.zig");
const Io = std.Io;

pub fn main(init: std.process.Init) !void {
    // This is appropriate for anything that lives as long as the process.
    const arena: std.mem.Allocator = init.arena.allocator();

    const args = try init.minimal.args.toSlice(arena);
    _ = args;

    const io = init.io;
    _ = io;

    const addr = Io.net.Ip4Address.parse("127.0.0.1", 8080);

    const server: TCPServer = try .init(addr);
    server.listen();
}


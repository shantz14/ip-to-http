const TCPServer = @This();

const std = @import("std");
const Io = std.Io;
const os = std.os.linux;

// ifr flags
const IFF_TUN: u16 = 0x0001;
const IFF_NO_PI: u16 = 0x1000;

addr: Io.net.Ip4Address,
tun_name: []u8,
tun_fd: os.file_handle,

pub fn init(addr: Io.net.Ip4Address) !TCPServer {
    return .{
        .addr = addr,
        .tun_name = "",
        .tun_fd = "",
    };
}

/// Listens over TCP via a TUN virtual interface
pub fn listen(self: *TCPServer) !void {
    const ifr: os.ifreq = .{
        .ifru = .{.flags = @bitCast((IFF_TUN | IFF_NO_PI))}
    };

    const fd: os.file_handle = try os.open("/dev/net/tun", .{ .ACCMODE = .RD }, 0);

    const dev = "tun%d";
}


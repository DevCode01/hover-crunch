const std = @import("std");

fn isPalindrome(alloc: std.mem.Allocator, s: []const u8) !bool {
    var clean: std.ArrayList(u8) = .empty;
    defer clean.deinit(alloc);

    for (s) |c| {
        if (std.ascii.isAlphanumeric(c)) {
            try clean.append(alloc, std.ascii.toLower(c));
        }
    }
    const items = clean.items;
    var i: usize = 0;
    while (i < items.len / 2) : (i += 1) {
        if (items[i] != items[items.len - 1 - i]) return false;
    }
    return true;
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const arena = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);

    var buf: [0x100]u8 = undefined;
    var w = std.Io.File.stdout().writer(io, &buf);
    const stdout = &w.interface;

    if (args.len < 2) {
        try stdout.print("Usage: palindrome <word> [word...]\n", .{});
        return;
    }

    for (args[1..]) |word| {
        const yes = try isPalindrome(arena, word);
        try stdout.print("{s}: {s}\n", .{ word, if (yes) "yes" else "no" });
    }
    try stdout.flush();
}

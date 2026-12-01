const std = @import("std");

const Entry = struct {
    id: usize = 0,
    val: usize = 0,
};

fn getInput(comptime filename: []const u8) [1000]u8 {
    @setEvalBranchQuota(1_000_000);
    const file = @embedFile(filename);
    var counts: [1000]u8 = @splat(0);
    var it = std.mem.tokenizeScalar(u8, file, '\n');
    while (it.next()) |val| {
        const id = std.fmt.parseInt(usize, val, 10) catch unreachable;
        if (id >= counts.len) unreachable;
        counts[id] += 1;
    }
    return counts;
}

fn q1(comptime input: [1000]u8) u64 {
    var tops: [3]Entry = @splat(.{});
    for (input, 0..) |val, id| {
        var entry: Entry = .{ .id = id, .val = val };
        for (&tops) |*slot| {
            if (entry.val > slot.val) {
                std.mem.swap(Entry, slot, &entry);
            }
        }
    }
    return tops[0] * tops[1] * tops[2];
}

fn q2(comptime input: [1000]u8) u64 {
    var tops: [3]Entry = @splat(.{ .val = std.math.maxInt(u64) });
    for (input, 0..) |val, id| {
        if (val == 0) continue;
        var entry: Entry = .{ .id = id, .val = val };
        for (&tops) |*slot| {
            if (entry.val < slot.val) {
                std.mem.swap(Entry, slot, &entry);
            }
        }
    }
    return tops[0] * tops[1] * tops[2];
}

pub fn main() void {
    const input = comptime getInput("input");
    std.debug.print("q1: {d} q2: {d}\n", .{ q1(input), q2(input) });
}

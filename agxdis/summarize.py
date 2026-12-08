import sys, collections, json
# summary of decoder sweeps: per opcode, count, lengths, up to 4 example encodings (from the candidate generator)
cnt = collections.Counter(); lens = collections.defaultdict(collections.Counter)
for f in sys.argv[2:]:
    for line in open(f):
        p = line.split()
        if len(p) != 3 or p[1] in ('-', 'abort'): continue
        cnt[int(p[1])] += 1; lens[int(p[1])][int(p[2])] += 1
json.dump({str(k): {'n': cnt[k], 'len': dict(lens[k])} for k in sorted(cnt)}, open(sys.argv[1], 'w'))
print('opcodes', len(cnt))

const input = await Bun.file(`${import.meta.dir}/input.txt`).text();
const lines = input.trim().split("\n");

function part1() {
	const itemMap = new Map<string, number>();

	lines.forEach((x) => {
		itemMap.set(x, (itemMap.get(x) ?? 0) + 1);
	});

	return itemMap
		.entries()
		.toArray()
		.sort((a, b) => b[1] - a[1])
		.slice(0, 3)
		.reduce((acc, n) => acc * +n[0], 1);
}

function part2() {
	const itemMap = new Map<string, number>();

	lines.forEach((x) => {
		itemMap.set(x, (itemMap.get(x) ?? 0) + 1);
	});

	return itemMap
		.entries()
		.toArray()
		.sort((a, b) => a[1] - b[1])
		.slice(0, 3)
		.reduce((acc, n) => acc * +n[0], 1);
}

console.log("Part 1:", part1());
console.log("Part 2:", part2());

const input = await Bun.file(`${import.meta.dir}/input.txt`).text();
const instructions = input.trim().split("") as (keyof Waypoint)[];

type Waypoint = typeof waypoints;

const waypoints = {
	r: 0,
	o: 1,
	y: 2,
	g: 3,
	b: 4,
	v: 5,
};

const mod = (a: number, n: number) => ((a % n) + n) % n;

function part1() {
	let totalDist = 0;
	let pos = 0;

	for (let i of instructions) {
		const d = mod(waypoints[i] - pos, 6) || 6;
		totalDist += d;

		pos = (pos + d) % 6;
	}

	return totalDist;
}

function part2() {
	let remaining = [...instructions];
	let totalDist = 0;
	let pos = 0;

	while (remaining.length) {
		let maxDist = 0;
		let maxIdx = 0;

		for (let i = 0; i < remaining.length; i++) {
			const d = mod(waypoints[remaining[i]] - pos, 6) || 6;
			if (maxDist < d) {
				maxDist = d;
				maxIdx = i;
			}
		}

		totalDist += maxDist;
		pos = (pos + maxDist) % 6;
		remaining.splice(maxIdx, 1);
	}

	return totalDist;
}

console.log("Part 1:", part1());
console.log("Part 2:", part2());

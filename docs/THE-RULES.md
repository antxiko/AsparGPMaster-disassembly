# The real rules

The ones the program applies. Those of your bike we wrote out separately (`tools/modelo.py`) and they give the same as the game over more than 2,000 steps in a row.

## Your bike

- **The faster it goes, the less it speeds up.** The limit is 2,000, in the game's own sums (0xA644 in `aspar.asm`).
- **It runs faster in a straight line.** On each step a tenth of the sideways speed is lost; diagonally, in both directions.
- **You cannot turn round all at once.** Going up, pointing down only brakes. You have to turn first.
- **The speedometer lies.** It does not measure the speed: it is half the revolutions of the engine's noise (0xA5B0). It never goes over 220.
- **There are no gears, you only hear them.** The tone goes up and drops back every 43 km/h. The program works out the gear and does nothing with it (0x9007).

## The ground

| Against | What happens |
|---|---|
| Kerbs | nothing |
| Grass | twice as much speed is lost |
| Tyres, trees and hoardings | fast, to the ground; slowly, it stops |
| Stones, walls and posts | very fast, the bike explodes; otherwise, like the tyres |

## The other bikes

**The one that starts in front runs faster than you**: up to 2,450 against your 2,000. Each place on the grid takes off a hundred, so the last ones are slower (0xA661).

They do not know the circuit. **They read the way on the ground**: each piece of tarmac has written on it which way to go (0xAC91). 2% of the time a random order gets in the way.

If two bikes collide at speed, **the one that started further back falls** (0xAF50). The one that started in front goes over it. One time in eleven, the program says, both fall; that we have only read.

## The times

- **The clock does not count seconds.** It counts the program's steps, and each circuit says how many make a second: from 2 in Brno to almost 4 in Jarama (0x93C7).
- **The rivals' times are a draw.** To the circuit's own, from 0 to 4 seconds are added for the championship leader and from 14 to 24 for the last (0x81E2).
- **If you do not qualify and do not watch the race, it is not run**: it is drawn by lot (0x9A14).

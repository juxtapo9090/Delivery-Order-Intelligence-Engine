# Ikaros — Delivery Order Intelligence Engine

![Ikaros — Cybernetic Eagle Delivery Scout](Ikaros_%20Cybernetic%20Eagle%20Delivery%20Scout.png)

### Be my eyes.watch the listings while im sipping an ice americano and reading the road.

> The eagle doesn't just take the job for you. It helps you see which one is worth taking.

Ikaros is a delivery-order intelligence engine built around one simple idea: a driver shouldn't have to pull over, inspect a new job, calculate the route, and decide whether it is worthwhile while the offer is already ticking away.

Let the server do the watching and the maths. Keep the real-world judgement with the driver.

## Why I built it

I was bored at home, needed some fresh air, and wanted a side quest.

Then I remembered the part of the job that actually drains you: a job alert comes in, so you stop on the side of the road, check the pickup and drop-off, aggregate the distance, run the numbers in your head, decide whether it's worth it—and by the time the answer is ready, the job is gone. The calculation was useless. The brain is tired. Repeat all day, and the day is spent in arithmetic instead of on the road.

So I moved that noise to the machine. My server handles every listing update and does its own programmatic calculation of what the "ideal" job looks like. I get to roam freely, pick up side quests, and let the hunt run in the background.

That's more fun and games.

## The idea

A straight-line radius is a lie. It draws a distance on a map that the road will never follow.

So Ikaros doesn't use one. For every listing `(x, y)` with a distance `D`, the server calculates the actual road route using its own offline map database:

```text
route = current GPS → pickup → drop-off
```

From that route it computes:

```text
R1 = fare ÷ route distance
```

and produces R1, R2, and so on for the configured criteria. On a given listing, the interval is roughly one to three seconds from data to decision—fast enough to still matter.

The phone is the eyes. The server is the brain. The driver stays in control.

Big respect to the "company app wrapper", by the way—the decryption and the N-layer of security protecting their app is an absolute genius piece of work. Ikaros doesn't fight it. It "reads" from above.

## The system at a glance

- **Driver's phone** — Ikaros runs alongside the delivery app and provides the driver's live GPS position.
- **GPS Relay** — carries the field phone's location to the server in real time.
- **Server** — processes listing updates 24/7, re-routes based on the driver's location, and evaluates candidates against the driver's criteria.
- **Telegram** — appears the moment a target is marked, and carries the driver through the confirmation flow.

The goal is a fast decision loop: a listing arrives, the server evaluates it, and the driver gets a useful answer while the job still exists.

## Future planning

R1 is tuned for a bike. That's what I ride, so that's where the scoring started: one route, one fare, one fast decision.

R1 "forgiving" section ,if scanning for N-R1 taking awhile , might reduce it abit by 0.2 ,0.5 for any possible close match ideal

R1 isn't the only shape a job can take, though. The engine already computes R2 alongside R1 for a reason—bigger vehicles play a different game. Once you're in a car, a van, or a lorry, a single drop-off is rarely the whole story: the win comes from chaining.

So the next steps:

- **R2, tuned for car / van / lorry.** More carrying capacity, different cost curve, and a route that values a full load over a quick single job.
- **Multi-hunting.** Several targets in the same area, or converging on the same drop zone. A bike takes one; a van can take three in one loop.
- **Ideal task selection.** Score the combined trip, not just each listing—pick the cluster that finishes fastest, or pays best for the kilometres.

R1 is the bike lane. R2 is where the vehicles come in. The eagle doesn't care what you drive—it just needs the right eyes for the right hunt.

## The hunt, from start to finish

A run through Ikaros, in the order it happens.

### The live stream

Your trading terminal for the road. Listings update live, and the server keeps its own scoring of each one as your location moves.

![V1 live stream](V1_live%20stream.png)

### Ikaros on the phone

The on-phone side: Ikaros runs alongside the delivery app, and you set the target R1 input from here.

![Ikaros R1 input](Ikaros_R1_input.jpg)

The phone sends the R1 input to the server. The server re-routes 24/7 based on your location and hands back the "ideal" target for your criteria.

### A listing worth taking

The delivery app itself, while Ikaros keeps an eye on what is coming in.

![Ikaros hunting session](Ikaros_hunting_session.jpg)

### Target secured

The target is secured and pushed to Telegram: pickup, customer, drop zone, receiver, fare, and distance to pickup. No more roadside arithmetic.

![Target secured](Target_Secured.jpg)

### Approach and acknowledge

The server acknowledges the target and adds a side note for the approach—a reminder of what to do when you reach the pickup zone.

![Target secured with acknowledge movement](Target_Secured%2Backnowledge_movement.jpg)

### Pickup confirmation

At the pickup zone, you pass the information back for validation, and the server asks for confirmation.

![Pickup confirmation](Comforming_hunt.jpg)

### Drop-off confirmation

At the drop zone, you pass the drop-zone information back, and the server asks for confirmation again.

![Drop-off confirmation](Confirming_Drop.jpg)

### Hunting complete

The session closes. You can rest, continue roaming, or get back to active hunting. Ikaros keeps circling, awaiting your command.

![Hunting complete](Hunting_Completed.jpg)

The machine watches. The human decides.

## What makes it hold together

The server does the repetitive work—watching listings, routing, scoring, and routing again. The phone carries the driver's real-world state: live GPS, pickup and drop-off confirmations. Telegram is the interface that meets the driver where they already are.

The driver remains the decision-maker. Ikaros removes the arithmetic from the moment when attention matters, without taking the human out of the loop.

## The name

In *Assassin's Creed Odyssey*, Ikaros is the eagle in the sky: a scout who circles above, spots targets, and shows the path. He doesn't make the mercenary's decision or fight the battle for them.

That is the spirit of this project. Ikaros watches the listings and marks the opportunities. The driver stays on the ground, makes the call, and owns the journey.

**Be my eyes, Ikaros.**

## Credits
**Agents **
Celeste/Rogue = Brainstroming , Analytic , Study and surgery main apk to learn their pattern , make an "adjusment program modules" for the apk criteria.


luc = building a piping line for all the architecture.


kim = the 2nd brainstroming partner for solution ,room of improvement , build the app UI ,and the narator.

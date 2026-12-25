---
layout: essay
permalink: /chapters/overview/
title: How do robots learn to do things? The state of robotics data
headline: How do robots learn to do things?
chapter: '01'
topic: The state of robotics data
description: Where does a robot get the experience it needs to pour water? And what happens when you move it to a new kitchen?
updated: '2026-12-25'
minutes: 10
cover: /assets/images/pour.svg
cover_alt: A robot arm tilts a clear plastic bottle and pours water into an orange cup.
---

## How hard is it to pour water?
{: #pouring }

Could you fill this cup halfway? There’s a bottle of water on the table next to it. The cap is already off.

You pick up the bottle. It’s softer than you expected, so you ease your grip. As the water starts to flow, you lower the neck a little to keep it from splashing. Before the cup is half full, you’re already tipping the bottle back.

You may not have noticed a single one of those adjustments. Try teaching a robot to make them, though, and the hardest parts are the ones you barely thought about. **How tight is too tight? How high should the water be when you start tipping the bottle back?**

One way to teach the robot is to show it. Record what you could see, what your hand did, and what changed as a result. Now the robot has an example to learn from.

**Embodied data records how a body senses its surroundings, acts on them, and responds to what happens next.** The body could belong to a robot or to the person giving a demonstration. In this chapter, we’ll focus on the data robots use to handle objects.

Research teams have pooled more than a million recordings of robots in action. They’ve also trained robotic hands using first-person videos of people at work. To tell whether a robot could fill a cup halfway in your kitchen, we need to look inside those recordings and see how researchers test what the robot learned.[^openx][^ego]

## What does a robot record?
{: #trajectory }

Picture a robotic arm with a camera on its wrist and two fingers that open and close. Together, those fingers form a gripper. Let’s slow down the moment it picks up the bottle.

{% include trajectory.html %}

Read across the diagram and you’ll see the bottle rise off the table. Read down a column and you’ll see what happened at a single moment: what the camera saw, how far apart the fingers were, and what command the controller sent. Put those moments in order and you have a **trajectory**. It tells you much more than a line tracing a path on a map.[^agibot26]

Look at the middle column. Does “Lift” mean the bottle is about to leave the table? If the gripper hasn’t got a good hold, the arm will rise while the bottle stays put. **A command tells us what the robot was supposed to do. The next observation tells us what actually happened.**

The team might also save a spoken or written instruction like “Fill the cup halfway,” record contact pressure, or note whether any water spilled. Not every setup can measure all of these things, and not every dataset includes them.

A model can now practice answering a question: “Given this view and this position of the arm, what would the demonstrator do next?” Learning how to act from examples like these is called **imitation learning**. As the robot moves, it gets new images and can adjust its actions. If someone shifts the cup, the robot has a chance to change course.[^scale]

## Can a robot learn from video?
{: #video }

Film yourself pouring water. Pause just as the bottle leaves the table. It’s easy to see that you’re holding it around the middle. How hard are you squeezing? That’s harder to tell. And no amount of zooming in will reveal the commands a robot would need to send to each joint.

There’s also the matter of anatomy. Your thumb and four fingers can wrap around the bottle. A two-finger gripper can only pinch it from opposite sides. To make the video useful, we need to find something both bodies can do.

<figure class="compare">
  <div><b>Human hand</b>Wrap your fingers around the bottle and turn your wrist.</div>
  <div><b>Robot gripper</b>Grip the bottle from both sides and rotate the end of the arm.</div>
  <div><b>What carries over</b>Move the mouth of the bottle over the cup before gradually tilting it down.</div>
  <figcaption>Fig. 02 · Even with a different hand, the position of the bottle opening relative to the cup still matters.</figcaption>
</figure>

In the 2026 EgoScale study, researchers first trained a model on more than 20,000 hours of first-person human video labeled with actions. They then used corresponding human and robot examples to help transfer what the model learned to a robotic hand. Performance improved on real robots. Two details are easy to miss: the videos came with action labels, and training included a step specifically designed to bridge the gap between human and robot motion.[^ego]

So when you see a figure in hours of video, ask two more questions. What did the researchers record besides the images? And how did they teach the robot to use that information?

## Where does experience come from?
{: #collection }

If you were teaching the arm to pour water, you could collect examples in four different ways. You can mix and match them. What changes is who performs the action, where it happens, and what you can record.

{% include methods.html %}

### Guide a real robot
{: #teleoperation }

A person steers the arm with a controller or a second set of controls. This is **teleoperation**. Because the robot itself performs the demonstration, you find out right away how far its wrist can turn and whether its gripper will hit the rim. Someone also has to reset the table, check the equipment, and mop up spills between attempts. Move to a new kitchen and the setup starts all over again.[^droid]

### Take a handheld tool into the kitchen
{: #handheld }

The Universal Manipulation Interface (UMI) is a handheld gripper with a camera. A person uses it to pick up objects. Researchers can then reconstruct how the gripper moved, opened, and closed. They don’t have to carry an entire robotic arm to every location. They still have to check whether the robot can reach the same places and move at the right speed.[^umi]

### Generate new practice runs in simulation
{: #simulation }

In a recorded demonstration, the robot picks up a bottle and brings the bottle opening directly over the center of a small cup. For the next run, move the bottle ten centimeters to the left but leave the cup where it is.

What if we replay the whole demonstration ten centimeters to the left? The gripper picks up the bottle just fine. But the robot also starts pouring ten centimeters to the left of the cup’s center. The water lands on the table.

Instead, we can split the demonstration into two parts. **Where to reach depends on the bottle. Where to pour depends on the cup.** We can have the robot pick up the bottle at its new spot, carry it to the same cup, and test the new motion in a simulated kitchen.

Using a similar approach, the MimicGen team turned fewer than 200 human demonstrations into more than 50,000 examples across 18 tasks in simulators and the real world. That shows how much practice a small set of demonstrations can generate. Whether a virtual bottle buckles under pressure the way a real one does is a separate question.[^mimic]

### Let the robot try, then step in
{: #corrections }

A skilled demonstrator might never miss the cup. A robot practicing on its own might. If a person takes over just then and nudges the bottle back into place, the recording captures something a flawless demonstration rarely shows: **how to recover from a mistake**.

In its 2025 RECAP study, Physical Intelligence trained robots on a mix of human demonstrations, the robots’ own attempts, and moments when experts took over. The team tested the approach on tasks including folding laundry, assembling boxes, and preparing coffee.[^recap]

## How much data is there?
{: #scale }

Open X-Embodiment in 2023 and AgiBot World in 2025 both passed the million mark. One brought together existing recordings from different labs. The other built a standardized process for collecting examples and having people check them. Similar numbers reflect very different ways of organizing the work.[^openx][^agibot]

Put those projects alongside two other public releases and you can see the different questions their teams were asking.

<figure class="timeline">
  <ol>
    <li><time>2023</time><b>Open X-Embodiment</b>Can robots with different bodies share experience? Researchers at 33 labs pooled more than a million episodes from 22 types of robots. <a href="#fn:openx">Source</a></li>
    <li><time>2024</time><b>DROID</b>How many real settings can we reach? Over 12 months, 50 people recorded about 76,000 demonstrations in 564 scenes, totaling 350 hours. <a href="#fn:droid">Source</a></li>
    <li><time>2025</time><b>AgiBot World</b>How many kinds of work can one collection process cover? The paper reports more than a million trajectories across 217 tasks in five types of settings. <a href="#fn:agibot">Source</a></li>
    <li><time>2026</time><b>AgiBot World 2026</b>Can we pinpoint a mistake? The format supports step-by-step instructions and labels for key frames showing errors, successes, and human intervention. <a href="#fn:agibot26">Source</a></li>
  </ol>
  <figcaption>Fig. 04 · Years refer to published papers or project descriptions. These projects count different things, so their figures don’t form a growth curve.</figcaption>
</figure>

Some teams have built facilities specifically for collecting data. In an October 2025 case study published by China’s National Data Administration, a humanoid robotics center in Shanghai reported a training facility of more than 5,000 square meters with over 100 robots. By then it had collected more than a million real-robot records, taking up 2.5 petabytes of storage.[^nda]

Why so much space? The center needs room for different settings, from manufacturing workstations to everyday service environments. While operators perform tasks, other team members bring together images, joint positions, and text from different brands of robots and check that the records line up.[^nda]

### How long is one recording?
{: #episodes }

The AgiBot World 2026 documentation gives a revealing example. Two recordings, called episodes, contain one task and four tasks respectively. Split them by instruction and you get five episodes. The count has grown by a factor of 2.5 without the robot moving another inch.[^agibot26]

<figure class="split">
  <b>Count complete runs: 2 episodes</b>
  <div><span>Run 1</span><span>Run 2</span></div>
  <b>Count individual instructions: 5 episodes</b>
  <div><span>Step 1</span><span>Step 2</span><span>Step 3</span><span>Step 4</span><span>Step 5</span></div>
  <figcaption>Fig. 05 · Two ways to divide the same recordings. Color shows which run each step came from. Width does not represent time.</figcaption>
</figure>

Adding a camera likewise increases storage without adding practice. Episode counts depend on how the recordings were split. Hours tell us how long the cameras ran. The range of settings and objects starts to tell us what kinds of variation the robot encountered.

## What if we change the bottle?
{: #experiment }

Suppose you can afford a little over 400 demonstrations. Would you use four types of bottles and practice more than a hundred times with each, or find 32 types and practice only a dozen or so times with each?

That depends on the test. If the robot will face bottles it has never seen, what matters is **generalization**. Will the approach it learned still work with a new object?

One research team ran just such a test. They collected demonstrations with the UMI gripper we met earlier. Keeping the environment fixed, they trained separate models with 4, 8, 16, or 32 types of bottles. They then tested each trained model five times on each of eight unfamiliar bottles. We selected four rows of results with similar total numbers of demonstrations. The chart shows the average score over each set of 40 trials.[^scale]

{% include scores.html %}

The average actually dipped a little from four types to eight. The scores for 16 and 32 types were considerably higher than either of the first two. **In this experiment, spreading roughly the same amount of practice across more types of bottles helped the robot handle unfamiliar ones.** The results don’t tell us how many points each extra type is worth, or give us an ideal number for every task.

A detail tucked away in the appendix matters more than the score of 8.25.

> During testing, the researchers screwed the cap on tight. Not a drop of water came out.[^scale]

The test had three parts. Could the robot pick up the bottle securely? Could it line up the opening with the cup as it tilted the bottle? Could it put the bottle back on a designated red coaster? Each step was worth up to three points. Even if the robot missed the coaster, the score could show how well it had learned the first two steps.

So 8.25 is a score for movement, not a pouring success rate. To answer our original question, we’d need a different test. Take the cap off, measure how much water ends up in the cup, and see how much lands on the table.

## What should we practice next?
{: #next }

Imagine the robot spills water on its very first try with the cap off. Replay the video and you see the problem. The bottle is soft plastic. The moment the gripper squeezes, water shoots out. Another ten thousand demonstrations with rigid bottles might rarely show that happening.

This time, start by finding the step that went wrong. Then decide what to record next.

<figure class="loop">
  <ol><li><b>Find the problem</b>The bottle squirts.</li><li><b>Add examples</b>Vary the bottle and grip.</li><li><b>Retrain</b>Learn to adjust grip.</li><li><b>Test new bottles</b>Measure water and spills.</li></ol>
  <figcaption>Fig. 07 · One possible improvement cycle. If the robot still struggles, start the next round with the new failures.</figcaption>
</figure>

That’s one way to make sense of the different directions robotics data is taking. Human video can bring more everyday settings into training. Simulation lets us repeat a motion under different conditions. Real robots reveal surprises at the moment of contact. Human takeovers can show how to recover. Which experience is worth collecting next depends on where the robot gets stuck.

The next time you see a robot pick up a bottle, look beyond the demonstration. **Had it seen that bottle in training? How many times did it try in a different kitchen? Did anyone measure the water in the cup?**

After all, you asked for half a cup.

## References
{: #sources }

Sources checked through December 23, 2026. Figures reflect each project’s reporting at the time of publication. The cover and diagrams are original illustrations. The experimental chart uses the paper’s published scores.

{% include citations.md %}

---
layout: guide
lang: en
permalink: /en/glossary/
title: Glossary
description: Follow a bottle from the tabletop to a robot’s gripper. What can the robot record, how does it learn, and how do we test it?
---

## Recording an action
{: #recording }

**Embodied data**\
Records of how a person or robot senses the world, acts on it, and experiences what happens next. For a robot picking up a bottle, that might include camera images, the opening and closing of the gripper, and whether the bottle left the table.

**Observation**\
Information available to the robot at a given moment. A wrist camera might show where the bottle is, while a sensor measures the gap between the gripper’s fingers.

**Action**\
An instruction for the robot to carry out at a particular moment, such as closing its gripper. Sending the command doesn’t guarantee a firm grasp.

**Trajectory**\
A sequence of observations and actions in time order. A record of the approach, grasp, and lift can reveal exactly when the bottle slipped.

[See how to read a trajectory →]({{ '/en/chapters/overview/' | relative_url }}#trajectory)

## Learning from experience
{: #learning }

**Teleoperation**\
A person guides a robot using a control device. A human moves a controller to reach for the bottle, but the robot is the one that touches it.

**Imitation learning**\
Learning what to do in a given situation from demonstrations. After seeing many examples, a robot might learn to close its gripper when the bottle is between its fingers.

**Simulation**\
A computer model of how the robot and its surroundings interact. You can try a hundred layouts without moving a real table, though the simulated surface may be more slippery than the real one.

[Explore four ways to collect experience →]({{ '/en/chapters/overview/' | relative_url }}#collection)

## Testing a skill
{: #testing }

**Generalization**\
Applying a skill in a situation the robot didn’t encounter in training. A new bottle and a new kitchen test different kinds of generalization.

**Success rate**\
The fraction of trials that meet a rule set in advance. Suppose the robot pours water into the cup on eight of ten tries, but fills it exactly halfway on only six. Its success rate is 80% for getting water into the cup and 60% for filling it halfway.

[See why a score isn’t a success rate →]({{ '/en/chapters/overview/' | relative_url }}#experiment)

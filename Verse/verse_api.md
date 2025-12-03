# Verse API Documentation

> [!NOTE]
> This documentation is generated from the Verse digest files, with experimental features removed.


---
# Source: Verse.digest.verse

## Module: `SceneGraph`


### Class: `basic_interactable_component`
Inherits from: `interactable_component`

An interactable component with a composable feature set.

**Functions:**

- **`Cancel(Agent:agent)`**
  > Attempt to cancel an interaction. Fails if the supplied agent is not currently interacting with the component.

- **`Succeed(Agent:agent)`**
  > Attempt to succeed at an interaction. Success will also happen automatically after InteractDuration has elapsed after starting an interaction. Fails if the supplied agent is not currently interacting with the component.

- **`GetRemainingCooldownDurationAffectingAgent(Agent:agent)`**: `float`
  > Get the remaining cooldown of the interactable for the supplied agent. This returns the duration left in seconds of either the shared or per agent cooldown, whichever is greater. Returns the same value when called multiple times within a transaction.


### Class: `interactable_component`
Inherits from: `component, enableable`

Used to handle general interaction.

**Functions:**

- **`Enable()`**: `void`
  > Enable interaction with the component.

- **`Disable()`**: `void`
  > Disable interaction with the component. Disabled components do not provide interaction prompts.

- **`IsEnabled()`**
  > Succeeds if the component is enabled, fails if it’s disabled.

- **`Start(Agent:agent)`**
  > Attempt to start an interaction. Fails if the agent does not pass the CanInteract function.

- **`SignalStartEvent(Agent:agent)`**: `void`
  > Fires the StartedEvent event.

- **`SignalSucceedEvent(Agent:agent)`**: `void`
  > Fires the SucceededEvent event.

- **`SignalCancelEvent(Agent:agent)`**: `void`
  > Fires the CanceledEvent event.

- **`OnStarted(Agent:agent)`**
  > Called from Start if CanInteract pass successfully to start the interaction. Overriding this function will allow you to create a custom interaction behaviour.

- **`CanInteract(Agent:agent)`**
  > Returns whether the specified agent can interact.

- **`InteractMessage(Agent:agent)`**
  > Returns an appropriate message to display to players to communicate the current state of the interactable.


### Class: `interactable_cooldown`

Used to set a cooldown when interacted.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Duration` | `float` | The number of seconds after a successful interaction, before being able to initiate a subsequent interaction for anyone. This is only used if duration is greater than 0.0. Modifying this does not affect the RemainingDuration. When a cooldown starts on the component all other interactions are canceled. |


### Class: `interactable_cooldown_per_agent`

Used to set a cooldown per agent when interacted.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Duration` | `float` | The duration in seconds after a successful interaction, before the interacting agent can initiate a subsequent interaction. This is only used if the duration is greater than 0.0. Modifying this does not affect any RemainingPerAgentCooldownDuration. This property gives other agents time to interact, when there is a limited number of Simultaneous Interactors. |


### Class: `interactable_duration`

Used to set an interaction duration.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `InteractDuration` | `float` | The number of seconds an agent must spend interacting with the object to successfully complete an interaction. 0.0 or less results in an immediate successful interaction. If set during an interaction, the value given will be used for the next interaction and the remaining duration will be updated subtracting the new given value with the current time elapsed. If the subtraction were zero or less it will immediately conclude. |
| `MaxSimultaneousInteractors` | `?int` | The max number of simultaneous interactors. A value of false is unlimited.  This value represents how many agents may have active interactions. If this changes to a value less than the current number of active interactions, those interactions are not canceled but new interactions will not start. |

**Functions:**

- **`GetRemainingInteractDurationForAgent(Agent:agent)`**
  > Returns an agent’s remaining duration, in seconds, for interaction. Fails if the agent is not interacting with this component.Returns the same value when called multiple times within a transaction.

- **`SetRemainingInteractDurationForAgent(Agent:agent, RemainingDuration:float)`**: `void`
  > Sets an agent’s remaining duration, in seconds, for interaction. Fails if the agent is not interacting with this component.


### Class: `interactable_success_limit`

Used to set a limit of times to interact.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `MaxSuccessfulInteractions` | `?int` | The number of times the component can be successfully interacted with. A value of false is unlimited. When SuccessfulInteractionCount reaches MaxSuccessfulInteractions all active interactions are canceled, and the component cannot be interacted with. |
| `SuccessfulInteractionCount` | `int` | The number of times this component has had a successful interaction. |

**Functions:**

- **`ClearSuccessfulInteractionCount()`**: `void`
  > Resets the counter for the times this component has had a successful interaction.


### Class: `localizable_message_internal`


### Class: `capsule_light_component`
Inherits from: `light_component`

A `capsule_light_component` emits light in all directions into the scene from a capsule shaped source with a specified radius and length. A radius and length of 0 makes it a point light. You can use these
to simulate any kind of light sources that emit in all directions and need an elongated source shape, such as a long light bulb.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Intensity` | `float` | Set the visible light intensity emitted in SI unit Candela. Specified before ColorFilter (which multiplies each color component after the intensity calculation and can change the effective intensity of the light). |
| `AttenuationRadius` | `?float` | The bounds of the light's visible influence. This clamping of the light's influence is not physically correct but very important for performance, larger lights cost more. The light falloff is based on Inverse Square law. Towards the tail end of the AttenuationRadius, there is an additional smoothing factor to fade out the light contribution to 0 to avoid a hard cutoff. |
| `SourceRadius` | `float` | Radius of the source capsule shape in centimeters around the local Z axis. Note that light shapes which intersect shadow casting geometry can cause shadowing artifacts. |
| `SourceLength` | `float` | Length of the source capsule shape in centimeters along the local Z axis. Note that light shapes which intersect shadow casting geometry can cause shadowing artifacts. |


### Class: `directional_light_component`
Inherits from: `light_component`

A `directional_light_component` simulates light that is being emitted from a source that is infinitely far away. This means that all shadows cast by this light will be parallel, making this the ideal choice for simulating sunlight.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Illuminance` | `float` | Intensity of the light hitting the surface. In Lux (Lumen per square meter). |
| `SourceAngleDegrees` | `float` | Angle subtended by light source in degrees (also known as angular diameter). Defaults to 0.5357 which is the angle for our sun. |


### Module: `KeyframedMovement`

Module import path: /Verse.org/SceneGraph/KeyframedMovement
Animate Scene Graph entities with keyframes.


#### Class: `easing_function`

Base class for an animation easing function.

**Functions:**

- **`Evaluate(Input:float)`**: `float`


#### Class: `cubic_bezier_easing_function`
Inherits from: `easing_function`

Cubic bezier easing function. See CubicBezierEasingFunctions for some basic easing values.

**Functions:**

- **`Evaluate(Input:float)`**: `float`


#### Class: `linear_easing_function`
Inherits from: `cubic_bezier_easing_function`

`Linear` animations move at a constant speed.


#### Class: `ease_cubic_bezier_easing_function`
Inherits from: `cubic_bezier_easing_function`

`Ease` animations start slowly, speed up, then end slowly. The speed of the animation is slightly slower at the end than the start.


#### Class: `ease_in_cubic_bezier_easing_function`
Inherits from: `cubic_bezier_easing_function`

`EaseIn` animations start slow, then speed up towards the end.


#### Class: `ease_out_cubic_bezier_easing_function`
Inherits from: `cubic_bezier_easing_function`

`EaseOut` animations start fast, then slow down towards the end.


#### Class: `ease_in_out_cubic_bezier_easing_function`
Inherits from: `cubic_bezier_easing_function`

`EaseInOut` animations are similar to `Ease` but the start and end animation speed is symmetric.


#### Class: `keyframed_movement_playback_mode`

Controls how the animation plays back.


#### Class: `oneshot_keyframed_movement_playback_mode`
Inherits from: `keyframed_movement_playback_mode`

Play once and stop.


#### Class: `loop_keyframed_movement_playback_mode`
Inherits from: `keyframed_movement_playback_mode`

Play once and repeat indefinitely.


#### Class: `pingpong_keyframed_movement_playback_mode`
Inherits from: `keyframed_movement_playback_mode`

Play continuously reversing direction at each end.


#### Class: `keyframed_movement_delta`

Represents a change in pose and scale over a duration.


#### Class: `keyframed_movement_component`
Inherits from: `component`

Provides teleportation and simple keyframe-based animation for an entity. Animations play back in the Pre-Physics tick phase. When animating an entity with a parent_constraint, animation will be relative to the parent entity.

**Functions:**

- **`Pause()`**: `void`
  > Pause movement. Subsequently calling Play() will resume from the point in the animation when it was paused.

- **`Play()`**: `void`
  > Begin or resume playback.

- **`Stop()`**: `void`
  > Stop and reset transform to the initial state. Subsequently calling Play() will begin the animation anew.

- **`Stop(BlendOutTime:float)`**: `void`
  > Stop and reset transform to the initial state. Subsequently calling Play() will begin the animation anew.

- **`IsPlaying()`**
  > Is the animation currently playing?

- **`IsPaused()`**
  > Is the animation paused?

- **`SetKeyframes(RelativeKeyframes:[]keyframed_movement_delta, PlaybackMode:keyframed_movement_playback_mode)`**: `void`
  > Stop any ongoing animation, sets the animation path and rebases it relative to the actor's current transform. Does not start playing until you call Play().

- **`HasValidAnimation()`**
  > Is there a valid set of playable keyframes?


### Class: `light_component`
Inherits from: `component, enableable`

Base class for light components in the SceneGraph.

Dependencies:
* `transform_component` on the entity positions the light.

Examples of components implementing `light_component`:
* `directional_light_component`
* `capsule_light_component`
* `sphere_light_component`
* `rect_light_component`
* `spot_light_component`

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `CastShadows` | `logic` | Whether the light should cast any shadows. |
| `ColorFilter` | `color` | Set the filter color of the light. This acts as a colored filter in front of the light source. Note that this can change the light's effective intensity. In normalized range 0-1. |
| `SpecularScale` | `float` | Multiplier on specular highlights. Can be used to artistically remove highlights mimicking polarizing filters or photo touch up. Any value besides 1.0 is not physical. 0.0 means no specular contribution from this light. |
| `DiffuseScale` | `float` | Multiplier on diffuse lighting. Any value besides 1.0 is not physical. 0.0 means no diffuse contribution from this light. |

**Functions:**

- **`Enable()`**: `void`
  > Enables rendering of this light.

- **`Disable()`**: `void`
  > Disables rendering of this light.

- **`IsEnabled()`**
  > Succeeds if the component is enabled, fails if it's disabled.


### Class: `mesh_component`
Inherits from: `component, enableable`

Used to render a `mesh` at the location of this entity. A mesh is a set of polygons that can be used to represent shapes in the world such as:
* foliage and terrain decorations
* movers (for example, doors and lifts)
* procedurally created buildings

Dependencies:
* `transform_component` on the entity positions the mesh.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Collidable` | `logic` | Enable/disable collision on this mesh. If enabled, meshes may collide in the physics simulation. |
| `Queryable` | `logic` | Enable/disable spatial queries against this mesh. Disabling this field will also disable EntityEnteredEvent/EntityExitedEvent. |
| `Visible` | `logic` | Enable/disable visibility of this mesh. |

**Functions:**

- **`Enable()`**: `void`
  > Enables rendering of this mesh.

- **`Disable()`**: `void`
  > Disables rendering of this mesh.

- **`IsEnabled()`**
  > Succeeds if the component is enabled, fails if it's disabled.


### Class: `particle_system_component`
Inherits from: `component, enableable`

Used to spawn a `particle_system` at the location of this entity. The `particle_system` will simulate while the `particle_system_component` is in the scene.

Dependencies:
* `transform_component` on the entity positions the `particle_system`.

**Functions:**

- **`Enable()`**: `void`
  > Enables the simulation and rendering of this `particle_system`.

- **`Disable()`**: `void`
  > Disables the simulation and rendering of this `particle_system`.

- **`IsEnabled()`**
  > Succeeds if the component is enabled, fails if it’s disabled.

- **`Play()`**: `void`

- **`Stop()`**: `void`


### Class: `rect_light_component`
Inherits from: `light_component`

A `rect_light_component` emits light into the scene from a rectangular plane with a specified width and height. You can use these
to simulate any kind of light sources that have rectangular areas, such as televisions or monitor screens, overhead lighting
fixtures, or wall sconces.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Intensity` | `float` | Set the visible light intensity emitted in SI unit Candela. Specified before ColorFilter (which multiplies each color component after the intensity calculation and can change the effective intensity of the light). |
| `AttenuationRadius` | `?float` | The bounds of the light's visible influence, in centimeters. This clamping of the light's influence is not physically correct but very important for performance, larger lights cost more. The light falloff is based on Inverse Square law. Towards the tail end of the AttenuationRadius, there is an additional smoothing factor to fade out the light contribution to 0 to avoid a hard cutoff. |
| `SourceWidth` | `float` | The width of the light source rect, in centimeters. Note that light source shapes which intersect shadow casting geometry can cause shadowing artifacts. |
| `SourceHeight` | `float` | The height of the light source rect, in centimeters. Note that light source's shapes which intersect shadow casting geometry can cause shadowing artifacts. |
| `BarnDoorAngleDegrees` | `float` | The angle of the barn door in degrees attached to the light source rect. Clamped between 0.0 and 90.0 degrees. |
| `BarnDoorLength` | `float` | The length of the barn door attached to the light source rect, in centimeters. |


### Class: `sound_component`
Inherits from: `component, enableable`

**Functions:**

- **`Play()`**: `void`
  > Play the sound asset

- **`Stop()`**: `void`
  > Stop the sound asset

- **`Enable()`**: `void`
  > Enable the sound component.

- **`Disable()`**: `void`
  > Disable the sound component.

- **`IsEnabled()`**
  > Succeeds if the sound component is enabled, fails if it is disabled.


### Class: `sphere_light_component`
Inherits from: `light_component`

A `sphere_light_component` emits light in all directions into the scene from a spherical source shape with a specified radius. A radius of 0 makes it a point light. You can use these
to simulate any kind of light sources that emit in all directions, such as a light bulb.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Intensity` | `float` | Set the visible light intensity emitted in SI unit Candela. Specified before ColorFilter (which multiplies each color component after the intensity calculation and can change the effective intensity of the light). |
| `AttenuationRadius` | `?float` | The bounds of the light's visible influence, in centimeters. This clamping of the light's influence is not physically correct but very important for performance, larger lights cost more. The light falloff is based on Inverse Square law. Towards the tail end of the AttenuationRadius, there is an additional smoothing factor to fade out the light contribution to 0 to avoid a hard cutoff. |
| `SourceRadius` | `float` | Radius of the source shape, in centimeters. Note that light shapes which intersect shadow casting geometry can cause shadowing artifacts. |


### Class: `spot_light_component`
Inherits from: `light_component`

A `spot_light_component` emits light from a single point in a cone shape. The shape of the light is defined by two cones: the `InnerConeAngleDegrees`
and `OuterConeAngleDegrees`. Within the `InnerConeAngleDegrees` the light achieves full brightness. As you go from the extent of the inner radius to the
extents of the `OuterConeAngleDegrees` a falloff takes place, creating a penumbra, or softening around the `spot_light_component`'s disc of
illumination. The Radius of the light defines the length of the cones. More simply, this will work like a flash light or stage can light.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Intensity` | `float` | Set the visible light intensity emitted in SI unit Candela. Specified before ColorFilter (which multiplies each color component after the intensity calculation and can change the effective intensity of the light). |
| `AttenuationRadius` | `?float` | The bounds of the light's visible influence, in centimeters. This clamping of the light's influence is not physically correct but very important for performance, larger lights cost more. The light falloff is based on Inverse Square law. Towards the tail end of the AttenuationRadius, there is an additional smoothing factor to fade out the light contribution to 0 to avoid a hard cutoff. |
| `SourceRadius` | `float` | Radius of the source shape, in centimeters. Note that light shapes which intersect shadow casting geometry can cause shadowing artifacts. |
| `InnerConeAngleDegrees` | `float` | The light's inner cone shaped angle in degrees. Clamped between 0.0 and 80.0. |
| `OuterConeAngleDegrees` | `float` | The light's outer cone shaped angle in degrees. Clamped between 1.0 and 80.0. |


### Enum: `collision_interaction`

Specifies how a collision volume pair should interact. See collision_profile.

- `Ignore`: The pair will not be detected by Overlap and Sweep queries. The pair will not collide in the physics simulation.
- `Overlap`: The pair will be detected by Overlap and Sweep queries. The pair will not collide in the physics simulation.
- `Block`: The pair will be detected by Overlap and Sweep queries. The pair will collide in the physics simulation.


### Class: `collision_channel`

Every volume has a collision channel as part of its collision_profile. It is used to determine how two volumes interact. See collision_profile.


### Class: `collision_profile`

A collision profile determines how a volume interacts with other volumes for Overlap queries, Sweep queries, and physics simulation. When two volumes are being tested to see how they interact, the algorithm looks like this:
GetInteraction(A:collision_profile, B:collision_profile):collision_interaction = 
InteractionA = B.GetChannelInteraction(A.Channel) 
InteractionB = A.GetChannelInteraction(B.Channel) 
return Min(InteractionA, InteractionB) 


### Module: `CollisionChannels`

Module import path: /Verse.org/SceneGraph/CollisionChannels
The set of built-in collision_channels. This is a closed set for now.


#### Class: `stationary`
Inherits from: `collision_channel`


#### Class: `dynamic`
Inherits from: `collision_channel`


#### Class: `avatar`
Inherits from: `collision_channel`


#### Class: `visibility`
Inherits from: `collision_channel`


#### Class: `camera`
Inherits from: `collision_channel`


#### Class: `physics`
Inherits from: `collision_channel`


### Module: `CollisionProfiles`

Module import path: /Verse.org/SceneGraph/CollisionProfiles
A set of useful collision profiles. New profiles can be created in Verse code


### Class: `overlap_hit`

The results of an overlap query. See entity.FindOverlapHits(). We will get one overlap_hit for each intersection of any volume in SourceVolumes with any other volume.


### Class: `sweep_hit`

The results of a sweep query. See entity.FindSweepHits(). We will get one sweep_hit for each intersection of any volume in SourceVolumes with any other volume.


### Class: `collision_volume`

Collision Volumes represent the collision shapes of meshes. They can be detected by Overlap and Sweep queries and generate collisions in the physics simulation.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Collidable` | `logic` | Enable/disable collision on this volume. |
| `Queryable` | `logic` | Enable/disable spatial queries against this volume. |

**Functions:**

- **`GetLocalTransform()`**
  > Get the transform of this volume in the space of its owner (usually a component on an entity)

- **`SetLocalTransform(NewLocalTransform:(/Verse.org/SpatialMath:)`**
  > Set the transform of this volume in the space of its owner (usually a component on an entity)


### Class: `collision_element`
Inherits from: `collision_volume`

Base class for collision_volumes that consist of a single volume with a single collision_profile and collision_material for the whole volume. This covers most volume types used in queries and physics, except compound types like a mesh. A query will always return an element rather than a general volume. For example when colliding with a mesh, the element will be a collision_triangle, which is a collision_element and has a single material, rather than a collision_triangle_mesh, which is not an element and has a material palette.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `CollisionProfile` | `collision_profile` | The collision_profile for this volume. |


### Class: `collision_capsule`
Inherits from: `collision_element`

A collision capsule aligned along the Z axis.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Radius` | `float` | The radius of the capsule |
| `Length` | `float` | The length of the capsule's cylindrical section (distance between the two end cap centers) |


### Class: `collision_sphere`
Inherits from: `collision_element`

A collision sphere.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Radius` | `float` | The radius of the sphere |


### Class: `collision_point`
Inherits from: `collision_element`

A collision point.


### Class: `collision_box`
Inherits from: `collision_element`

An axis-aligned collision box.


### Class: `component`

Base class for authoring logic and data in the SceneGraph. Using components you
can author re-usable building blocks of logic and data which can then be added to
entities in the scene.

Components are a very low level building block which can be used in many ways.
For example:
* Exposing engine level concepts like mesh or sound
* Adding gameplay capabilities like damage or interaction
* Storing an inventory for a character in the game

As components are generic there is no specific way that they must be used.
It is up to the needs of your experience if you use one big game component
or if you break up logic into many small components.

Classes deriving from component must also specify `<final_super>` to be added
to entities. This ensures the class will always derive directly from `component`.
Further subclassing of the initial derived component is allowed and does not require
specifying `<final_super>` on the derived classes.

Only one instance of a component from each subclass group can be added to an entity
at a time. For example, given this group of components, only one light_component can
exist on a single entity. To create multiple lights you should use multiple entities.

light_component             := class<final_super>(component){}
capsule_light_component     := class<final>(light_component){}
directional_light_component := class<final>(light_component){}
spot_light_component        := class<final>(light_component){}
sphere_light_component      := class<final>(light_component){}
rect_light_component        := class<final>(light_component){}

Component Lifetime

Components move through a series of lifetime functions as they are added
to entities, added to the scene, and begin running in the simulation. Components
should override these methods to perform setup and run their simulation.

As a component shuts down it will then move through shutdown version of these
functions, giving users the opportunity to clean up any retained state on the
component before it is disposed
.
Lifetime Methods:
OnAddedToScene
OnBeginSimulation -> OnSimulate<suspends>
OnEndSimulation
OnRemovingFromScene

**Functions:**

- **`OnAddedToScene()`**: `void`
  > Called when the component is added to the scene by parenting it under the simulation entity or another entity already in the scene.
  > * Querying for components in the scene is valid after this phase completes.

- **`OnBeginSimulation()`**: `void`
  > Called when the component begins simulating within the scene.
  > * Use this to set up TickEvent callbacks or other setup that must be guaranteed to complete immediately.
  > * `OnAddedToScene` is guaranteed to run before `OnBeginSimulation`.

- **`OnSimulate()`**: `void`
  > Called when the component begins simulating within the scene.
  > * Use this to add asynchronous/suspends update logic for a component.
  > * `OnBeginSimulation` is guaranteed to run before `OnSimulate`.
  > * `OnSimulate` will be cancelled before `OnEndSimulation`

- **`OnEndSimulation()`**: `void`
  > Called when the component ends simulation within the scene.
  > * Simulation ends on a component when the experience resets, the parent entity is removed from the scene.
  > * Cached TickEvents cancelables should be canceled in `OnEndSimulation`.
  > * `OnSimulate` task will be canceled before `OnEndSimulation` is called.
  > * `OnEndSimulation` is only called on components that have already had `OnBeginSimulation` called.

- **`OnRemovingFromScene()`**: `void`
  > Called when the component is about to be removed from the scene.
  > * Components are removed from a scene when the parent entity is removed from the scene.
  > * `OnRemovingFromScene` is only called on components that have already had `OnAddedToScene` called.

- **`RemoveFromEntity()`**: `void`
  > Removes the component from the entity.
  > * Removed components are removed from the scene and can only be added back to the same entity.
  > * Flows through `OnEndSimulation`-> `OnRemovingFromScene`.

- **`IsInScene()`**
  > Succeeds if the component is currently in the scene.
  > * After `OnAddedToScene` is called this call succeeds.
  > * After `OnRemovingFromScene` is called this call fails.

- **`IsSimulating()`**
  > Succeeds if the component is currently simulating.
  > * After `OnBeginSimulation` is called this call succeeds.
  > * After `OnEndSimulation` is called this call fails.


### Class: `entity`

Entities are the base object in the SceneGraph.
* Objects in experiences are constructed of one or more entities.
* Entities are hierarchical. You can query your parent using `GetParent` and add child entities using `AddEntities`.
* Behavior is added to entities through `component`s. You can add new components using `AddComponents`.
* The structure and content of entities is dynamic and be changed at any time through your experience
.
Deriving from entity

In the SceneGraph system a class that derives from `entity` is also known as a prefab. Prefabs are useful when you
want to spawn/re-use a collection of entities and components many times within your game. Primarily prefabs are
authored through the editor, with their Verse classes generated as part of the build into the projects
Assets.digest.verse file.

While you can create base prefabs for common game object types like a vehicle or character, we highly recommended
that you do not add code directly to the entity class, and instead keep logic in components. Keeping logic and data in
components allows you to restructure your prefabs throughout production of your experience, without needing to massively
refactor your class structure.

**Functions:**

- **`GetParent()`**
  > Returns the parent entity of this entity.
  > * The parent entity controls the lifetime of its child entities and components. When an entity
  > is removed from the scene, all its child entities and components will be removed as well.
  > * Method fails if there is currently no parent entity.

- **`RemoveFromParent()`**: `void`
  > Removes this entity from its parent. This is used to remove entities from the scene.
  > * Components on this entity and its children will run through `OnEndSimulation` -> `OnRemovingFromScene`.
  > * Entity can be added back later by using `NewParent.AddEntities`.

- **`AddEntities(NewChildEntities:[]entity)`**: `void`
  > Adds the provided entities as children of this entity.
  > * If child entity already has a parent, removes the entity from its current parent and adds it to the new one.
  > * Added child entities will move through their lifetime methods until they match the state of the new parent.

- **`GetEntities()`**: `[]entity`
  > Returns the child entities belonging to this entity which are accessible from the calling context.
  > * This method only gets the direct entity children. To query multiple levels down the entity structure use
  > the Find* query methods instead.

- **`GetComponent(component_type:castable_subtype(component)`**
  > Succeeds and returns the child component of type `component_type` if it exists and is accessible from the calling context.
  > Note: When called during the AddedToScene or BeginSimulation phase, it will make sure the returned component has achieved the corresponding phase.
  > Fails if no component of `component_type` exists or can be accessed.

- **`GetComponents()`**: `[]component`
  > Returns the child components belonging to this entity which are accessible from the calling context.

- **`AddComponents(Components:[]component)`**: `void`
  > Adds the provided components to the entity.
  > * If a component is not allowed to be added to this entity it is skipped.
  > Note: When called during the AddedToScene or BeginSimulation phase, it will make sure the added component has achieved the corresponding phase.
  > * Components are added following these rules:
  > 1. All components are added to the entity child list.
  > 2. All components have `OnAddedToScene` called (if this entity is in the scene).
  > 3. All components have `OnBeginSimulation` called (if this entity is simulating).


### Class: `entity_prefab`

Reference type to editor defined prefab. Only generated digest code should reference this type.


### Class: `origin`

Interface to provide alternative origin to an entity which is defaulted to its parent. See `transform_component`

**Functions:**

- **`GetTransform()`**


### Class: `entity_origin`
Inherits from: `origin`

class to provide alternative origin to the 'transform_component' as an entity

**Functions:**

- **`GetTransform()`**


### Class: `tick_events`

Describes discrete phases of a frame update. Subscribe to members of the tick_events object to run code before or after the physics system has updated your object, allowing you to affect or react to these updates.


### Class: `transform_component`
Inherits from: `component`

Stores the transforms for an entity, which are used to position the entity.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Origin` | `?origin` | alternate origin than the default parent entity |


### Class: `execution_listenable`
Inherits from: `listenable(float)`

Users to subscribe to, or await on, a DeltaTime based callback from one of the phases in a component's `TickEvents` object.'

IMPORTANT: You must keep a pointer on your component to the returned `cancelable`. Otherwise the GC will eventually clean up your subscription and your callback will stop being invoked.

**Functions:**

- **`Await()`**: `float`
  > Suspends the current task until resumed by a matching call to `signalable.Signal`. Returns the event `payload`.

- **`Subscribe(Callback:type {_(:float)`**: `void`
  > Subscribe a callback function to this TickEvent phase. The input parameter to your function (DeltaTime) is the time that has passed between the last update and the current update.


## Module: `Presentation`


## Module: `Simulation`


### Module: `Tags`

Module import path: /Verse.org/Simulation/Tags


#### Class: `tag`

A single gameplay tag, which represents a hierarchical name of the form x.y that is registered in the GameplayTagsManager You can filter the gameplay tags displayed in the editor.


#### Class: `tag_view`

A queryable collection of gameplay tags.

**Functions:**

- **`Has(TagToCheck:tag)`**
  > Determine if TagToCheck is present in this container, also checking against parent tags {"A.1"}.Has("A") will return True, {"A"}.Has("A.1") will return False If TagToCheck is not Valid it will always return False.

- **`HasAny(InTags:[]tag)`**
  > Checks if this container contains ANY of the tags in the specified container, also checks against parent tags {"A.1"}.HasAny({"A","B"}) will return True, {"A"}.HasAny({"A.1","B"}) will return False If InTags is empty/invalid it will always return False.

- **`HasAll(InTags:[]tag)`**
  > Checks if this container contains ALL of the tags in the specified container, also checks against parent tags {"A.1","B.1"}.HasAll({"A","B"}) will return True, {"A","B"}.HasAll({"A.1","B.1"}) will return False If InTags is empty/invalid it will always return True, because there were no failed checks.


#### Enum: `tag_search_sort_type`

- `Unsorted`
- `Sorted`


#### Class: `tag_search_criteria`

Advanced tag search criteria


### Class: `editable`
Inherits from: `attribute`


### Class: `editable_text_box`
Inherits from: `editable`


### Class: `editable_container`
Inherits from: `editable`


### Class: `session`

Type for which there is a single instance per round.  Use `GetSession` to get the current round's `session` instance. May be used with `weak_map` to implement global variables.
Note: may be changed in a future release to a single instance per game. Round-local behavior should not be relied upon.


### Enum: `session_environment`

Specifies what type of environment the current session is in.

- `Edit`: The current session is in an Edit environment for an experience, such as a session started within UEFN.
- `Private`: The current session is in a Private environment for an experience, such as a playtest.
- `Live`: The current session is in a Live environment for an experience.


### Class: `team`


### Class: `agent`
Inherits from: `entity`


### Class: `localizable_agent`
Inherits from: `localizable_value`


### Class: `player`
Inherits from: `agent`

**Functions:**

- **`IsActive()`**
  > Succeeds when this `player` may be used as a module-scoped `var` `weak_map` key. This coincides with the corresponding player having joined the game and not yet left. Using a `player` as a module-scope `var` `weak_map` key when this method fails results in a runtime error.


## Module: `Assets`

Module import path: /Verse.org/Assets


### Class: `animation_sequence`


### Class: `material`


### Class: `particle_system`


### Class: `mesh`


### Class: `sound_wave`


### Class: `texture`


### Class: `input_mapping`


### Class: `has_icon`

Interface that provides an icon.


## Module: `Verse`


### Class: `cancelable`

Implemented by classes that allow users to cancel an operation. For example, calling `subscribable.Subscribe` with a callback returns a `cancelable` object. Calling `Cancel` on the return object unsubscribes the callback.

**Functions:**

- **`Cancel()`**: `void`
  > Prevents any current or future work from completing.


### Class: `diagnostic`

An opaque diagnostic message that only shows up in diagnostic logs. The format of the diagnostic may change at any time without warning and may not be inspected by Verse code.


### Class: `disposable`

Implemented by classes whose instances have limited lifetimes.

**Functions:**

- **`Dispose()`**: `void`
  > Cleans up this object.


### Class: `enableable`

Implemented by classes whose instances can be enabled and disabled.

**Functions:**

- **`Enable()`**: `void`
  > Enable this object.

- **`Disable()`**: `void`
  > Disable this object.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it’s disabled.


### Class: `invalidatable`
Inherits from: `disposable`

Implemented by classes whose instances can become invalid at runtime.

**Functions:**

- **`IsValid()`**
  > Succeeds if this object is still valid.


### Class: `locale`

Used for message localization.


### Class: `message`

A localizable text message.


### Class: `localizable_value`


### Class: `localizable_string`
Inherits from: `localizable_value`


### Class: `localizable_int`
Inherits from: `localizable_value`


### Class: `localizable_float`
Inherits from: `localizable_value`


### Class: `localizable_message`
Inherits from: `localizable_value`


### Class: `showable`

Implemented by classes whose instances can change visibility to be shown or hidden.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Show` | `logic` | Set this value to hide or show the class. |


## Module: `Colors`

Module import path: /Verse.org/Colors


### Class: `color`

Represents colors as RGB triples in the ACES 2065-1 color space.
Component values are linear (i.e. `*gamma* = 1.0`).


### Module: `NamedColors`

Module import path: /Verse.org/Colors/NamedColors
Color presets from CSS Color Module 3 Extended color keywords.


### Class: `color_alpha`

Represents colors as RGB triples in the ACES 2065-1 color space with an additional alpha channel A.
This reasons about the `Color` and alpha (`A`) as separate concepts instead of as a single concept.
All values are stored strictly as unopinionated floats but, when interpreted as a color with alpha,
ranges for `A` are `0.0` (transparent) to `1.0` (opaque). Color values are not premultiplied.
Component values are linear (i.e. `*gamma* = 1.0`).


## Module: `SpatialMath`

Module import path: /Verse.org/SpatialMath


### Class: `rotation`


### Class: `transform`

A combination of scale, rotation, and translation, applied in that order.


### Class: `vector3`

3-dimensional vector with `float` components.


## Module: `Random`

Module import path: /Verse.org/Random


## Module: `Native`

Module import path: /Verse.org/Native


### Class: `import_as_attribute`
Inherits from: `attribute`


## Module: `Concurrency`

Module import path: /Verse.org/Concurrency


---
# Source: UnrealEngine.digest.verse

## Module: `Itemization`


## Module: `BasicShapes`

Module import path: /UnrealEngine.com/BasicShapes


### Class: `cube`
Inherits from: `mesh_component`


### Class: `sphere`
Inherits from: `mesh_component`


### Class: `plane`
Inherits from: `mesh_component`


### Class: `cone`
Inherits from: `mesh_component`


### Class: `cylinder`
Inherits from: `mesh_component`


## Module: `WebAPI`


### Class: `client_id`

Usage:
Licensed users create a derived version of `client_id` in their module.
The Verse class path for your derived `client_id` is then used as the 
configuration key in your backend service to map to your endpoint.

WARNING: do not make your derived `client_id` class public. This object
type is your private key to your backend.

Example:
my_client_id<internal> := class<final><computes>(client_id)
MyClient<internal> := MakeClient(my_client_id)


### Class: `client`

**Functions:**

- **`Get(Path:string)`**: `response`


### Class: `response`


### Class: `body_response`
Inherits from: `response`

**Functions:**

- **`GetBody()`**: `string`


## Module: `JSON`


### Class: `value`

**Functions:**

- **`AsObject()`**
  > Retrieve an object value or fail if value is not a json object

- **`AsArray()`**
  > Retrieve an array value or fail if value is not a json array

- **`AsInt()`**
  > Retrieve an integer value or fail if value is not a json number

- **`AsFloat()`**
  > Retrieve a float value or fail if value is not a json number

- **`AsString()`**
  > Retrieve an object value or fail if value is not a string

- **`AsNull()`**
  > Retrieve an object value or fail if value is not null


## Module: `Temporary`


### Module: `UI`

Module import path: /UnrealEngine.com/Temporary/UI


#### Class: `player_ui`

The main interface for adding and removing `widget`s to a player's UI.

**Functions:**

- **`AddWidget(Widget:widget)`**: `void`
  > Adds `Widget` to this `player_ui` using default `player_ui_slot` configuration options.

- **`AddWidget(Widget:widget, Slot:player_ui_slot)`**: `void`
  > Adds `Widget` to this `player_ui` using `Slot` for configuration options.

- **`RemoveWidget(Widget:widget)`**: `void`
  > Removes `Widget` from this `player_ui`.

- **`SetFocus(Widget:widget)`**: `void`
  > Sets the user's focus on this `Widget`. The target `Widget`must be focusable, otherwise this has no effect.
  > If `SetFocus` is called before `AddWidget`, the `widget` will be focused after `AddWidget` is called, 
  > unless a SetFocus is called on a different `widget` by the time `AddWidget` is called.


#### Class: `widget`

Base class for all UI elements drawn on the `player`'s screen.

**Functions:**

- **`SetVisibility(InVisibility:widget_visibility)`**: `void`
  > Shows or hides the `widget` without removing itself from the containing `player_ui`.
  > See `widget_visibility` for details.

- **`GetVisibility()`**: `widget_visibility`
  > Returns the current `widget_visibility` state.

- **`SetEnabled(InIsEnabled:logic)`**: `void`
  > Enables or disables whether the `player` can interact with this `widget`.

- **`IsEnabled()`**: `logic`
  > `true` if this `widget` can be modified interactively by the player.

- **`GetParentWidget()`**
  > Returns the `widget`'s parent `widget`.
  > Fails if no parent exists, such as if this `widget` is not in the `player_ui` or is itself the root `widget`.

- **`GetRootWidget()`**
  > Returns the `widget` that added this `widget` to the `player_ui`. The root `widget` will return itself.
  > Fails if this `widget` is not in the `player_ui`.


#### Class: `player_ui_slot`

`widget` creation configuration options.


#### Enum: `ui_input_mode`

`widget` input consumption mode.

- `None`: `widget` does not consume any input.
- `All`: `widget` consumes all inputs


#### Class: `widget_message`

Parameters for `event`s signalled by a `widget`.


#### Enum: `widget_visibility`

Used by `widget.SetVisibility` determine how a `widget` is shown in the user interface.

- `Visible`: The `widget` is visible and occupies layout space.
- `Collapsed`: The `widget` is invisible and does not occupy layout space.
- `Hidden`: The `widget` is invisible and occupies layout space.


#### Enum: `orientation`

Used by`widget` orientation modes.

- `Horizontal`: Orient `widget`s from left to right.
- `Vertical`: Orient `widget`s from top to bottom.


#### Enum: `horizontal_alignment`

`widget` horizontal alignment mode.

- `Center`: Center `widget` horizontally within the slot.
- `Left`: Align `widget` to the left of the slot.
- `Right`: Align `widget` to the right of the slot.
- `Fill`: `widget` fills the slot horizontally.


#### Enum: `vertical_alignment`

`widget` vertical alignment mode.

- `Center`: Center `widget` vertically within the slot.
- `Top`: Align `widget` to the top of the slot.
- `Bottom`: Align `widget` to the bottom of the slot.
- `Fill`: `widget` fills the slot vertically.


#### Class: `anchors`

The anchors of a `widget` determine its the position and sizing relative to its parent.
`anchor`s range from `(0.0, 0.0)` (left, top) to `(1.0, 1.0)` (right, bottom).


#### Class: `margin`

Specifies the gap outside each edge separating a `widget` from its neighbors.
Distance is measured in units where `1.0` unit is the width of a pixel at 1080p resolution.


#### Class: `button`
Inherits from: `widget`

Button is a container of a single child widget slot and fires the OnClick event when the button is clicked.

**Functions:**

- **`SetWidget(InSlot:button_slot)`**: `void`
  > Sets the child widget slot.

- **`OnClick()`**: `listenable`
  > Subscribable event that fires when the button is clicked.


#### Class: `button_slot`

Slot for button widget.


#### Class: `canvas`
Inherits from: `widget`

Canvas is a container widget that allows for arbitrary positioning of widgets in the canvas' slots.

**Functions:**

- **`AddWidget(Slot:canvas_slot)`**: `void`
  > Adds a new child slot to the canvas.

- **`RemoveWidget(Widget:widget)`**: `void`
  > Removes a slot containing the given widget.


#### Class: `canvas_slot`

Slot for a canvas widget.


#### Class: `color_block`
Inherits from: `widget`

A solid color widget.

**Functions:**

- **`SetColor(InColor:color)`**: `void`
  > Sets the widget's color.

- **`GetColor()`**: `color`
  > Gets the widget's color.

- **`SetOpacity(InOpacity:type {_X:float where 0.000000 <= _X, _X <= 1.000000})`**: `void`
  > Sets the widgets's opacity.

- **`GetOpacity()`**: `type`
  > Gets the widget's opacity.

- **`SetDesiredSize(InDesiredSize:vector2)`**: `void`
  > Sets the size this widget desired to be displayed in.

- **`GetDesiredSize()`**: `vector2`
  > Gets the size this widget desired to be displayed in.


#### Enum: `image_tiling`

Tiling options values

- `Stretch`: Stretch the image to fit the available space.
- `Repeat`: Repeat/Wrap the image to fill the available space.


#### Class: `texture_block`
Inherits from: `widget`

A widget to display a texture.

**Functions:**

- **`SetImage(InImage:texture)`**: `void`
  > Sets the image to render.

- **`GetImage()`**: `texture`
  > Gets the image to render.

- **`SetTint(InColor:color)`**: `void`
  > Sets the tint applied to the image.

- **`GetTint()`**: `color`
  > Gets the tint applied to the image.

- **`SetDesiredSize(InDesiredSize:vector2)`**: `void`
  > Sets the size this widget desired to be displayed in.

- **`GetDesiredSize()`**: `vector2`
  > Gets the size this widget desired to be displayed in.

- **`SetTiling(InHorizontalTiling:image_tiling, InVerticalTiling:image_tiling)`**: `void`
  > Sets the tiling option when the image is smaller than the allocated size.

- **`GetTiling()`**: `tuple`
  > Gets the tiling option.


#### Class: `material_block`
Inherits from: `widget`

A widget to display a material.

**Functions:**

- **`SetImage(InImage:material)`**: `void`
  > Sets the image to render.

- **`GetImage()`**: `material`
  > Gets the image to render.

- **`SetTint(InColor:color)`**: `void`
  > Sets the tint applied to the image.

- **`GetTint()`**: `color`
  > Gets the tint applied to the image.

- **`SetDesiredSize(InDesiredSize:vector2)`**: `void`
  > Sets the size this widget desired to be displayed in.

- **`GetDesiredSize()`**: `vector2`
  > Gets the size this widget desired to be displayed in.


#### Class: `overlay`
Inherits from: `widget`

Overlay is a container consisting of widgets stacked on top of each other.

**Functions:**

- **`AddWidget(Slot:overlay_slot)`**: `void`
  > Add a new child slot to the overlay. Slots are added at the end.

- **`RemoveWidget(Widget:widget)`**: `void`
  > Removes a slot containing the given widget


#### Class: `overlay_slot`

Slot for an overlay widget


#### Class: `stack_box`
Inherits from: `widget`

Stack box is a container of a list of widgets stacked either vertically or horizontally.

**Functions:**

- **`AddWidget(Slot:stack_box_slot)`**: `void`
  > Add a new child slot to the stack box. Slots are added at the end.

- **`RemoveWidget(Widget:widget)`**: `void`
  > Removes a slot containing the given widget


#### Class: `stack_box_slot`

Slot for a stack_box widget


#### Enum: `text_justification`

Text justification values:
Left: Justify the text logically to the left based on current culture.
Center: Justify the text in the center.
Right: Justify the text logically to the right based on current culture.
The Left and Right value will flip when the local culture is right-to-left.

- `Left`
- `Center`
- `Right`
- `InvariantLeft`
- `InvariantRight`


#### Enum: `text_overflow_policy`

Text overflow policy values:
Clip: Overflowing text will be clipped.
Ellipsis: Overflowing text will be replaced with an ellipsis.

- `Clip`
- `Ellipsis`


#### Class: `text_base`
Inherits from: `widget`

Base widget for text widget.

**Functions:**

- **`SetText(InText:message)`**: `void`
  > Sets the text displayed in the widget.

- **`GetText()`**: `string`
  > Gets the text currently in the widget.

- **`SetJustification(InJustification:text_justification)`**: `void`
  > Sets the text justification in the widget.

- **`GetJustification()`**: `text_justification`
  > Gets the text justification in the widget.

- **`SetOverflowPolicy(InOverflowPolicy:text_overflow_policy)`**: `void`
  > Sets the policy that determine what happens when the text is longer than its allowed length.

- **`GetOverflowPolicy()`**: `text_overflow_policy`
  > Gets the policy that determine what happens when the text is longer than its allowed length.

- **`SetTextColor(InColor:color)`**: `void`
  > Sets the color of the displayed text.

- **`GetTextColor()`**: `color`
  > Gets the color of the displayed text.

- **`SetTextSize(InSize:float)`**: `void`
  > Sets the size of the displayed text.

- **`GetTextSize()`**: `float`
  > Gets the size of the displayed text.

- **`SetTextOpacity(InOpacity:type {_X:float where 0.000000 <= _X, _X <= 1.000000})`**: `void`
  > Sets the opacity of the displayed text.

- **`GetTextOpacity()`**: `type`
  > Gets the opacity of the displayed text.


### Module: `Curves`

Module import path: /UnrealEngine.com/Temporary/Curves


#### Class: `editable_curve`

**Functions:**

- **`Evaluate(Time:float)`**: `float`
  > Evaluates this float curve at the specified time and returns the result as a float


### Module: `Diagnostics`

Module import path: /UnrealEngine.com/Temporary/Diagnostics


#### Enum: `debug_draw_duration_policy`

Enumerated presets for policies describing a desired draw duration.

- `SingleFrame`
- `FiniteDuration`
- `Persistent`


#### Class: `debug_draw_channel`

debug_draw_channel is the base class used to define debug draw channels.


#### Class: `debug_draw`

debug draw class to draw debug shapes on screen.

**Functions:**

- **`ShowChannel()`**: `void`
  > Show Debug Draw for the channel for all users.

- **`HideChannel()`**: `void`
  > Hide Debug Draw for the channel for all users.

- **`ClearChannel()`**: `void`
  > Clears all debug draw for the channel.

- **`Clear()`**: `void`
  > Clears all debug draw from this debug_draw instance.

- **`DrawSphere(Center:(/Verse.org/SpatialMath:)`**
  > Draws a sphere at the named location, and using the provided draw parameters.

- **`DrawSphere(Center:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws a sphere at the named location, and using the provided draw parameters.

- **`DrawBox(Center:(/Verse.org/SpatialMath:)`**
  > Draws a box at the named location, and using the provided draw parameters

- **`DrawBox(Center:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws a box at the named location, and using the provided draw parameters

- **`DrawCapsule(Center:(/Verse.org/SpatialMath:)`**
  > Draws a capsule at the named location, and using the provided draw parameters.

- **`DrawCapsule(Center:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws a capsule at the named location, and using the provided draw parameters.

- **`DrawCone(Origin:(/Verse.org/SpatialMath:)`**
  > Draws a cone at the named location, and using the provided draw parameters.

- **`DrawCone(Origin:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws a cone at the named location, and using the provided draw parameters.

- **`DrawCylinder(Start:(/Verse.org/SpatialMath:)`**
  > Draws a cylinder at the named location, and using the provided draw parameters.

- **`DrawCylinder(Start:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws a cylinder at the named location, and using the provided draw parameters.

- **`DrawLine(Start:(/Verse.org/SpatialMath:)`**
  > Draws a line from Start to End locations, and using the provided draw parameters.

- **`DrawLine(Start:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws a line from Start to End locations, and using the provided draw parameters.

- **`DrawPoint(Position:(/Verse.org/SpatialMath:)`**
  > Draws a point at the named location, and using the provided draw parameters.

- **`DrawPoint(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws a point at the named location, and using the provided draw parameters.

- **`DrawArrow(Start:(/Verse.org/SpatialMath:)`**
  > Draws an arrow pointing from Start to End locations, and using the provided draw parameters.

- **`DrawArrow(Start:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Draws an arrow pointing from Start to End locations, and using the provided draw parameters.


#### Enum: `log_level`

log levels available for various log commands

- `Debug`
- `Verbose`
- `Normal`
- `Warning`
- `Error`


#### Class: `log_channel`

log_channel is the base class used to define log channels. When printing a message to a log, the log channel class name will be prefixed to the output message.


#### Class: `log`

log class to send messages to the default log

**Functions:**

- **`PrintCallStack(?Level:log_level = external {})`**: `void`
  > Prints the current script call stack using the given log level


### Class: `vector2`

2-dimensional vector with `float` components.


### Class: `vector2i`

2-dimensional vector with `int` components.


## Module: `ControlInput`

Module import path: /UnrealEngine.com/ControlInput


### Class: `player_input`

This is the main manager class for input-related settings and functions for a player.

**Functions:**

- **`AddInputMapping(InputMapping:input_mapping)`**: `void`

- **`RemoveInputMapping(InputMapping:input_mapping)`**: `void`

- **`GetInputEvents(ActionToBind:input_action(t)`**


---
# Source: Fortnite.digest.verse

## Module: `Input`

Module import path: /Fortnite.com/Input


### Module: `Character`

Module import path: /Fortnite.com/Input/Character


## Module: `Devices`


### Class: `vfx_spawner_device`
Inherits from: `creative_device_base`

Used to place visual effects around your island. You can use these effects to enhance the overall theme and experience of your game.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Restart()`**: `void`
  > Restarts the VFX. Triggers the VFX if it's Burst VFX.


### Class: `progress_based_mesh_device`
Inherits from: `creative_device_base`

This device is used to associate changes in progression with a mesh transition. As the device's progression changes, it will transition between a set of defined meshes.
The ThresholdMesh field can be found under the 'Visuals' category on an instance of a progress_based_mesh_device in Unreal Editor Fortnite.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `ProgressTarget` | `float` | This value maps to the 'ProgressTarget' user option. The target Progress goal of this value. Setting this value will clamp it between 0 and 100. If 'ProgressTarget' is set to a value lower than 'CurrentProgress', 'CurrentProgress' will be clamped to 'ProgressTarget', and fire any threshold related events. |
| `CurrentProgress` | `float` | The current progress this device has made towards its ProgressTarget. This value will be clamped between 0 and Progress Target. Modifying this value will cause changes Mesh Changes corresponding to your defined ThresholdMeshes. |
| `ProgressState` | `progress_device_state` | The current state of this device. |
| `ProgressRate` | `float` | This value maps to the 'ProgressRate' user option. When this device is in the Progress state, 'CurrentProgress' will be increased by this value per second until it reaches the 'ProgressTarget'. Utilizing this value is not required, as 'CurrentProgress' can also be modified directly. |
| `RegressRate` | `float` | This value maps to the 'RegressRate' user option. When this device is in the Regress state, 'CurrentProgress' will be decreased by this value per second until it reaches the 0. Utilizing this value is not required, as 'CurrentProgress' can also be modified directly. |


### Class: `vote_group_device`
Inherits from: `creative_device_base`

Represents a poll.
For example, in a poll “What to have for lunch?” the group represents the question and contains the possible answers.
Owns the overall state of the poll and keeps track of available options.
A group can have multiple options, connected via an internal ID. 

**Functions:**

- **`BeginVote()`**: `void`
  > Allows votes to be cast for this group’s options, and starts a timer if applicable.

- **`EndVote()`**: `void`
  > Prevents any more votes from being cast and picks a winner based on vote count.

- **`GetVotingOptions()`**: `[]vote_option_interface`
  > Get the list of options currently in this voting group.

- **`GetTimeLimit()`**: `float`
  > The amount of time this poll is available before ending, in seconds.
  > If set to zero, the poll will not be ended by a time limit.

- **`GetPollQuestion()`**: `message`
  > The display text for this poll.
  > For example the string “What to have for lunch?”

- **`GetMaxVotesPerPlayer()`**: `int`
  > The total number of times each player can vote in this poll.
  > If zero or less, players cannot vote.


### Class: `vote_option_interface`

Represents an individual choice in a poll.
For example, in a poll “What to have for lunch?” an option might be “Tacos”
Tracks how many times each agent has voted for this option.
An option is associated with only one group device (or “poll”) via an internal ID.

**Functions:**

- **`CastVote(Agent:agent)`**
  > Attempts to cast a vote for ‘Agent’
  > If the voting agent has votes remaining and the voting group has started a vote, the vote will be cast successfully.
  > Fails if Agent does not have votes remaining or voting group has not started.

- **`GetVoteCount()`**: `int`
  > Returns the total votes cast for this option.

- **`GetVoteGroup()`**: `?vote_group_device`
  > Returns the group device this option corresponds to, if any.
  > Fails if the option is not in a group, or there is no corresponding group device with the same ID.

- **`HasAgentVoted(Agent:agent)`**
  > Succeeds if `Agent` has voted for this option, fails if not.

- **`GetOptionDescription()`**: `message`
  > The string to display to the user when choosing which option to select.


### Class: `vote_option_device`
Inherits from: `vote_option_interface, creative_device_base`

**Functions:**

- **`CastVote(Agent:agent)`**

- **`GetVoteCount()`**: `int`

- **`GetVoteGroup()`**: `?vote_group_device`

- **`HasAgentVoted(Agent:agent)`**

- **`GetOptionDescription()`**: `message`


### Class: `bank_vault_interface`
Inherits from: `enableable`

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `RequireThermite` | `logic` | Whether the player needs thermite when interacting with the door to start the vault opening sequence. |
| `WeakpointDamagePerSecond` | `float` | Damage dealt to the active weakpoint each second. Negative numbers heal the weakpoint. Weakpoints can only be damaged while the vault sequence is active. |
| `WeakpointTakesExternalDamage` | `logic` | Whether the weakpoint takes damage from weapons and items while vault sequence is active. |

**Functions:**

- **`ForceOpen()`**: `void`
  > Destroys the remaining weakpoints and opens the vault door. Requires the device to be enabled.

- **`StartSequence()`**: `void`
  > Begin the sequence of events to open the vault door without thermite, or unpauses the sequence if it was paused. Requires the device to be enabled. Weakpoints can only be damaged while the vault sequence is active.

- **`PauseSequence()`**: `void`
  > Disable the weakpoint vulnerability and freeze the progress of each one. Weakpoints can only be damaged while the vault sequence is active.

- **`Reset()`**: `void`
  > Restores vault to default state, deactivates the device, and heals all weakpoints to max health. Requires the device to be enabled.

- **`IsSequenceActive()`**
  > Whether the vault sequence is currently active and not paused.

- **`DestroyActiveWeakpoint()`**: `void`
  > Destroy the active weakpoint. Requires the device to be enabled. Must have active weakpoint.

- **`RestoreActiveWeakpoint()`**: `void`
  > Restores the active weakpoint to full health. Requires the device to be enabled. Must have active weakpoint.

- **`GetActiveWeakpointIndex()`**
  > Gets the active weakpoint's index starting at `0`, regardless of device's enabled state. Returns false if there is no active weakpoint, such as when the sequence is not active or directly after a weakpoint is destroyed.

- **`GetWeakpointCount()`**: `int`
  > Gets the total number of weakpoints.

- **`GetActiveWeakpointHealth()`**
  > Get active weakpoint's health. If there is no active weakpoint, returns false.

- **`SetActiveWeakpointHealth(newHealth:float)`**: `void`
  > Set active weakpoint's health. Setting it to `0.0` or false will destroy the weakpoint. Clamps to maximum of WeakpointMaxHealth.


### Class: `animated_mesh_device`
Inherits from: `creative_device_base`

Used to select, spawn, and configure a skeletal mesh to play a specific animation.

**Functions:**

- **`Play()`**: `void`
  > Starts or resumes playback of the animation.

- **`Pause()`**: `void`
  > Pauses playback of the animation.

- **`PlayReverse()`**: `void`
  > Starts or resumes reverse playback of the animation.


### Class: `automated_turret_device`
Inherits from: `creative_device_base, healthful, healable`

Used to create a customizable turret that can search for nearby targets.

**Functions:**

- **`GetHealth()`**: `float`

- **`SetHealth(Health:float)`**: `void`

- **`GetMaxHealth()`**: `float`

- **`SetMaxHealth(MaxHealth:float)`**: `void`

- **`Heal(Amount:float)`**: `void`

- **`Heal(Args:healing_args)`**: `void`

- **`HealedEvent()`**: `listenable`

- **`Enable()`**: `void`
  > Enables the turret to rotate, target, and track.

- **`Disable()`**: `void`
  > Disables the turret, causing it to close and ignore its activation radius.

- **`UseDefaultTeam()`**: `void`
  > Set the turret to the Default Team.
  > * Only usable if `Possible Targets` is not set to `Everyone`.

- **`UseTeamWildlifeAndCreatures()`**: `void`
  > Set the turret to the Wildlife & Creatures team.
  > * Only usable if `Possible Targets` is not set to `Everyone`.

- **`GetTarget()`**: `?agent`
  > Returns the `agent` currently targeted by the device.

- **`SetTarget(Agent:agent)`**: `void`
  > Set the supplied `Agent` as the turret's target.
  > * The target will only change if `Agent` is within the activation radius, has direct line-of-sight to the turret,
  > is on a targetable team as determined by `Possible Targets`, and is not Down But Not Out.

- **`ClearTarget()`**: `void`
  > Clears the turret's current target and returns the turret to searching for targets.
  > * If the current target is still in range, it'll likely be the best target, and will be reacquired.
  > * Combine with disabled targeting for best results.

- **`SetDamage(Damage:float)`**: `void`
  > Sets the amount of damage the turret will do per shot to targets to `Damage`.

- **`SetActivationRange(Range:float)`**: `void`
  > Sets the range in meters at which the turret will activate to `Range`.
  > This is clamped between `2.0` and `100.0` meters.

- **`SetTargetRange(Range:float)`**: `void`
  > Sets the range in meters at which the turret will target to `Range`.
  > This is clamped between `2.0` and `100.0` meters. Setting it lower than 2m will disable Targeting.


### Class: `carryable_spawner_device`
Inherits from: `creative_device_base, enableable`

Used to spawn a carryable object into the experience.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `InitialSpawnVelocity` | `float` | Maps to the device option for *Initial Spawn Velocity*. The velocity (in meters per second) applied to the carryable when it first spawns. |
| `InitialSpawnAngle` | `float` | Maps to the device option for *Initial Spawn Angle*. The angle (in degrees) of the cone from which the carryable will be randomly tossed when it first spawns. |
| `CanTakeDamage` | `logic` | Maps to the device option for *Takes Damage*. Whether or not the carryable takes damage / can be destroyed. |
| `StartingHealth` | `float` | Maps to the device option for *Starting Health*. Describes how much health the carryable spawns with. |
| `ImpactDamage` | `float` | Maps to the device option for *Impact Character Damage*. Describes how much damage is done to characters hit by the carryable. This value is scaled by the impact magnitude to calculate the applied damage. |
| `ImpactEnvironmentalDamage` | `float` | Maps to the device option for *Impact Environmental Damage*. Describes how much damage is done to world objects hit by the carryable. This value is scaled by the impact magnitude to calculate the applied damage. |
| `ExplosionDamage` | `float` | Maps to the device option for *Explosion Character Damage*. Describes how much damage is done to characters caught in the carryable explosion. |
| `ExplosionEnvironmentalDamage` | `float` | Maps to the device option for *Explosion Environmental Damage*. Describes how much damage is done to world objects caught in the carryable explosion. |
| `ExplosionRadius` | `float` | Maps to the device option for *Explosion Radius*. Describes the radius (in meters) of the carryable explosion. |
| `ExplosionImpulse` | `float` | Maps to the device option for *Explosion Impulse*. Describes the strength of the knockback impulse applied by the carryable explosion. |

**Functions:**

- **`Spawn()`**: `void`
  > Spawn the carryable from the device if it doesn't currently exist.

- **`Despawn()`**: `void`
  > Despawn the carryable, if it exists.

- **`IsSpawned()`**
  > Fails if the carryable does not exist in-world.

- **`Explode()`**: `void`
  > Explode the carryable, if it exists.

- **`Explode(Agent:agent)`**: `void`
  > Explode the carryable, if it exists.
  > Assigns the provided `agent` as the explosion instigator.

- **`ForcePlayerToCarry(Player:player)`**: `void`
  > Forces the carryable to be carried by the provided `player`, teleporting it into their hands.
  > If not in a viable state to carry the item (such as in a vehicle), or if the `player` fails the device's filters, it is ignored.

- **`SetCarryableMesh(Mesh:mesh)`**: `void`
  > Set the mesh of the carryable.
  > This will update immediately if already spawned, and also apply to any carryable spawned from this device in the future.

- **`SetCarryableMaterial(Material:material, ?Index:int = external {})`**: `void`
  > Set the material of the carryable. 
  > Index describes which material index on the mesh the material will apply to.
  > This will update immediately if already spawned, and also apply to any carryable spawned from this device in the future.

- **`Enable()`**: `void`
  > Enables this device, allowing it to listen for inputs and send events.

- **`Disable()`**: `void`
  > Disables this device, preventing it from listening for inputs and sending events.
  > When disabled, the carryable is unspawned, if it exists.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it is disabled.


### Class: `post_process_device`
Inherits from: `creative_device_base`

Used to apply Post Process Effects to players through the creative device rather than a Post Process Volume.

**Functions:**

- **`Enable(Agent:agent)`**: `void`
  > Enables this device only for the instigating `Agent`. 

- **`Enable()`**: `void`
  > Enables this device for all players.

- **`Disable(Agent:agent)`**: `void`
  > Disables this device only for the instigating `Agent`. 

- **`Disable()`**: `void`
  > Disables this device for all players.

- **`BlendIn(Agent:agent)`**: `void`
  > Starts blending in the post process effect to the set strength only for the instigating `Agent`. 

- **`BlendInForAll()`**: `void`
  > Starts blending in the post process effect to the set strength for all players.

- **`BlendOut(Agent:agent)`**: `void`
  > Starts blending out the post process effect to 0 strength only for the instigating `Agent`. 

- **`BlendOutForAll()`**: `void`
  > Starts blending out the post process effect to 0 strength for all players.

- **`Reset(Agent:agent)`**: `void`
  > Resets to the starting strength, ending any ongoing blending only for the instigating `Agent`.

- **`ResetForAll()`**: `void`
  > Resets to the starting strength, ending any ongoing blending for all players.


### Class: `has_spire_functionality`
Inherits from: `enableable`

An interface for shared functionality between different spire devices

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `ActivationDistance` | `float` | Determines the distance where approaching players activate the Spire. |
| `Health` | `float` | The Spire's current health. Clamped between 0 and `MaxHealth`.  * Setting this value does nothing if the Spire is destroyed. |
| `ShowMapIcon` | `logic` | Determines if a Spire-specific icon should be displayed on the map while the Spire is spawned |

**Functions:**

- **`IsActivated()`**
  > If this Spire is currently activated.
  > * Succeeds if activated. Fails if deactivated 
  > * An activated will react to enemies and take damage 
  > * Becomes activated from being enabled and players entering the `Activation Distance`

- **`Spawn()`**: `void`
  > Spawns the Spire, causing it to become visible and enabling collision 
  > *  Does nothing if the Spire is already spawned or destroyed

- **`IsSpawned()`**
  > Succeeds if this Spire is in a spawned state. Fails if the Spire is destroyed or has not spawned.

- **`Destroy()`**: `void`
  > Sets the Spire’s health to zero, destroying it.

- **`IsDestroyed()`**
  > Succeeds if this Spire’s health has reached 0. Fails otherwise

- **`Reset()`**: `void`
  > Resets the Spire to its initial state.


### Class: `service_station_device`
Inherits from: `creative_device_base, healthful, damageable, enableable`

A one stop automated refueling and repairing station for your vehicles.

**Functions:**

- **`GetHealth()`**: `float`
  > Returns the health state of the object. This value will between 0.0 and `GetMaxHealth`

- **`SetHealth(Health:float)`**: `void`
  > Sets the health state of the object to `Health`.
  > * Health state will be clamped between 1.0 and `GetMaxHealth`.
  > * Health state cannot be directly set to 0.0. To eliminate `healthful` objects use the `damageable.Damage` functions instead.

- **`GetMaxHealth()`**: `float`
  > Returns the maximum health of the object. This value will be between 1.0 and Inf.

- **`SetMaxHealth(MaxHealth:float)`**: `void`
  > Sets the maximum health state of the object.
  > * MaxHealth will be clamped between 1.0 and Inf.
  > * Current health state will be scaled up or down based on the scale difference between the old and new MaxHealth state.

- **`Damage(Amount:float)`**: `void`
  > Damage the `damageable` object anonymously by `Amount`. Setting `Amount` to less than 0 will cause no damage.
  > Use `Damage(:damage_args):void` when damage is being applied from a known instigator and source.

- **`Damage(Args:damage_args)`**: `void`
  > Damage the `damageable` object by `Args.Amount`. Setting `Amount` to less than 0 will cause no damage.

- **`DamagedEvent()`**: `listenable`
  > Signaled when damage is applied to the `damageable` object.

- **`Enable()`**: `void`
  > Enable this object.

- **`Disable()`**: `void`
  > Disable this object.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it's disabled.

- **`IsAnyVehicleInside()`**
  > Check if any vehicle is inside the service station.


### Class: `accolades_device`
Inherits from: `creative_device_base`

Used to set up islands so players will earn Battle Pass XP when they interact with your island. Accolades are achievements or accomplishments that players can complete to earn XP.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Award(Agent:agent)`**: `void`
  > Awards the XP to `agent`.


### Class: `audio_mixer_device`
Inherits from: `creative_device_base`

Used to manage sound buses via control bus mixes set on the Audio Mixer Device.

**Functions:**

- **`ActivateMix()`**: `void`
  > Activates the mix set on the audio mixer.

- **`DeactivateMix()`**: `void`
  > Deactivates the mix set on the audio mixer.

- **`Register(Agent:agent)`**: `void`
  > Adds `Agent` as a target when using the *CanBeHeardBy* Registered Players or NonRegisteredPlayers options.

- **`Unregister(Agent:agent)`**: `void`
  > Removes `Agent` as a target when using the *CanBeHeardBy* Registered Players or NonRegisteredPlayers options.

- **`UnregisterAll()`**: `void`
  > Removes all previously registered `agent`s when using the *CanBeHeardBy* Registered Players or NonRegisteredPlayers options.


### Class: `campfire_device`
Inherits from: `creative_device_base`

Used to place a campfire in the world that an `agent` can use to heal themselves.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`AddWood()`**: `void`
  > Adds wood to this device.

- **`Light(Agent:agent)`**: `void`
  > Lights this device.

- **`Extinguish(Agent:agent)`**: `void`
  > Extinguishes this device.


### Class: `audio_player_device`
Inherits from: `creative_device_base`

Used to configure and play audio from the device location or from registered `agent`s.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device. Allows this device to be triggered from other linked devices (i.e. triggers) and allow calls to `Play` to succeed.

- **`Disable()`**: `void`
  > Disables this device. No longer allows this device to be triggered from other linked devices (i.e. triggers) and will stop any currently playing audio.

- **`Play(Agent:agent)`**: `void`
  > Starts playing audio from this device for `Agent`. This can only be used when the device is set to be *Heard by Instigator*.

- **`Play()`**: `void`
  > Starts playing audio from this device.

- **`Stop(Agent:agent)`**: `void`
  > Stops any audio playing from this device for `Agent`. This can only be used when the device is set to be *Heard by Instigator*.

- **`Stop()`**: `void`
  > Stops any audio playing from this device.

- **`Register(Agent:agent)`**: `void`
  > Adds `Agent` as a target to play audio from when activated.

- **`Unregister(Agent:agent)`**: `void`
  > Removes `Agent` as a target to play audio from when activated.

- **`UnregisterAll()`**: `void`
  > Removes all previously registered `agent`s as valid targets to play audio from when activated.

- **`Show()`**: `void`
  > Shows this device in the world.

- **`Hide()`**: `void`
  > Hides this device from the world.


### Class: `down_but_not_out_device`
Inherits from: `creative_device_base`

Used to customize (or prevent) the 'down but not out' player state between 'healthy' and 'removed from game'.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Down(Agent:agent)`**: `void`
  > Sets the `Agent` to the `down but not out` player state.

- **`Revive(Agent:agent)`**: `void`
  > Sets the `Agent` to the `healthy` player state if they are in the `down but not out` player state.


### Class: `analytics_device`
Inherits from: `creative_device_base`

Used to track `agent` events used to generate analytics.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Submit(Agent:agent)`**: `void`
  > Submits an event for `Agent`.


### Class: `elimination_feed_device`
Inherits from: `creative_device_base`

Used to send custom messages to the elimination feed.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate(Agent:agent)`**: `void`
  > Activates this device. `Agent` is used as the instigator of the action.

- **`Activate()`**: `void`
  > Activates this device.
  > Requires *Activated by Team / Class* be set to `All`.


### Class: `end_game_device`
Inherits from: `creative_device_base`

Used to configure rules that can end the current round or game.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate(Agent:agent)`**: `void`
  > Ends the round/game. Uses `Agent`'s team to determine if the round/game ends when *Activating Team* is enabled.


### Class: `input_trigger_device`
Inherits from: `creative_device_base`

Used to listen for the player activating or releasing certain inputs.
The input is defined by the *Input* option.
Players can configure the key for the input in the Creative Input Actions section of the Keyboard Settings.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.
  > An Input Trigger will listen for inputs from players that meet the device requirements.

- **`Disable()`**: `void`
  > Disables this device.
  > A disabled Input Trigger will not listen for inputs 
  > and will never show on the HUD.

- **`Register(Agent:agent)`**: `void`
  > Adds `Agent` to the registered player list.
  > *Registered Player Behavior* determines whether registered players meet the device requirements.

- **`Unregister(Agent:agent)`**: `void`
  > Removes `Agent` from the registered player list.
  > *Registered Player Behavior* determines whether registered players meet the device requirements.

- **`UnregisterAll()`**: `void`
  > Clears the list of registered players.
  > *Registered Player Behavior* determines whether registered players meet the device requirements.

- **`IsHeld(Agent:agent)`**
  > Succeeds if `Agent` is currently holding the input.


### Class: `firefly_spawner_device`
Inherits from: `creative_device_base`

Used to spawn fireflies that can be collected by `agent`s.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ResetRespawnCount()`**: `void`
  > Resets respawn count.


### Class: `item_placer_device`
Inherits from: `creative_device_base`

Allows pickup items to be placed in the world..

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `item_remover_device`
Inherits from: `creative_device_base`

Used to cause `agent`s to drop or lose items from their inventory. For example, if an `agent` is *Down But Not Out*, they could drop items from their inventory, and other `agent`s could then pick up those items.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Remove(Agent:agent)`**: `void`
  > Remove items from `Agent`s inventory. The items that are removed can be configured using *Affected Items*.


### Class: `changing_booth_device`
Inherits from: `creative_device_base`

Allows players to change their outfit in game!


### Class: `customizable_light_device`
Inherits from: `creative_device_base`

Used to create a light which can have its color and brightness manipulated in response to in-game events.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets the light to its initial state.

- **`TurnOn()`**: `void`
  > Turns on the light.

- **`TurnOff()`**: `void`
  > Turns off the light.

- **`Toggle()`**: `void`
  > Toggles between `TurnOn` and `TurnOff`.

- **`DimLight()`**: `void`
  > Dims the light by *Dimming Amount*.

- **`UndimLight()`**: `void`
  > Brightens the light by *Dimming Amount*.


### Class: `player_counter_device`
Inherits from: `creative_device_base`

Used to track and react to how many players are in a particular area, and optionally display that information in game.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets *Target Player Count* to the default value defined in the device settings. If *Target Player Count* was previously incremented or decremented, this reset immediately triggers a new comparison.

- **`IncrementTargetCount()`**: `void`
  > Increments *Target Player Count* by `1`. Immediately triggers a new comparison.

- **`DecrementTargetCount()`**: `void`
  > Decrements *Target Player Count* by `1`. Immediately triggers a new comparison.

- **`CompareToTarget()`**: `void`
  > Triggers an evaluation of the current count vs *Target Player Count*, signaling `CountSucceedsEvent` or `CountFailsEvent` based on the evaluation result.

- **`TransmitForAllCounted()`**: `void`
  > Triggers `CountedEvent` for all `agent`s currently being counted.

- **`Register(Agent:agent)`**: `void`
  > Adds the player to the registered player list.
  > *Track Registered Players* determines how registered players are counted.

- **`Unregister(Agent:agent)`**: `void`
  > Removes the player from the registered player list.
  > *Track Registered Players* determines how registered players are counted.

- **`UnregisterAll()`**: `void`
  > Clears all players from the list of registered players.
  > *Track Registered Players* determines how registered players are counted.

- **`ShowInfoPanel()`**: `void`
  > Show this device in the world as an info panel showing Current + Required player counts.

- **`HideInfoPanel()`**: `void`
  > Hide this device info panel from the world.

- **`IsShowingInfoPanel()`**
  > Returns whether this device is represented in the world as an info panel showing Current + Required player counts.

- **`SetTargetCount(Count:int)`**: `void`
  > Sets the number of players required for this counter to succeed. Immediately triggers a new comparison.

- **`GetTargetCount()`**: `int`
  > Returns the number of players required for this counter to succeed.

- **`GetCount()`**: `int`
  > Returns the number of players currently counted by this device

- **`IsPassingTest()`**
  > Is true if the device is currently succeeding in its comparison.

- **`IsCounted(Agent:agent)`**
  > Is true if `Agent` is currently counted by this device.

- **`GetCountedAgents()`**: `[]agent`
  > Returns an array of agents that are currently counted by the device.


### Class: `race_checkpoint_device`
Inherits from: `creative_device_base`

Used in tandem with `race_manager_device` to define the route players must traverse.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`SetAsCurrentCheckpoint(Agent:agent)`**: `void`
  > Sets this checkpoint as the current checkpoint for `Agent`. This only functions if `Agent` has not already passed this checkpoint.


### Class: `race_manager_device`
Inherits from: `creative_device_base`

Used with the `race_checkpoint_device` to create more advanced racing modes.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Begin()`**: `void`
  > Begins the race.

- **`End()`**: `void`
  > Ends the race.


### Class: `prop_manipulator_device`
Inherits from: `creative_device_base`

Used to manipulate the properties of one or more props in a specified area (e.g. Visibility/Destructibility).

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ShowProps()`**: `void`
  > Shows all props affected by this device.

- **`HideProps()`**: `void`
  > Hides all props affected by this device.

- **`ExhaustResources()`**: `void`
  > Empties the resources of all props affected by this device.

- **`RestockResources()`**: `void`
  > Restocks the resources of all props affected by this device.

- **`RestoreHealth()`**: `void`
  > Restores health of all props affected by this device.

- **`SetResourceOverridesActive()`**: `void`
  > Sets the *Override Resource* option to *Yes*.

- **`DisableResourceNodeOverrides()`**: `void`
  > Sets the *Override Resource* option to *No*.


### Class: `sentry_device`
Inherits from: `creative_device_base`

Generates an AI bot that spawns in a location and usually attacks players when they come in range.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Spawn()`**: `void`
  > Spawns the sentry.

- **`DestroySentry()`**: `void`
  > Destroys the current sentry.

- **`JoinTeam(Agent:agent)`**: `void`
  > Sets the sentry to the same team `Agent` is on.

- **`ResetTeam()`**: `void`
  > Resets the sentry to the original team designated in the device options.

- **`Pacify()`**: `void`
  > Puts the sentry into the pacify state, preventing from entering the alert (attacking) state.

- **`EnableAlert()`**: `void`
  > Puts the sentry into the alert state.

- **`Target(Agent:agent)`**: `void`
  > Sets the sentry to target `Agent`. The sentry will not target agents on the same team as the sentry.

- **`ResetAlertCooldown()`**: `void`
  > Resets the alert state.


### Class: `player_marker_device`
Inherits from: `creative_device_base`

Used to mark an `agent`'s position on the minimap and configure the information shown for marked `agent`s.

Example configuration options:
* Health and shield bars for marked players.
* Distance to a marked player.

Example marker appearance options:
* Customized text label displayed on marked players.
* Alternative minimap icon and icon color.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Attach(Agent:agent)`**: `void`
  > Attaches a marker to `Agent`.

- **`Detach(Agent:agent)`**: `void`
  > Detaches a marker from `Agent`.

- **`DetachFromAll()`**: `void`
  > Detaches markers from all marked `agent`s.


### Class: `prop_mover_device`
Inherits from: `creative_device_base`

Used to move around a building or prop, and customize responses to various collision event types.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Moves the prop to its original position.

- **`Begin()`**: `void`
  > Begins the prop moving.

- **`End()`**: `void`
  > Ends the prop moving.

- **`Advance()`**: `void`
  > Moves the prop forward based on this device's default configuration, ignoring the prop's previous movement.

- **`Reverse()`**: `void`
  > Reverses the prop's moving direction.

- **`SetTargetDistance(InDistance:float)`**: `void`
  > Sets the total distance (in meters) that the prop will move.

- **`GetTargetDistance()`**: `float`
  > Returns the total distance (in meters) that the prop will move.

- **`SetTargetSpeed(Speed:float)`**: `void`
  > Sets the speed (in meters per second) at which the prop will move to its destination.

- **`GetTargetSpeed()`**: `float`
  > Returns the speed (in meters per second) at which the prop mover will move the prop to its destination.


### Class: `skydome_device`
Inherits from: `creative_device_base`

Controls how the sky looks, as well as giving you options for changing the sun, clouds, stars or other objects in the sky above your island. You can control the sun and moon, and add other atmospheric elements like stars, fog and clouds. You can change the color of your light source, and blend different colors for your island's sky to create the perfect atmosphere for your game.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `real_time_clock_device`
Inherits from: `creative_device_base`

Used to trigger in game events based on real world time.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `switch_device`
Inherits from: `creative_device_base`

Used to allow agents to turn other linked devices on/off or other custom state changes.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`TurnOn(Agent:agent)`**: `void`
  > Turns on this device with `Agent` acting as the instigator of the action.

- **`TurnOff(Agent:agent)`**: `void`
  > Turns off the device with `Agent` acting as the instigator of the action.

- **`ToggleState(Agent:agent)`**: `void`
  > Toggles between `TurnOn` and `TurnOff` with `Agent` acting as the instigator of the action.

- **`LoadState(Agent:agent)`**: `void`
  > Loads the device state with `Agent` acting as the instigator of the action.

- **`SaveState(Agent:agent)`**: `void`
  > Saves the device state with `Agent` acting as the instigator of the action.

- **`LoadStateForAll()`**: `void`
  > Loads the device state for all players.

- **`SaveStateForAll()`**: `void`
  > Saves the device state for all players

- **`CheckState(Agent:agent)`**: `void`
  > Checks the device state with `Agent` acting as the instigator of the action.

- **`ClearPersistenceData(Agent:agent)`**: `void`
  > Clears persistence data for `Agent`.

- **`ClearAllPersistenceData()`**: `void`
  > Clears persistence data for all `agent`s.

- **`GetCurrentState(Agent:agent)`**
  > Succeeds if the current state of this switch is on, fails otherwise. Use this overload  of `GetCurrentState` when this device has *Store State Per Player* set to *Yes*.

- **`GetCurrentState()`**
  > Succeeds if the current state of this switch is on, fails otherwise. Use this overload  of `GetCurrentState` when this device has *Store State Per Player* set to *No*.

- **`IsStatePerAgent()`**
  > Query whether this device has a single global on/off state, or has a personalized on/off state for each individual agent.

- **`SetInteractionTime(Time:float)`**: `void`
  > Sets the *Interaction Time* required to activate this device (in seconds).

- **`GetInteractionTime()`**: `float`
  > Returns the *Interaction Time* required to activate this device (in seconds).

- **`SetTurnOnInteractionText(Text:message)`**: `void`
  > Sets the *Turn On Text* to be displayed to a user when the switch is currently off, and offers an interaction to switch it on. Clamped to 150 characters.

- **`SetTurnOffInteractionText(Text:message)`**: `void`
  > Sets the *Turn Off Text* to be displayed to a user when the switch is currently on, and offers an interaction to switch it off. Clamped to 150 characters.

- **`SetState(Agent:agent, State:logic)`**: `void`
  > Sets the state of the switch to a specific value for a specific `Agent`.
  > Use when the device has *Store State Per Player* set to *Yes*.

- **`SetState(State:logic)`**: `void`
  > Sets the state of the switch to a specific value.
  > Use when the device has *Store State Per Player* set to *No*.

- **`SetStateResetTime(Time:float)`**: `void`
  > Updates the *State Reset Time* for the device, in seconds, clamped to the Min and Max defined in the device.
  > This will not apply to any state reset timers currently in effect.
  > Set to 0.0 to disable the State Reset Time. Set to less than 0.0 to reset to default.

- **`SetStateResetTime(Agent:agent, Time:float)`**: `void`
  > Updates the *State Reset Time* for the device, in seconds,for a specific player (if *Store State Per Player* is *Yes*), clamped to the Min and Max defined in the device.
  > This will not apply to any state reset timers currently in effect.
  > Set to 0.0 to disable the State Reset Time. Set to less than 0.0 to reset to default.

- **`GetStateResetTime()`**: `float`
  > Returns the value of *State Reset Time*, in seconds, for the device. Returns -1.0 if *State Reset Time* is not used.

- **`GetStateResetTime(Agent:agent)`**: `float`
  > Returns the value of *State Reset Time*, in seconds, for the device, for a specific player. Returns -1.0 if *State Reset Time* is not used.

- **`GetCurrentResetTime()`**: `float`
  > Returns the time, in seconds, before the switch will reset itself to default.
  > Returns -1.0 if *Store State Per Player* is *Yes* or if  there is no active reset timer.

- **`GetCurrentResetTime(Agent:agent)`**: `float`
  > Returns the time, in seconds, before the switch will reset itself to default for *Agent*.
  > Returns -1.0 if there is no active reset timer.


### Class: `vfx_creator_device`
Inherits from: `creative_device_base`

Used to create and customize your own visual effects. This is more flexible than the `vfx_spawner_device`, which gives you a selection of pre-made visual effects to choose from but limits how much you can customize or change those effects.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ToggleEnabled()`**: `void`
  > Toggles between `Enable` and `Disable`.

- **`Begin()`**: `void`
  > Starts playing the effect.

- **`Begin(Agent:agent)`**: `void`
  > Starts the effect at `Agent`'s location. This option is only valid if *Stick to Player* is enabled.

- **`BeginForAll()`**: `void`
  > Starts the effect at every `agent`'s location. This option is only valid if *Stick to Player* is enabled.

- **`End()`**: `void`
  > Ends playing the effect.

- **`End(Agent:agent)`**: `void`
  > Ends the effect at `Agent`'s location. This option is only valid if *Stick to Player* is enabled.

- **`EndForAll()`**: `void`
  > Ends the effect at every `agent`'s locations. This option is only valid if *Stick to Player* is enabled.

- **`Toggle()`**: `void`
  > Toggles between `Begin` and `End`.

- **`Toggle(Agent:agent)`**: `void`
  > Toggles between `Begin` and `End`.

- **`ToggleForAll()`**: `void`
  > Toggles between `BeginForAll` and `EndForAll`.

- **`TogglePause()`**: `void`
  > Pauses the effect if the effect is running. If the effect is paused, unpauses the effect. Pausing an effect causes the effect to freeze in place.

- **`TogglePause(Agent:agent)`**: `void`
  > Pauses the effect at `Agent`'s locations if it is playing, or resumes the effect if it is paused.
  > When paused the effect freezes in place.

- **`TogglePauseForAll()`**: `void`
  > Pauses the effect at every `agent`'s locations if it is playing, or resumes the effect if it is paused.
  > When paused the effect freezes in place.

- **`Remove(Agent:agent)`**: `void`
  > Removes the effect from `Agent` and continues playing at the device location. This option is only valid if *Stick to Player* is enabled.

- **`RemoveFromAll()`**: `void`
  > Removes the effect for every `agent` and continues playing at the device location. This option is only valid if *Stick to Player* is enabled.

- **`SpawnAt(Agent:agent)`**: `void`
  > Spawns the effect at `Agent`'s location. This option is only valid if *Stick to Player* is enabled.


### Class: `map_controller_device`
Inherits from: `creative_device_base`

Used to control the behavior of the map & minimap.
Activation for a given `agent` can occur automatically via the device's *Activate Automatically* user option, by the `agent` entering and exiting the device's volume if using the *Activate on Trigger* user option, or via events from other devices or verse.
When more than one map controller is activated for a given `agent`, the one with the highest *Map Priority* user option applies.

**Functions:**

- **`Activate(Agent:agent)`**: `void`
  > Adds the map controller to the provided `Agent`'s map controller stack.
  > If multiple map controllers are active for an `agent`, the one with the highest *Map Priority* is used.

- **`Activate()`**: `void`
  > Adds the map controller to all `agent`s in the experience.
  > If multiple map controllers are active for an `agent`, the one with the highest *Map Priority* is used.

- **`Deactivate(Agent:agent)`**: `void`
  > Removes the map controller from the provided `Agent`'s map controller stack.
  > The next highest priority active map controller will be used, or if none exists, the default behavior will be restored.

- **`Deactivate()`**: `void`
  > Removes the map controller from all `agent`s in the experience.
  > The next highest priority active map controller will be used, or if none exists, the default behavior will be restored.

- **`Enable()`**: `void`
  > Enables the device.
  > Enabling the device will allow it to be activated, both by incoming events, and by trigger if using *Activate on Trigger*.

- **`Disable()`**: `void`
  > Disables the device.
  > Disabling the device will deactivate it for all `agents` in the experience, turn off the trigger functionality, and prevent it from responding to events.

- **`SetCaptureBoxSize(Size:float)`**: `void`
  > Sets the *Capture Box Size* (in meters).
  > *Capture Box Size* refers to the length and width of the area used for both the map capture image as well as the activation trigger.
  > Value is clamped between `25.0` and `2500.0` meters. 

- **`GetCaptureBoxSize()`**: `float`
  > Returns the *Capture Box Size* (in meters).


### Class: `hud_controller_device`
Inherits from: `creative_device_base`

Used to show or hide parts of the HUD for players or teams. Use this with other devices such as the `hud_message_device`, `map_indicator_device`, and `billboard_device` to control exactly how much information players can see during a game, as well as how and when they see that information.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`UpdateAffectedClass(Agent:agent)`**: `void`
  > Sets the *Affected Class* option to `Agent`'s class.

- **`UpdateAffectedTeam(Agent:agent)`**: `void`
  > Sets the *Affected Team* option to `Agent`'s team.

- **`ResetAffectedClass()`**: `void`
  > Resets the *Affected Class* option to its starting value.

- **`ResetAffectedTeam()`**: `void`
  > Resets the *Affected Team* option to its starting value.


### Class: `player_spawner_device`
Inherits from: `creative_device_base`

Used to spawn an `agent` on an island. Use multiple `player_spawner_device`s to spawn multiple `agent`s.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `player_checkpoint_device`
Inherits from: `creative_device_base`

Used to set an `agent`'s spawn point when activated. This can also clear the `agent`'s inventory.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Register(Agent:agent)`**: `void`
  > Registers this checkpoint for `Agent`. This sets the respawn point and can clear `Agent`'s inventory depending on this device's settings. Multiple `agent`s can be registered to this device at one time.

- **`GetRegisteredAgents()`**: `[]agent`
  > Returns an array of agents that are currently registered to this checkpoint.

- **`IsRegistered(Agent:agent)`**
  > Succeeds when `Agent` is registered to this checkpoint.


### Class: `gameplay_controls_device`
Inherits from: `creative_device_base`

Used to update the gameplay controls scheme based on current control mode.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`AddTo(Agent:agent)`**: `void`
  > Adds the gameplay control to the `Player`’s gameplay controls stack and pushes it to be the active control.

- **`AddToAll()`**: `void`
  > Adds the gameplay control to all `Agent`s gameplay controls stack and pushes it to be the active control.

- **`RemoveFrom(Agent:agent)`**: `void`
  > Removes the gameplay control from the `Agent`’s gameplay controls stack and pops from being the active control replacing it with the next one in the stack.

- **`RemoveFromAll()`**: `void`
  > Removes the gameplay control from all `Agent`s gameplay controls stack and pops from being the active control replacing it with the next one in the stack.


### Class: `gameplay_controls_side_scroller_device`
Inherits from: `gameplay_controls_device`

Used to adapt the controls to side scroller functionality


### Class: `gameplay_controls_third_person_device`
Inherits from: `gameplay_controls_device`

Used to adapt the controls to the camera perspective


### Class: `player_reference_device`
Inherits from: `creative_device_base`

Used to relay `agent` statistics to other devices and `agent`s. Can transmit statistics such as elimination count, eliminated count, or scores when certain conditions are met. Can also project a hologram of the `agent` and display text that can be altered in various positions and curvatures.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate()`**: `void`
  > Ends the round/game.

- **`Register(Agent:agent)`**: `void`
  > Registers `Agent` as the `agent` being tracked by this device.

- **`Clear()`**: `void`
  > Clears the state of this device.

- **`IsReferenced(Agent:agent)`**
  > Is true when `Agent` is the player being referenced by the device.

- **`GetAgent()`**: `?agent`
  > Returns the `agent` currently referenced by the device.

- **`GetStatValue()`**: `int`
  > Returns the stat value that this device is currently tracking


### Class: `bouncer_device`
Inherits from: `creative_device_base`

Used to create a bouncer that can launch players, vehicles, and more into the air with optional effects.

**Functions:**

- **`Enable()`**: `void`
  > Enables bouncing on this device, as well as any visual and audio effects.

- **`Disable()`**: `void`
  > Disables bouncing on this device, as well as any visual and audio effects.


### Class: `signal_remote_manager_device`
Inherits from: `creative_device_base`

Used to trigger a custom response to a *Primary* or *Secondary* signal, sent by a *Signal Remote* item.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `crash_pad_device`
Inherits from: `creative_device_base`

Used to place a crash pad that can bounce players and protect them from fall damage.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `disguise_device`
Inherits from: `creative_device_base, enableable`

Used to apply a cosmetic disguise to the player.
The disguise to apply is defined on the device, as are the conditions for when the disguise breaks.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `ShouldApplyDisguiseOnPlayerSpawn` | `logic` | Maps to the user option for *Should Apply Disguise on Spawn*. If this is true, the device will apply a disguise to the player as soon as they spawn, so long as they pass the device's filter options. |

**Functions:**

- **`ApplyDisguise(Player:player)`**: `void`
  > Applies the disguise to the provided `player`.
  > If the provided `player` does not pass the device's filter settings, or if another disguise is already present and the device's *Stomp Existing Disguise* option is set to false, the disguise will not be applied.

- **`RemoveDisguise(Player:player)`**: `void`
  > Removes the disguise applied by this device, if it exists, from the provided `player`.

- **`RemoveAnyDisguise(Player:player)`**: `void`
  > Removes any applied disguise from `player`.
  > Includes disguises applied by any disguise device, or by a disguise kit.

- **`IsDisguiseApplied(Player:player)`**
  > Succeeds if the provided `player` has a disguise applied from this device.

- **`IsAnyDisguiseApplied(Player:player)`**
  > Succeeds if the provided `player` has any disguise applied.
  > Includes disguises applied by any disguise device, or by a disguise kit.

- **`Enable()`**: `void`
  > Enables this device, allowing it to listen for inputs.

- **`Disable()`**: `void`
  > Disables this device, preventing it from listening to inputs.
  > Disguises applied by this device are not removed when the device is disabled.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it is disabled.


### Class: `crowd_volume_device`
Inherits from: `creative_device_base`

Spawns a crowd to cheer you on.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `fishing_zone_device`
Inherits from: `creative_device_base`

Used to add fishing mechanics to experiences, such as:
* Fishing competitions between players.
* Collecting fish as a resource.
* Fishing minigames with their own rewards.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets the number of available uses for this device back to *Uses Allowed*.

- **`Restock()`**: `void`
  > Returns all caught and removed items to the inventory. This only works when *Pool Type* is set to *Device Inventory*.


### Class: `hiding_prop_device`
Inherits from: `creative_device_base, enableable`

The hiding prop device can be used to give players a place to hide, or to allow players a special way to commence a Hidden Travel to another Hiding prop.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `MaxNumberOfOccupants` | `int` | This value maps to the 'Max Number Of Occupants' user option. Determines how many players can hide in this prop at one time. Modifying this value will not eject any players who are currently hiding, but will otherwise take effect immediately. |
| `ShouldWobbleWhileHiding` | `logic` | This value maps to the 'Should Wobble While Hiding' user option. Modifying this value will take effect the next time a player hides inside of this device. By default, the prop alerts other players with sound and animation that a player is hiding in the prop. Set this to Off to disable these effects. |
| `MaxHideTime` | `?float` | This value maps to the 'Max Hiding Time' user option. Sets a maximum amount of time a player can hide in the prop before being ejected. Setting this value to False will disable any limit to how long a player can hide. Modifying this value will instantly take effect, if any players hiding are now exceeding the Max Hiding time, they will be immediately ejected. |
| `BlockHideTime` | `float` | This value maps to the 'Block Hide Time' user option. When a player leaves the prop, this determines the amount of time another player must wait before they can hide in the prop. Modifying this value will not affect any player who is currently blocked from hiding, but will affect all players who eject from the hiding prop after it has been modified. |
| `HiddenTravelGroup` | `?int` | This value maps to the 'Hidden Travel Group' user option. To make use of the hidden travel feature, you must assign this hiding prop to a Hidden Travel Group. Modifying this value will take effect the next time a player attempts a hidden travel. Leaving this value unset will make it so other hiding_prop_device are ineligible to travel to this one. |
| `HiddenTravelTargetGroup` | `?int` | This value maps to the 'Hidden Travel Target Group' user option. Determines which group of hiding props can be targeted as a hidden travel destination. You can set this to the same value as the Hidden Travel Group option, or if you have multiple groups of hiding props you can target a different group. Modifying this value will take effect the next time a player attempts a hidden travel. Leaving this value unset means that this hiding_prop_device will not be able to cause a Hidden Travel when players hide inside of it. |
| `AttemptNoRepeatDestinations` | `logic` | This value maps to the 'Attempt No Repeat Destinations' user option. If this is set to On, the prop will avoid sending a player to the previous hiding prop twice in a row, unless there is no other hiding prop available. Modifying this value will take effect the next time a player attempts a hidden travel. Leaving this value unset means that this hiding_prop_device will not be able to initiate hidden travel. |
| `EnableHiddenTravel` | `logic` | This value controls whether or not Hidden Travel is enabled or disabled Modifying this value will take effect the next time a player attempts a hidden travel. |

**Functions:**

- **`Enable()`**: `void`
  > Enable this device.
  > When this device is enabled, it can be interacted with.

- **`Disable()`**: `void`
  > Disable this device.
  > When this device is disabled, it cannot be interacted with.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it's disabled.

- **`EjectHiddenPlayer(Player:player)`**
  > Eject a specific player from this hiding prop.

- **`EjectAllHiddenPlayers()`**: `[]player`
  > Eject all players hiding in this hiding prop.
  > Returns an array of all players that were ejected.

- **`HideNearbyPlayers(DistanceInMeters:float)`**: `[]player`
  > Hides all players within the provided meters of a hiding prop.
  > Returns an array of all players that were hidden.
  > This event will not allow more players than is specified in 'MaxNumberOfOccupants' to be hidden in this device.


### Class: `video_player_device`
Inherits from: `creative_device_base`

Used to display curated videos onto in-game screens or player HUDs.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`EnableCollision()`**: `void`
  > Enables collision checks on this device.

- **`DisableCollision()`**: `void`
  > Disables collision checks on this device.

- **`EnterFullScreen(Agent:agent)`**: `void`
  > Transitions to fullscreen for `Agent`.

- **`ExitFullScreen(Agent:agent)`**: `void`
  > Transitions to fullscreen for `Agent`.

- **`HidePIP(Agent:agent)`**: `void`
  > Hides the picture-in-picture video from `Agent`.

- **`MakePIPDefaultSize(Agent:agent)`**: `void`
  > Transitions the picture-in-picture video to the default size for `Agent`.

- **`MakePIPFullScreen(Agent:agent)`**: `void`
  > Transitions the picture-in-picture video to full screen for `Agent`.

- **`EndForAll()`**: `void`
  > Turns off all streaming devices of this type on the island.

- **`Restart()`**: `void`
  > Restart the stream from the beginning.

- **`Seek()`**: `void`
  > Seeks to the *Triggered Seek Time*. Caution: The stream will pause while the video buffers when seeking.

- **`TakeControl()`**: `void`
  > Stops the currently playing stream and starts the custom stream with the audio only playing from this device. *Stream Priority* will not work until control is released.

- **`ReleaseControl()`**: `void`
  > If any streaming device has forced control of the stream, this will release it and play the highest priority stream in line.


### Class: `volume_device`
Inherits from: `creative_device_base`

Used to track when agents enter and exit a volume.

**Functions:**

- **`GetAgentsInVolume()`**: `[]agent`
  > Returns an array of agents that are currently occupying the volume.

- **`IsInVolume(Agent:agent)`**
  > Succeeds when `Agent` is in the volume.


### Class: `chair_device`
Inherits from: `creative_device_base`

Creates a chair where `Agent`s can sit.

**Functions:**

- **`Enable()`**: `void`
  > Enables the Chair.
  > An enabled Chair can be interacted with and occupied
  > by any `agent` that meets the requirements.

- **`Disable()`**: `void`
  > Disables the Chair.
  > A disabled Chair cannot be interacted with
  > and any `agent` currently occupying the Chair will be ejected.

- **`EnableExit()`**: `void`
  > Allows any seated `agent` to leave the chair manually.

- **`DisableExit()`**: `void`
  > Prevents any seated `agent` from leaving the Chair manually.
  > While Exit is disabled, call Eject to force them out.

- **`Seat(Agent:agent)`**: `void`
  > Makes `Agent` sit on this chair if they meet the requirements.

- **`Eject()`**: `void`
  > Ejects any `agent` currently in the chair.

- **`Eject(Agent:agent)`**: `void`
  > Makes `Agent` exit this chair if they are currently in the chair.

- **`IsSeated(Agent:agent)`**
  > Succeeds if `Agent` is currently in the chair .

- **`IsOccupied()`**
  > Succeeds if the chair is currently occupied.

- **`GetSeatedAgent()`**: `?agent`
  > Returns the `agent` currently occupying the chair.


### Class: `dance_mannequin_device`
Inherits from: `creative_device_base`

Used to project a hologram of a character performing dance emotes.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ActivateDefaultPreset()`**: `void`
  > Activates the hologram using *Default Preset* options.

- **`ActivatePreset2()`**: `void`
  > Activates the hologram using *Preset 2* options.

- **`ActivatePreset3()`**: `void`
  > Activates the hologram using *Preset 3* options.

- **`ActivateSkinAndEmoteCapture(Agent:agent)`**: `void`
  > Activates the hologram using `Agent`'s skin and emotes.

- **`DeactivateSkinAndEmoteCapture()`**: `void`
  > Deactivates the hologram.


### Class: `ai_patrol_path_device`
Inherits from: `creative_device_base`

Used to create patrolling behavior for guards spawned with the `guard_spawner_device`.

**Functions:**

- **`Assign(Patroller:agent)`**: `void`
  > Assign an AI to this patrol path.

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`GoToNextPatrolGroup(Patroller:agent)`**: `void`
  > Commands patroller to follow the *Next Patrol Path Group* instead of the default *Patrol Path Group*.


### Class: `creature_manager_device`
Inherits from: `creative_device_base`

Used to customize one creature type at a time. Place multiple `creature_manager_device`s for each type of creature on your island.
Changing properties will respect the `Affected Creatures` property of the
device. If `Affected Creatures` is set to `New Pawns Only`, only new spawns will
get the changed property values. If set to `New and Existing Pawns`, all creatures
spawned from this device and new ones will have the new properties.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `MaxHealth` | `?int` | If set, the health value of the creature is overridden. If an override is not specified, the default Health of the creature is used. This value is clamped between 1 and 10000. |
| `Score` | `?int` | If a value is given, the `Score` value of the creature is overridden. If an override is not specified, the default `Score` of the creature is used. This value is clamped between 0 and 100. |
| `DamageToPlayer` | `?float` | If a value is given, the `DamageToPlayer` value of the creature is overridden. If an override is not specified, the default `DamageToPlayer` of the creature is used. This value is clamped between 0 and 500. |
| `DamageToEnvironment` | `?float` | If a value is given, the `DamageToEnvironment` value of the creature is overridden. If an override is not specified, the default `DamageToEnvironment` of the creature is used. This value is clamped between 0 and 500. |
| `MovementSpeed` | `?float` | If a value is given, the `SpeedMultiplier` value is applied to the default speed of the creature. If an override is not specified, the creature moves at its default speed. This value is clamped between 0.0 and 2.0. |
| `AllowWeaponKnockback` | `logic` | Determines if the selected Creature type can be knocked back by weapon impacts. |

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `creature_placer_device`
Inherits from: `creative_device_base`

Used to spawn a creature at a specified location.

**Functions:**

- **`Spawn()`**: `void`
  > Spawns the creature.

- **`Despawn()`**: `void`
  > Despawns the creature.


### Class: `creature_spawner_device`
Inherits from: `creative_device_base`

Used to spawn one or more waves of creatures of customizable types at selected time intervals.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`DestroySpawner()`**: `void`
  > Destroys this device.

- **`EliminateCreatures()`**: `void`
  > Eliminates all creatures spawned by this device.

- **`GetSpawnLimit()`**: `int`
  > Returns the spawn limit of the device.


### Class: `barrier_device`
Inherits from: `creative_device_base`

Creates an impenetrable zone that can block `agent` movement and weapon fire.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`AddToIgnoreList(Agent:agent)`**: `void`
  > Adds the specified `agent` to a list of additional `agent`s that the Barrier should ignore. This list is in addition to the Ignore Team and Ignore Class options. Note: Has no effect on bullets.

- **`RemoveFromIgnoreList(Agent:agent)`**: `void`
  > Removes the specified `agent` from the ignore list. The `agent` will still be ignored if they are on an ignored team or of an ignored class.

- **`RemoveAllFromIgnoreList()`**: `void`
  > Removes all `agent`s from the ignore list. `Agent`s will still be ignored if they are on an ignored team or of an ignored class.


### Class: `damage_volume_device`
Inherits from: `effect_volume_device`

Used to specify an area volume which can damage `agent`s, vehicles, and creatures.

**Functions:**

- **`UpdateSelectedClass(Agent:agent)`**: `void`
  > Updates *Selected Class* to `Agent`'s class.

- **`UpdateSelectedTeam(Agent:agent)`**: `void`
  > Updates *Selected Team* to `Agent`'s team.

- **`SetDamage(Damage:int)`**: `void`
  > Sets the damage to be applied each tick within the volume. `Damage` is clamped between `1` and `500`.

- **`GetDamage()`**: `int`
  > Returns the damage to be applied each tick within the volume.

- **`IsInVolume(Agent:agent)`**
  > Is true when `Agent` is in the zone.

- **`GetAgentsInVolume()`**: `[]agent`
  > Returns an array of agents that are currently occupying the volume.


### Class: `effect_volume_device`
Inherits from: `creative_device_base`

Base class for types of volumes with special gameplay properties.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `fire_volume_device`
Inherits from: `effect_volume_device`

Used to specify an area which allows (or prevents) various objects, terrain, or buildings from being set on fire.

**Functions:**

- **`Extinguish()`**: `void`
  > Extinguishes objects inside this device area.

- **`Ignite()`**: `void`
  > Ignites objects inside this device area.


### Class: `mutator_zone_device`
Inherits from: `effect_volume_device`

Used to specify a zone where custom gameplay effects can be applied (e.g. gravity, no build, no weapons).

**Functions:**

- **`UpdateSelectedClass(Agent:agent)`**: `void`
  > Updates *Selected Class* to `Agent`'s class.

- **`UpdateSelectedTeam(Agent:agent)`**: `void`
  > Updates *Selected Team* to `Agent`'s team.

- **`IsInVolume(Agent:agent)`**
  > Is true when `Agent` is in the zone.

- **`GetAgentsInVolume()`**: `[]agent`
  > Returns an array of agents that are currently occupying the volume.


### Class: `skydive_volume_device`
Inherits from: `effect_volume_device`

Used to create a zone where players are put into a skydive state. Can customize the amount of force used to push the player, and how fast players are launched into the air. The direction of the push is in relation to the device, so you can rotate and overlap several devices, then use variable speeds to create pneumatic tubes that propel players in different directions. You can even create unique traversal (traveling) options, where players can use these zones to reach places on your island they couldn't reach any other way.

**Functions:**

- **`EnableVolumeLocking()`**: `void`
  > Enables volume locking which prevents users from leaving the volume once they've entered.

- **`DisableVolumeLocking()`**: `void`
  > Disables volume locking which prevents users from leaving the volume once they've entered.

- **`IsInVolume(Agent:agent)`**
  > Is true when `Agent` is in the volume.

- **`GetAgentsInVolume()`**: `[]agent`
  > Returns an array of agents that are currently occupying the volume.


### Class: `spire_spike_device`
Inherits from: `creative_device_base`

A Destroyable environment prop that when destroyed, drops loot. When players approach the Spire Spike, they start a countdown to a knockback ability. When players are knocked back, they do not receive damage from the knockback ability or take fall damage. They can destroy structures near the knockback location. Damaging the spike can also start the countdown to the knockback or restart the countdown if it is already started.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `CurrentHealth` | `float` | The current health of the Spire Spike. Setting to `0.0` or negative will destroy the Spire Spike. Clamps to the maximum of MaxHealth. |
| `MaxHealth` | `float` | The max health of the Spire Spike. Must be greater than or equal to `1.0`. Current health will be scaled up or down based on the scale difference between the old and new MaxHealth. |
| `IsInvulnerable` | `logic` | Determines if the Spire Spike can take any damage. |
| `CanGrantItems` | `logic` | Determine if the Spire Spike should drop loot when destroyed or not. |
| `ShouldChargeKnockbackOnPlayerProximity` | `logic` | Determines if the knockback ability should charge once a player has entered the trigger range. |
| `ShouldKnockbackChargeFromTakingDamage` | `logic` | Determines if taking damage should start the knockback charge timer. If the timer was already active and this is true, taking damage will restart the timer. |
| `KnockbackTriggerRange` | `float` | The range (in meters) a player needs to be within to trigger the proximity countdown. This is also the range of the knockback abilities affected targets. Clamped between `2.0` and `10.0`. |
| `HorizontalKnockbackMultiplier` | `float` | Horizontal force on the knockback ability. Clamped between `0.0` and `100.0`. |
| `VerticalKnockbackMultiplier` | `float` | Vertical force on the knockback ability. Clamped between `0.0` and `100.0`. |
| `AdditionalVerticalKnockback` | `float` | Additive vertical force on the knockback ability. Clamped between `0.0` and `100.0`. |
| `ShouldKnockbackDestroyStructures` | `logic` | Determines if structures should be destroyed if a player is knocked back into them. |
| `KnockbackChargeTimerLength` | `float` | The length of the knockback charge timer in seconds, regardless of the timer's current state. Clamped between `0.0` and `60.0`. |
| `KnockbackChargeTimer` | `float` | The remaining time (in seconds) on the knockback charge timer. Clamped between `0.0` and `60.0`. * When setting, this also sets the length of this Spire Spike's future knockback charge timers. * If there is no active timer, getting returns `0.0`. |

**Functions:**

- **`Destroy(Instigator:?agent)`**: `void`
  > Destroy the Spire Spike. Will cause the Spire Spike to drop its loot.

- **`Spawn()`**: `void`
  > Spawn the Spire Spike. Resets CurrentHealth back to max health. Resets any timers currently active.

- **`Despawn()`**: `void`
  > Despawns the Spire Spike. It will not drop loot.

- **`IsSpawned()`**
  > Returns if Spire Spike is currently spawned.

- **`Knockback()`**: `void`
  > Force the Spire Spike to trigger its knockback ability immediately.

- **`ChargeKnockback()`**: `void`
  > Force begins the knockback charge timer. Will restart the charge timer if already active.


### Class: `skilled_interaction_device`
Inherits from: `creative_device_base, enableable`

Used to create a minigame which expects specific input timing from the player.
Visuals may vary, but always feature a scrubber that moves from 0.0 to 1.0.
Good and perfect zones are defined on the device, describing at what point the player must provide input to succeed.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `AllowDuplicatePlayerEntries` | `logic` | Maps to the user option 'Allow duplicate Player Entries' If this is toggled while a queue exists then the queue will not be affected,  but any new additions to the queue will use the new behavior.  ie; if duplicate entries exist and this is set to true, the duplicate entries will not be removed  but any new duplicates will be rejected. |
| `MeterSpeed` | `float` | Maps to the 'Movement Speed' user option. Determines how fast the meter moves across the interaction in percent per second. Value is clamped between 1 and 400. Any modifications to this event will take effect the next time an interaction is started. |
| `GoodZoneSize` | `float` | Maps to the 'Good Zone Size' user option. Sets the good zone's size as a ratio of the total meter. Value is clamped between 0 and 1. Any modifications to this event will take effect the next time an interaction is started. |
| `PerfectZoneSize` | `float` | Maps to the 'Perfect Zone Size' user option. Determines the perfect zone's size as a ratio of the good zone. Value is clamped between 0 and 1. Any modifications to this event will take effect the next time an interaction is started. |
| `SuccessTarget` | `int` | Maps to the 'Success Target' user option. Sets how many successful inputs are required for the minigame to complete. Value is clamped between 0 and 5. Any modifications to this event will take effect the next time an interaction is started. |
| `FailureLimit` | `int` | Maps to the 'Failure Limit' user option. Determines how many times a bad input can be provided before failing the minigame. Value is clamped between 0 and 5. Any modifications to this event will take effect the next time an interaction is started. |
| `InteractTimeLimit` | `float` | Maps to the 'Interact Time Limit' user option. Sets how long the player has to complete the interaction. Taking too long will result in failure. Value is clamped between 0 and 120 seconds. Any modifications to this event will take effect the next time an interaction is started. |
| `LockOutOnFailTime` | `float` | Maps to the 'Lock Out on Fail Time' user option. If a bad input is provided, the interact will lock for the amount of time set. Set to 0 to disable this function. Value must be greater than or equal to 0 Any modifications to this event will take effect the next time an interaction is started. |
| `MaximumQueuedPlayers` | `int` | Maps to the user option 'Maximum Queued players'. If queue size is changed while players are already queued, then entries will be removed from the list. ie; if you have a queue of 10 agents and then adjust the size to 6, then 4 agents will be removed from the queue. each of those agents will receive a AgentRemoveFromQueueEvent Can only be set to values greater than or equal to 0 |
| `SynchronousPlayerLimit` | `int` | Maps to the user option for 'Synchronous Player Limit'. If the queue is configured to be synchronous, this is the number of players that will interact at the same time before moving onto the next batch of agents in the queue. When modified, it will take effect on the next Interaction, and does not affect any active interaction. Can only be set to values greater than or equal to 0 |
| `NextInQueueExecutionDelay` | `float` | Maps to the user option for 'Next In Queue execution Delay' Determines how much time to wait (0 being instant), before triggering the next interaction in the queue. When modified will take effect after the current interaction is completed. Can only be set to values greater than or equal to 0 |

**Functions:**

- **`BeginInteraction(Agent:agent)`**
  > Begins the interaction for the provided `agent`.
  > Will cancel any other interactions already in progress for the `agent` if a queue is not being utilized.
  > If a queue is being utilized and duplicate player entries are not allowed then any duplicate player entries in the queue will not be added.
  > If the number of agents requesting interact fits into the current interaction configuration, then those agents will begin
  > interact immediately and skip the queue entirely.

- **`BeginInteraction(Agents:[]agent)`**
  > Begins the interaction for the provided `agent`(s).
  > Will cancel any other interactions already in progress for the `agent` if a queue is not being utilized.
  > If a queue is being utilized and duplicate player entries are not allowed then any duplicate player entries in the queue will not be added.
  > If the number of agents requesting interact fits into the current interaction configuration, then those agents will begin
  > interact immediately and skip the queue entirely.

- **`EndInteraction(Agent:agent)`**
  > Cancels the interaction, if in progress, for the provided `agent`.
  > Does not clear the queue of any agent awaiting interaction

- **`EndInteraction(Agents:[]agent)`**
  > Cancels the interaction, if in progress, for the provided `agent`(s).
  > Does not clear the queue of any agent awaiting interaction

- **`RemoveFromQueue(Agents:[]agent, AllEntries:logic)`**: `int`
  > Remove `agent`(s) from the queue, has the option to remove all entries that exist for that agent or not
  > This does not end the interaction for any agents.
  > Returns the number of agents that were removed.

- **`ClearQueue()`**: `[]agent`
  > Clears the queue of all `agent`(s). 
  > Returns an array of all the players that were still in the queue.

- **`GetQueue()`**: `[]agent`
  > Gets the queue of `agent`(s) who are awaiting interaction.

- **`GetInteractingAgents()`**: `[]agent`
  > Gets the `agent`(s) who are currently interacting

- **`Enable()`**: `void`
  > Enable this device.

- **`Disable()`**: `void`
  > Disable this device.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it's disabled.


### Class: `gameplay_camera_device`
Inherits from: `creative_device_base`

Used to update the camera’s current viewpoint and rotation based on current camera mode.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`AddTo(Agent:agent)`**: `void`
  > Adds the camera to the `Agent`’s camera stack and pushes it to be the active camera.

- **`AddToAll()`**: `void`
  > Adds the camera to all `Agent`s camera stacks and pushes it to be the active camera.

- **`RemoveFrom(Agent:agent)`**: `void`
  > Removes the camera from the `Agent`’s camera stack and pops from being the active camera replacing it with the next one in the stack.

- **`RemoveFromAll()`**: `void`
  > Removes the camera from all `Agent`s camera stacks and pops from being the active camera replacing it with the next one in the stack.


### Class: `gameplay_camera_fixed_point_device`
Inherits from: `gameplay_camera_device`

Used to update the camera’s current viewpoint and rotation based on a fixed point.


### Class: `gameplay_camera_first_person_device`
Inherits from: `gameplay_camera_device`

Used to update the camera's viewpoint from the perspective of the player character.


### Class: `gameplay_camera_fixed_angle_device`
Inherits from: `gameplay_camera_device`

Used to update the camera’s current viewpoint and rotation based on a fixed angle.


### Class: `gameplay_camera_orbit_device`
Inherits from: `gameplay_camera_device`

Used to update the camera's viewpoint to follow the target and be rotated manually.


### Module: `Patchwork`


#### Class: `patchwork_device`
Inherits from: `creative_device_base`

Base class for all Patchwork devices.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


#### Class: `cable_splitter_device`
Inherits from: `patchwork_device`


#### Class: `drum_sequencer_device`
Inherits from: `patchwork_device`

Create drum note patterns for Patchwork devices.


#### Class: `song_sync_device`
Inherits from: `patchwork_device`


#### Class: `distortion_effect_device`
Inherits from: `patchwork_device`

Apply a distortion effect to Patchwork audio inputs.


#### Class: `step_modulator_device`
Inherits from: `patchwork_device`

Modify a setting on another Patchwork device in steps over time.


#### Class: `note_trigger_device`
Inherits from: `patchwork_device`

Send events to devices based on Patchwork note inputs.


#### Class: `instrument_player_device`
Inherits from: `patchwork_device`

Turn Patchwork note inputs into audio using instrument samples.


#### Class: `lfo_modulator_device`
Inherits from: `patchwork_device`

Modify a setting on another Patchwork device in a regularly repeating pattern.


#### Class: `omega_synthesizer_device`
Inherits from: `patchwork_device`

Turn Patchwork note inputs into audio using customizable sound synthesis.


#### Class: `value_setter_device`
Inherits from: `patchwork_device`

Modify a setting on another Patchwork device when triggered.


#### Class: `echo_effect_device`
Inherits from: `patchwork_device`

Apply an echo effect to Patchwork audio inputs.


#### Class: `drum_player_device`
Inherits from: `patchwork_device`

Turn Patchwork note inputs into audio using drum samples.


#### Class: `speaker_device`
Inherits from: `patchwork_device`

Output Patchwork audio for players to hear.


#### Class: `note_sequencer_device`
Inherits from: `patchwork_device`

Create melodic note patterns for Patchwork devices.


#### Class: `music_manager_device`
Inherits from: `patchwork_device`

Provides a shared tempo, key, and timeline for Patchwork devices to follow.


#### Class: `note_progressor_device`
Inherits from: `patchwork_device`

Transpose Patchwork note inputs to follow a chord progression.


### Class: `advanced_storm_beacon_device`
Inherits from: `creative_device_base`

Used in conjunction with `advanced_storm_controller_device` to customize individual storm phases.

**Functions:**

- **`TeleportTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `advanced_storm_beacon_device` to the specified `Position` and `Rotation`. 
  > Existing storms will not target the new location, but newly generated storms will.

- **`TeleportTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `advanced_storm_beacon_device` to the specified location defined by `Transform`, also applies rotation and scale accordingly. 
  > Existing storms will not target the new location, but newly generated storms will.

- **`MoveTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `advanced_storm_beacon_device` to the specified `Position` and `Rotation` over the specified time, in seconds. 
  > Existing storms will not target the new location, but newly generated storms will.

- **`MoveTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `advanced_storm_beacon_device` to the specified `Transform` over the specified time, in seconds. 
  > Existing storms will not target the new location, but newly generated storms will.


### Class: `advanced_storm_controller_device`
Inherits from: `storm_controller_device`

Used to control a Battle Royale-style storm with up to 50 phases.

Like `basic_storm_controller_device`s, you can use this storm to keep players inside a playable area, but unlike the `basic_storm_controller_device`, this device generates multiple storm phases. When used in conjunction with `advanced_storm_beacon_device`s, you can customize each phase of the storm by applying one or more beacons and setting customization options for the specific phase you assign to that beacon.


### Class: `air_vent_device`
Inherits from: `creative_device_base`

Used to boost `agent`s, vehicles, and other objects upwards into the air.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate()`**: `void`
  > Activates this device.


### Class: `attribute_evaluator_device`
Inherits from: `trigger_base_device`

Evaluates attributes for `agent` when signaled from other devices. Acts as branching logic, checking whether the `agent` associated with the signal passes all of the tests setup in this device, then sends a signal on either `PassEvent` or `FailEvent`.

**Functions:**

- **`EvaluateAgent(Agent:agent)`**: `void`
  > Tests whether the specified agent satisfies the required conditions specified on the device (e.g. eliminations/score), and fires either the `PassEvent` or `FailEvent` accordingly.


### Class: `ball_spawner_device`
Inherits from: `creative_device_base`

Used to spawn various types of balls. Can be used to control HUD elements related to the spawned balls.

**Functions:**

- **`ShowHUD()`**: `void`
  > Shows the floating HUD Icons to players, if these have been configured by the device.

- **`HideHUD()`**: `void`
  > Hides the floating HUD Icons from players, if these have been configured by the device.


### Class: `base_item_spawner_device`
Inherits from: `creative_device_base`

Base class for devices that spawn items.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `basic_storm_controller_device`
Inherits from: `storm_controller_device`

A simplified storm device that provides a way to create a single-phase storm and control its basic behaviors.
To control multiple phases of the storm see `advanced_storm_controller_device`.


### Class: `beacon_device`
Inherits from: `creative_device_base`

Used to show an in world visual effect and/or a HUD marker at the desired location.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`AddToShowList(Agent:agent)`**: `void`
  > Adds the specified `agent` to a list of `agent`s that the Beacon will be shown to. This list of `agent`s is maintained separately from the Team Visibility set of `agent`s.

- **`RemoveFromShowList(Agent:agent)`**: `void`
  > Removes the specified `agent` from the show list. The `agent` will still see the Beacon if they meet the Team Visibility check.

- **`RemoveAllFromShowList()`**: `void`
  > Removes all `agent`s from the show list. `Agent`s will still see the Beacon if they meet the Team Visibility check.


### Class: `billboard_device`
Inherits from: `creative_device_base`

Used to display custom text messages on a billboard.

**Functions:**

- **`ShowText()`**: `void`
  > Shows the billboard text.

- **`HideText()`**: `void`
  > Hides the billboard text.

- **`UpdateDisplay()`**: `void`
  > Updates the device display to show the current *Text*.

- **`SetShowBorder(Show:logic)`**: `void`
  > Sets the visibility of the device border mesh. This also determines whether the device collision is enabled.

- **`GetShowBorder()`**: `logic`
  > Returns `true` if the device border is enabled.

- **`SetText(Text:message)`**: `void`
  > Sets the device *Text*.

- **`SetTextSize(Size:int)`**: `void`
  > Sets the *Text Size* of the device *Text*. Clamped to range [8, 24].

- **`GetTextSize()`**: `int`
  > Returns the *Text Size* of the device *Text*.


### Class: `button_device`
Inherits from: `creative_device_base`

Used to create a button which can trigger other devices when an agent interacts with it.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`SetInteractionText(Text:message)`**: `void`
  > Sets the text that displays when an `agent` is close to this button and looks at it. `Text` is limited to `64` characters.

- **`SetInteractionTime(Time:float)`**: `void`
  > Sets the duration of the interaction required to activate this device (in seconds).

- **`GetInteractionTime()`**: `float`
  > Returns the duration of the interaction required to activate this device (in seconds).

- **`SetMaxTriggerCount(MaxCount:int)`**: `void`
  > Sets the maximum amount of times this button can be interacted with before it will be disabled.
  > * `MaxCount` must be between `0` and `10`.
  > * `0` indicates no limit on trigger count.

- **`GetMaxTriggerCount()`**: `int`
  > Returns the maximum amount of times this button can be interacted with before it will be disabled.
  > * `GetTriggerMaxCount` will be between `0` and `10`.
  > * `0` indicates no limit on trigger count.

- **`GetTriggerCountRemaining()`**: `int`
  > Returns the number of times that this button can still be interacted with before it will be disabled. Will return `0` if `GetMaxTriggerCount` is unlimited.


### Class: `capture_area_device`
Inherits from: `creative_device_base`

Used to create a zone that can trigger effects once players enter it. Can be set up to be capturable by a team, to provide a score while held, or to require a specific item as a drop-off.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ToggleEnabled()`**: `void`
  > Toggles between `Enable` and `Disable`.

- **`AllowCapture()`**: `void`
  > Allows this device to be captured.

- **`DisallowCapture()`**: `void`
  > Disallows this device from being captured.

- **`ToggleCaptureAllowed()`**: `void`
  > Toggles between `AllowCapture` and `DisallowCapture`.

- **`Reset()`**: `void`
  > Resets control of this device for all teams.

- **`GiveControl(Agent:agent)`**: `void`
  > Gives control of this device to the capturing `agent`'s team.

- **`Neutralize()`**: `void`
  > Clears control of this device for all teams.

- **`ActivateObjectivePulse()`**: `void`
  > Activates the objective pulse for this device.

- **`DeactivateObjectivePulse()`**: `void`
  > Deactivates the objective pulse for this device.

- **`SetHeight(Height:float)`**: `void`
  > Sets the *Capture Height* (in meters) of the capture area.

- **`GetHeight()`**: `float`
  > Returns the *Capture Height* (in meters) of the capture area.

- **`SetRadius(Radius:float)`**: `void`
  > Sets the *Capture Radius* (in meters) of the capture area.

- **`GetRadius()`**: `float`
  > Returns the *Capture Radius* (in meters) of the capture area.

- **`GetAgentsInVolume()`**: `[]agent`
  > Returns an array of agents that are currently occupying the Capture Area.

- **`IsInArea(Agent:agent)`**
  > Is true when `Agent` is in the Capture Area.


### Class: `capture_item_spawner_device`
Inherits from: `creative_device_base`

Spawns and tracks a single item as a game objective (e.g. flag).

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `channel_device`
Inherits from: `creative_device_base`

Sends an Event for every signal it receives. A simple relay to connect multiple devices together.
It can also broadcast an event to the playspace and listen for any other channel devices broadcasting
to the playspace.

**Functions:**

- **`Transmit(Agent:?agent)`**: `void`
  > Calls `ReceivedTransmitEvent`, optionally with `Agent` as the instigator.


### Class: `class_and_team_selector_device`
Inherits from: `creative_device_base`

Used together with `class_designer_device` to control how/when created classes can be accessed by `agent`s.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ChangeClass(Agent:agent)`**: `void`
  > Changes the `Agent`'s class.

- **`ChangeTeam(Agent:agent)`**: `void`
  > Changes the `Agent`'s team.

- **`ChangeTeamAndClass(Agent:agent)`**: `void`
  > Changes the `Agent`'s team and class.

- **`ChangeSelectorTeam(Agent:agent)`**: `void`
  > Changes the selecting team.


### Class: `class_designer_device`
Inherits from: `creative_device_base`

Used together with `class_selector_device` to create class based gameplay. Defines custom class attributes and inventory loadouts.

**Functions:**

- **`GetClassMembers()`**: `[]agent`
  > Returns an array of agents that are currently of *Class* defined by this device.

- **`IsOfClass(Agent:agent)`**
  > Is true if `Agent` is on *Class* defined by this device.


### Class: `collectible_object_device`
Inherits from: `creative_device_base`

Used to place a collectible item into the world.

**Functions:**

- **`Show()`**: `void`
  > Makes the collectible visible.

- **`Hide()`**: `void`
  > Makes the collectible invisible.

- **`RespawnForAll()`**: `void`
  > Immediately respawns the object for all agents.


### Class: `color_changing_tiles_device`
Inherits from: `creative_device_base`

Used to create a tile that changes colors when `agent`s interact with it.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Show()`**: `void`
  > Shows this device in the world.

- **`Hide()`**: `void`
  > Hides this device from the world.

- **`Reset()`**: `void`
  > Resets this device to its initial settings.


### Class: `conditional_button_device`
Inherits from: `creative_device_base`

Used to create a specialized button which can only be activated when `agent`s are carrying specific items.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets this device to its original settings.

- **`Activate(Agent:agent)`**: `void`
  > Activates this device. `Agent` is used as the instigator of the action.

- **`Toggle(Agent:agent)`**: `void`
  > Toggles the conditional button state. `Agent` is used as the instigator of the action.

- **`SetInteractionText(Text:message)`**: `void`
  > Sets the text that appears when `agent`s approach the device. `Text` is limited to `150` characters and will revert back to default if empty.

- **`SetInteractionTime(Time:float)`**: `void`
  > Sets the time (in seconds) that an interaction with this device should take to complete.

- **`GetInteractionTime()`**: `float`
  > Returns the time (in seconds) that an interaction with this device will take to complete.

- **`SetItemCountRequired(KeyItemIndex:int, Count:int)`**: `void`
  > Sets the quantity of a specific key item type that needs to be collected in order to activate the switch.
  > `KeyItemIndex` ranges from `0` to number of key item types - 1.

- **`GetItemCountRequired(KeyItemIndex:int)`**: `int`
  > Returns the total quantity of a specific key item type that needs to be collected in order to activate the switch.

- **`GetRemainingItemCountRequired(KeyItemIndex:int)`**: `int`
  > Returns the remaining quantity of a specific key item type that needs to be collected in order to activate the switch.

- **`SetItemScore(KeyItemIndex:int, Score:int)`**: `void`
  > Sets the score to be awarded for a key item. `KeyItemIndex` ranges from `0` to number of key item types - 1.

- **`GetItemScore(KeyItemIndex:int)`**: `int`
  > Returns the score to be awarded for a key item.

- **`GetItemCount(Agent:agent, KeyItemIndex:int)`**: `int`
  > Returns how many items an `Agent` has of the item stored at `KeyItemIndex`.

- **`HasAllItems(Agent:agent)`**
  > Returns if the `Agent` has all of the items required to interact with this Device.

- **`IsHoldingItem(Agent:agent)`**
  > Returns if the `Agent` is currently holding any of the items stored in the Device.

- **`IsHoldingItem(Agent:agent, KeyItemIndex:int)`**
  > Returns if the `Agent` is currently holding the item stored at `KeyItemIndex`.


### Class: `damage_amplifier_powerup_device`
Inherits from: `powerup_device`

Used to amplify an `agent`'s damage temporarily. This applies to any weapon the `agent` is using at the time of the powerup.

**Functions:**

- **`SetMagnitude(Magnitude:float)`**: `void`
  > Sets the *Magnitude* for this powerup, clamped to the Min and Max defined in the device.
  > Will not apply to any currently applied effects.
  > For the Damage Amplifier Powerup, this is the damage multiplier.

- **`GetMagnitude()`**: `float`
  > Returns the current *Magnitude* for the powerup.
  > For the Damage Amplifier Powerup, this is the damage multiplier.


### Class: `elimination_manager_device`
Inherits from: `base_item_spawner_device`

Used to spawn items when an `agent` or specified target is eliminated.


### Class: `experience_settings_device`
Inherits from: `creative_device_base`

Used to customize high level properties of the game mode.


### Class: `explosive_device`
Inherits from: `creative_device_base`

Hazard which deals damage in a radius around it when destroyed or triggered.

**Functions:**

- **`Show()`**: `void`
  > Shows this device in the world.

- **`Hide()`**: `void`
  > Hides this device from the world.

- **`Reset()`**: `void`
  > Resets this device.

- **`Explode(Agent:agent)`**: `void`
  > Triggers this device to explode. Passes `Agent` as the instigator of the resulting `ExplodedEvent`.


### Class: `fuel_pump_device`
Inherits from: `creative_device_base`

Used to provide fuel sources for vehicles. Can also be used to deal considerable damage to `agent`s and the environment when destroyed.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets fuel stock to *Fuel Capacity* value.

- **`Empty(Agent:agent)`**: `void`
  > Grants fuel to `Agent`.


### Class: `grind_powerup_device`
Inherits from: `powerup_device`

Used to let `agent`s slide on any surface with accompanying visual and audio effects.


### Class: `holoscreen_device`
Inherits from: `creative_device_base`

Used to create a holographic screen that displays a clock or other curated images.


### Class: `hud_message_device`
Inherits from: `creative_device_base`

Used to show custom HUD messages to one or more `agent`s.

**Functions:**

- **`Show(Agent:agent)`**: `void`
  > Shows the currently set HUD *Message* on `Agent`s screen. Will replace any previously active message.
  > Use this when the device is setup to target specific `agent`s.

- **`Show()`**: `void`
  > Shows the currently set *Message* HUD message on screen. Will replace any previously active message.

- **`Hide()`**: `void`
  > Hides the HUD message.

- **`Hide(Agent:agent)`**: `void`
  > Hides the currently set HUD *Message* on `Agent`s screen.
  > Use this when the device is setup to target specific `agent`s.

- **`Show(Agent:agent, Message:message, ?DisplayTime:float = external {})`**: `void`
  > Displays a Custom message to a specific *Agent* that you define.Setting *DisplayTime* to `0.0` will display the HUD message persistently.If not defined, or less than `0.0` the message will show for the time set on the device.

- **`Show(Message:message, ?DisplayTime:float = external {})`**: `void`
  > Displays a Custom message that you define for all PlayersSetting *DisplayTime* to `0.0` will display the HUD message persistently.If not defined, or less than `0.0` the message will show for the time set on the device.

- **`SetDisplayTime(Time:float)`**: `void`
  > Sets the time (in seconds) the HUD message will be displayed. `0.0` will display the HUD message persistently.

- **`GetDisplayTime()`**: `float`
  > Returns the time (in seconds) for which the HUD message will be displayed. `0.0` means the message is displayed persistently.

- **`SetText(Text:message)`**: `void`
  > Sets the *Message* to be displayed when the HUD message is activated. `Text` is clamped to 150 characters.

- **`ClearAllMessages()`**: `void`
  > Clears all queued *Messages* from all players that are affected by this HUD Message Device.


### Class: `item_granter_device`
Inherits from: `creative_device_base`

Used to grant items to `agent`s. Items can either be dropped at the `agent`'s location or added directly to their inventory.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `DefaultItemCount` | `int` | Gets or sets the default number of items that will be awarded for all items in the Item Granter that have not been overwritten. `Count` must be greater than 0. |

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ClearSaveData(Agent:agent)`**: `void`
  > Clears saved data for `Agent`, preventing them from receiving items while offline. This only works when *Grant While Offline* is set to *Yes*.

- **`CycleToNextItem(Agent:agent)`**: `void`
  > Cycles to the next item. If *Grant on Cycle* is set `Agent` will be granted the item.

- **`CycleToPreviousItem(Agent:agent)`**: `void`
  > Cycles to the previous item. If *Grant on Cycle* is set `Agent` will be granted the item.

- **`CycleToRandomItem(Agent:agent)`**: `void`
  > Cycles to a random item. If *Grant on Cycle* is set `Agent` will be granted the item.

- **`GrantItem(Agent:agent)`**: `void`
  > Grants an item to `Agent`.

- **`GrantItemToAll()`**: `void`
  > Grants an item without requiring an agent reference.
  > This only works when *Receiving Players* is set to *All* or *Team Index*.

- **`GrantItemIndex(Agent:agent, ItemIndex:int)`**: `void`
  > Grants an item at a specific `ItemIndex` to an `Agent`.
  > `Index` should be between `0` and the available item count - 1.
  > If Value is out of bounds, which item is granted is determined by *Cycle Behavior*.

- **`GrantItemIndex(ItemIndex:int)`**: `void`
  > Grants an item at a specific `ItemIndex` to all players.
  > Only functions when *Receiving Players* is set to *All* or *Team Index*.
  > `Index` should be between `0` and the available item count - 1.
  > If Value is out of bounds, which item is granted is determined by *Cycle Behavior*.

- **`GetItemIndex()`**: `int`
  > Returns the current Item Index that this device will grant when activated.

- **`GetItemGrantCountAtIndex(Index:int)`**: `int`
  > Returns the number of items this Item Granter will award for the item at the specified `Index`.
  > This will return 0 if `Index` is invalid.
  > If *Cycle Behavior* is *Stop*, `Index` is clamped to the number of items in the Item Granter.
  > If *Cycle Behavior* is *Wrap*, `Index` is modulo'd to the number of items in the Item Granter.

- **`SetItemGrantCountAtIndex(ItemIndex:int, Count:int)`**: `void`
  > Sets the number of items this Item Granter will award for the item at the specified `ItemIndex`.
  > `Count` must be greater than 0.
  > If *Cycle Behavior* is *Stop*, `ItemIndex` is clamped to the number of items in the Item Granter.
  > If *Cycle Behavior* is *Wrap*, `ItemIndex` is modulo'd to the number of items in the Item Granter.

- **`RestockItems()`**: `void`
  > Restocks this device back to its starting inventory count.

- **`SetNextItem(Index:int)`**: `void`
  > Sets the next item to be granted.
  > * `Index` should be between `0` and the available item count - 1.
  > * Calling `SetNextItem` with an invalid index will do nothing.


### Class: `item_spawner_device`
Inherits from: `base_item_spawner_device`

Used to configuration and spawn items that players can pick up and use.

**Functions:**

- **`CycleToNextItem()`**: `void`
  > Cycles device to next configured item.

- **`SpawnItem()`**: `void`
  > Spawns the current item.

- **`SetEnableRespawnTimer((local:)`**
  > Sets device *Respawn Item on Timer* option (see `SetTimeBetweenSpawns`)

- **`GetEnableRespawnTimer()`**: `logic`
  > Returns device *Respawn Item on Timer* option (see `SetTimeBetweenSpawns`)

- **`SetTimeBetweenSpawns(Time:float)`**: `void`
  > Sets the *Time Between Spawns* (in seconds) after an item is collected before the next is spawned, if this device has *Respawn Item on Timer* enabled (see `SetEnableRespawnTimer`)

- **`GetTimeBetweenSpawns()`**: `float`
  > Returns the *Time Between Spawns* (in seconds) after an item is collected before the next is spawned, if this device has *Respawn Item on Timer* enabled (see `SetEnableRespawnTimer`)


### Class: `lock_device`
Inherits from: `creative_device_base`

Used to customize the state and accessibility of doors. `lock_device` only works with assets that have a door attached.

**Functions:**

- **`Lock(Agent:agent)`**: `void`
  > Locks the door. `Agent` is the instigator of the action.

- **`Unlock(Agent:agent)`**: `void`
  > Unlocks the door. `Agent` is the instigator of the action.

- **`ToggleLocked(Agent:agent)`**: `void`
  > Toggles between `Lock` and `Unlock`. `Agent` is the instigator of the action.

- **`Open(Agent:agent)`**: `void`
  > Opens the door. `Agent` is the instigator of the action.

- **`Close(Agent:agent)`**: `void`
  > Closes the door. `Agent` is the instigator of the action.

- **`ToggleOpened(Agent:agent)`**: `void`
  > Toggles between `Open` and `Close`. `Agent` is the instigator of the action.


### Class: `map_indicator_device`
Inherits from: `creative_device_base`

Used to create custom points of interest and markers on the minimap and overview map.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`ActivateObjectivePulse(Agent:agent)`**: `void`
  > Activates an objective pulse at `Agent`'s location pointing toward this device.

- **`DeactivateObjectivePulse(Agent:agent)`**: `void`
  > Deactivates the objective pulse at `Agent`'s location.


### Class: `matchmaking_portal_device`
Inherits from: `creative_device_base`

Used to take players to different islands and to link experiences together.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `movement_modulator_device`
Inherits from: `creative_device_base`

Used to temporarily modify the speed of `agent`s and vehicles.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate(Agent:agent)`**: `void`
  > Activates this device's movement effect on `Agent`.


### Class: `objective_device`
Inherits from: `creative_device_base, healthful, damageable, healable`

Provides a collection of destructible devices that you can select from to use as objectives in your game.

**Functions:**

- **`GetHealth()`**: `float`

- **`SetHealth(Health:float)`**: `void`

- **`GetMaxHealth()`**: `float`

- **`SetMaxHealth(MaxHealth:float)`**: `void`

- **`Damage(Amount:float)`**: `void`

- **`Damage(Args:damage_args)`**: `void`

- **`DamagedEvent()`**: `listenable`

- **`Heal(Amount:float)`**: `void`

- **`Heal(Args:healing_args)`**: `void`

- **`HealedEvent()`**: `listenable`

- **`Show()`**: `void`
  > Shows this device in the world.

- **`Hide()`**: `void`
  > Hides this device from the world.

- **`ActivateObjectivePulse(Agent:agent)`**: `void`
  > Activates an objective pulse at `Agent`'s location pointing toward this device.

- **`DeactivateObjectivePulse(Agent:agent)`**: `void`
  > Deactivates the objective pulse at `Agent`'s location.

- **`Destroy(Agent:agent)`**: `void`
  > Destroys the objective item. This is done regardless of the visibility or health of the item.

- **`SetInvulnerable(Invulnerable:logic)`**: `void`
  > Sets the device either invulnerable or damageable


### Class: `perception_trigger_device`
Inherits from: `trigger_base_device`

Specialized `trigger_base_device` that will fire output events based on line of sight between `agent`s and the device.

**Functions:**

- **`GetPerceivedAgents()`**: `[]agent`
  > Returns an array of agents that are currently of the class defined by this device.

- **`IsPerceived(Agent:agent)`**
  > Succeeds when `Agent` is registered to this checkpoint.

- **`GetLookingAtDeviceAgents()`**: `[]agent`
  > Returns an array of agents that are currently of the class defined by this device.

- **`IsLookingAtDevice(Agent:agent)`**
  > Succeeds when `Agent` is registered to this checkpoint.


### Class: `pinball_bumper_device`
Inherits from: `creative_device_base`

A triggered bumper that can knock players back, damage them, and award points.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate()`**: `void`
  > Activates this device.


### Class: `pinball_flipper_device`
Inherits from: `creative_device_base`

Used to move, damage, and give scores to players that interact with it. By default, it is activated by any player touching its front face, which rotates it counterclockwise and knocks those players away from it and slightly upward.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate(Agent:agent)`**: `void`
  > Causes `Agent` to activate this device.


### Class: `powerup_device`
Inherits from: `creative_device_base`

Base class for various powerup devices offering common events like `ItemPickedUpEvent`.

**Functions:**

- **`Spawn()`**: `void`
  > Spawns the powerup into the experience so users can interact with it.

- **`Despawn()`**: `void`
  > Despawns this powerup from the experience.

- **`SetDuration(Time:float)`**: `void`
  > Updates the *Duration* for this powerup, clamped to the Min and Max defined in the device.
  > Will not apply to any currently applied effects.

- **`GetDuration()`**: `float`
  > Returns the *Duration* that this powerup will be active for on any player it is applied to.

- **`GetRemainingTime(Agent:agent)`**: `float`
  > If the `Agent` has the effect applied to them, this will return the remaining time the effect has.
  > Returns -1.0 if the effect has an infinite duration.
  > Returns 0.0 if the `Agent` does not have the effect applied.

- **`HasEffect(Agent:agent)`**
  > Returns the `Agent` has the powerup's effect (or another of the same type) applied to them.

- **`IsSpawned()`**
  > Succeeds if the powerup is currently spawned.

- **`Pickup(Agent:agent)`**: `void`
  > Grants this powerup to `Agent`.

- **`Pickup()`**: `void`
  > Grants this powerup without an agent reference.
  > Requires *Apply To* set to *All Players*.


### Class: `prop_o_matic_manager_device`
Inherits from: `creative_device_base`

Allows customization of the Prop-o-Matic weapon functions and how the game reacts to players using it.

**Functions:**

- **`SetPingProps(On:logic)`**: `void`
  > Toggle Pinging props on/off.

- **`SetPingFrequency(Time:float)`**: `void`
  > Adjust the ping time.

- **`SetShowPropsRemaining(On:logic)`**: `void`
  > Toggle showing the props remaining on the UI.

- **`SetShowPropPingCooldown(On:logic)`**: `void`
  > Toggle showing the prop ping cooldown.

- **`PingPlayerProps()`**: `void`
  > Manually ping all players that are currently hiding as props.

- **`PingPlayerProp(Agent:agent)`**: `void`
  > Manually ping a specific player if they are currently a prop.

- **`IsPlayerProp(Agent:agent)`**
  > Returns whether a player is currently hiding or not.


### Class: `prop_spawner_base_device`
Inherits from: `creative_device_base`

Base class for devices that spawn a prop object.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`SpawnObject()`**: `void`
  > Spawns the prop associated with this device.

- **`DestroyAllSpawnedObjects()`**: `void`
  > Destroys all props spawned from this device.


### Class: `pulse_trigger_device`
Inherits from: `creative_device_base`

A device used to damage players who collide with it. Can also be used as a trigger to activate other devices.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Begin()`**: `void`
  > Starts the damage pulse.

- **`End()`**: `void`
  > Stops the damage pulse.

- **`ResumeSequence()`**: `void`
  > This function is deprecated. Use `ResumePulse` instead of this.
  > Resumes the damage sequence from the last position where it was stopped.

- **`ResumePulse()`**: `void`
  > Resumes the damage pulse from the last position where it was stopped.

- **`SetDamage(Damage:float)`**: `void`
  > Sets the damage to be applied to those hit by an active pulse. Clamped between `0 <= GetDamage <= 100000`.
  > Pulse visuals will change to reflect whether the pulse causes damage or not.

- **`GetDamage()`**: `float`
  > Returns the damage to be applied to those hit by an active pulse. Clamped between `0 <= GetDamage <= 100000`.

- **`SetLoopCount(LoopCount:int)`**: `void`
  > Sets the total number of times this pulse will complete before ending. `LoopCount = 0` indicates the pulse should continue indefinitely.

- **`GetLoopCount()`**: `int`
  > Returns the total number of times this pulse will complete before ending.
  > `0` indicates the pulse will continue indefinitely.

- **`SetWaveSpeed(Speed:float)`**: `void`
  > Sets the speed (in meters per second) at which the pulses generated by this pulse trigger will travel.

- **`GetWaveSpeed()`**: `float`
  > Returns the speed (in meters per second) at which the pulses generated by this pulse trigger will travel.


### Class: `radio_device`
Inherits from: `creative_device_base`

Used to play curated music from the device or one or more registered `agent`s.

**Functions:**

- **`Play()`**: `void`
  > Starts playing audio from this device.

- **`Stop()`**: `void`
  > Stops playing audio from this device.

- **`Register(Agent:agent)`**: `void`
  > Adds the specified agent as a target for the Radio to play audio from

- **`Unregister(Agent:agent)`**: `void`
  > Removes the specified agent as a target for the Radio to play audio from if previously Registered

- **`UnregisterAll()`**: `void`
  > Removes all previously registered agents as targets for the Radio to play audio from

- **`Show()`**: `void`
  > Shows this device in the world.

- **`Hide()`**: `void`
  > Hides this device from the world.


### Class: `rng_device`
Inherits from: `creative_device_base`

Used to generate random numbers between a minimum and maximum value. Events are signaled when numbers are generated.
* *Value Limit 1* is the minimum value for generation.
* *Value Limit 2* is the maximum value for generation.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate(Agent:agent)`**: `void`
  > Randomly generate a number between *Value Limit 1* and *Value Limit 2*.
  > * If the number is >= *Winning Value* then `WinEvent` is fired.
  > * If the number is < *Winning Value* then `LoseEvent` is fired.
  > * If the number = minimum then `RolledMinEvent` is fired.
  > * If the number = maximum then `RolledMaxEvent` is fired.
  > * `Agent` is used as the Instigator of the roll event.

- **`Activate()`**: `void`
  > Randomly roll a number within the configured min + max value range.
  > * If the number is >= *Winning Value* then `WinEvent` is fired.
  > * If the number is < *Winning Value* then `LoseEvent` is fired.
  > * If the number = minimum then `RolledMinEvent` is fired.
  > * If the number = maximum then `RolledMaxEvent` is fired.

- **`Cancel()`**: `void`
  > Cancels the active number generation.


### Class: `round_settings_device`
Inherits from: `creative_device_base`

Used to customize gameplay for any round-based game. It generally defines what happens to the`agent`'s inventory and rewards in each round.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`EnableMatchmaking()`**: `void`
  > Enables the ability for players to Matchmake into the Island. Only applies to published games that have matchmaking turned on in the Island settings

- **`DisableMatchmaking()`**: `void`
  > Disables the ability for players to Matchmake into the Island. Only applies to published games that have matchmaking turned on in the Island settings

- **`ToggleMatchmaking()`**: `void`
  > Toggles between `EnableMatchmaking` and `DisableMatchmaking`.

- **`DisableEndRoundConditions()`**: `void`
  > Disables all end-round conditions. The round must be ended through calling `EndRound` or a creative event after this is called.

- **`EndRound(Agent:agent)`**: `void`
  > Ends the round immediately with `Agent`'s team set as the winner of the round.


### Class: `score_manager_device`
Inherits from: `creative_device_base`

Used to manipulate scores using in-experience triggers. If *Activating Team* is set to a specific team, then you should use the `agent` overloads of each function. The `agent`'s team will be used to determine if that `agent` is allowed to affect the state of the device.

**Functions:**

- **`Enable(Agent:agent)`**: `void`
  > Enables this device.

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable(Agent:agent)`**: `void`
  > Disables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset(Agent:agent)`**: `void`
  > Resets this device to its original state.

- **`Reset()`**: `void`
  > Resets this device to its original state.

- **`Activate(Agent:agent)`**: `void`
  > Grant points to `Agent`.

- **`Activate()`**: `void`
  > Grants points.

- **`Increment(Agent:agent)`**: `void`
  > Increments the score quantity to be awarded by the next activation by `1`.

- **`Increment()`**: `void`
  > Increments the score quantity to be awarded by the next activation by `1`.

- **`Decrement(Agent:agent)`**: `void`
  > Decrements the score quantity to be awarded by the next activation by `1`.

- **`Decrement()`**: `void`
  > Decrements the score quantity to be awarded by the next activation by `1`.

- **`SetScoreAward(Value:int)`**: `void`
  > Sets the score to be awarded by the next activation to `Value`.

- **`GetScoreAward()`**: `int`
  > Returns the score to be awarded by the next activation.

- **`SetToAgentScore(Agent:agent)`**: `void`
  > Sets the score to be awarded by the next activation to `Agent`'s current score.

- **`GetCurrentScore(Agent:agent)`**: `int`
  > Returns the current score for `Agent`.


### Class: `shooting_range_target_device`
Inherits from: `creative_device_base`

A single customizable pop up target that can be hit by `agent`s to trigger various events.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets the target to its initial settings.

- **`HopUp()`**: `void`
  > Moves an active (standing upright) target up slightly, in an effort to make it harder to hit.

- **`HopDown()`**: `void`
  > Moves an active (standing upright) target down slightly, in an effort to make it harder to hit.

- **`PopUp()`**: `void`
  > Causes a target to transition from lying flat (inactive) to standing upright (active).

- **`PopDown()`**: `void`
  > Causes a target to transition from standing upright (active) to lying flat (inactive).


### Class: `shooting_range_target_track_device`
Inherits from: `creative_device_base`

A set of customizable pop up targets that can be hit by players to trigger various events.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets the target to its initial settings.

- **`HopUp()`**: `void`
  > Moves an active (standing upright) target attached to the track up slightly, in an effort to make it harder to hit

- **`HopDown()`**: `void`
  > Moves an active (standing upright) target attached to the track down slightly, in an effort to make it harder to hit

- **`PopUp()`**: `void`
  > Causes the target attached to the track to transition from lying flat (inactive) to standing upright (active)

- **`PopDown()`**: `void`
  > Causes the target attached to the track to transition from standing upright (active) to lying flat (inactive)

- **`EnableTrackMovement()`**: `void`
  > Enables movement on the track. This does not start the target moving, it only enables movement.

- **`DisableTrackMovement()`**: `void`
  > Disables movement on the track. This prevents any movement from occurring, until track movement is enabled again.

- **`ActivateTrack()`**: `void`
  > Activates the movement track.

- **`DeactivateTrack()`**: `void`
  > Deactivates the movement track.

- **`MoveToEnd()`**: `void`
  > Starts the target moving toward the end of the track.

- **`MoveToStart()`**: `void`
  > Starts the target moving toward the start of the track.


### Class: `storm_controller_device`
Inherits from: `creative_device_base`

Base class for various specialized storm devices. See also: * `basic_storm_controller_device` * `advanced_storm_controller_device`

**Functions:**

- **`GenerateStorm()`**: `void`
  > Generates the storm. *Generate Storm On Game Start* must be set to *No* if you choose to use `GenerateStorm`.

- **`DestroyStorm()`**: `void`
  > Destroys the storm.

- **`TeleportTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `storm_controller_device` to the specified `Position` and `Rotation`. 
  > Existing storms will not target the new location, but newly generated storms will.

- **`TeleportTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `storm_controller_device` to the specified location defined by `Transform`, also applies rotation and scale accordingly. 
  > Existing storms will not target the new location, but newly generated storms will.

- **`MoveTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `storm_controller_device` to the specified `Position` and `Rotation` over the specified time, in seconds. 
  > Existing storms will not target the new location, but newly generated storms will.

- **`MoveTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `storm_controller_device` to the specified `Transform` over the specified time, in seconds. 
  > Existing storms will not target the new location, but newly generated storms will.


### Class: `support_a_creator_device`
Inherits from: `creative_device_base`

DEPRECATED This device is no longer supported.Used to inform players of other content made by a creator using a Support-A-Creator code. When players activate the device, it will bring up the same Support-A-Creator dialog box they would see in the Creative hub. The Support-A-Creator information shows when the dialog box opens for the player.


### Class: `sword_in_the_stone_device`
Inherits from: `creative_device_base`

Used to place the Infinity Blade on your island. When placed, the Infinity Blade becomes available to any player regardless of team affiliation.


### Class: `team_settings_and_inventory_device`
Inherits from: `creative_device_base`

Provides team and inventory configurations that go beyond the choices the My Island settings provide.
Can also be used to customize individual devices and create variations in team setup.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `AllowTemporaryTeamMemberInvitations` | `?logic` | This variable maps to the 'Dynamic Team Emotes' user option. Modifying this value does not affect the state of any existing Temporary Team member. If a player is currently on a Temporary Team, they will maintain access to the leave team emote regardless of this value. Available values: * If this option is unset, use the global setting configured in Island Settings * If this is set to TRUE, it allows members of this team to Emote and invite other players to their team. * If this is set to FALSE, it prevents members of this team from using an Emote to invite other players to this team. |

**Functions:**

- **`EndRound()`**: `void`
  > Ends the round and *Team* wins the round.

- **`IsOnTeam(Agent:agent)`**
  > Is true if `Agent` is on *Team*.

- **`GetTeamMembers()`**: `[]agent`
  > Returns an array of agents that are currently of the team defined by this device.

- **`RemoveTemporaryMemberFromTeam(Agent:agent)`**: `void`
  > Removes the `agent` from its Temporary Team.
  > Decides based on whether the `agent` was on a Temporary Team.
  > This will return them to the team they were on before they joined a Temporary Team

- **`RemoveTemporaryMembersFromTeam()`**: `void`
  > Returns all temporary team members for this Device’s Team Setting Value back to their original Teams.
  > If the device is configured to All, then this function will remove all Temporary Team members from any Temporary Team they are on, returning them to their original team.


### Class: `teleporter_device`
Inherits from: `creative_device_base`

Customizable rift that allows `agent`s to move instantly between locations. You can use this to move players around your island, or create multi-island experiences with teleporters that take players from one island to another.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Activate(Agent:agent)`**: `void`
  > Teleport `Agent` to the target group using this device.

- **`ActivateLinkToTarget()`**: `void`
  > When a link is activated, the current destination teleporter will be able to bring the `agent` back to this origin teleporter. Both origin and destination teleporters need to have this activated to work as expected.

- **`DeactivateLinkToTarget()`**: `void`
  > Deactivates any currently active Link. The current destination teleporter will no longer be able to return the agent to this origin teleporter.

- **`ResetLinkToTarget()`**: `void`
  > Resets the currently selected destination teleporter, and selects an eligible destination. If the target is a *Teleporter Group*, this may be another randomly chosen `teleporter_device` from that group.

- **`Teleport(Agent:agent)`**: `void`
  > Teleport `Agent` to this device.


### Class: `timed_objective_device`
Inherits from: `creative_device_base`

Configures game modes where players can start or stop timers to advance gameplay objectives, such as Attack/Defend Bomb objectives.

**Functions:**

- **`Enable(Agent:agent)`**: `void`
  > Enables the objective for `Agent`.

- **`Disable(Agent:agent)`**: `void`
  > Disables the objective for `Agent`.

- **`Show()`**: `void`
  > Makes this device visible.

- **`Hide()`**: `void`
  > Makes this device invisible.

- **`Begin(Agent:agent)`**: `void`
  > Starts the objective with `Agent` acting as the user the interacted this device.

- **`End(Agent:agent)`**: `void`
  > Ends the objective with `Agent` acting as the user the interacted this device.

- **`Pause(Agent:agent)`**: `void`
  > Pauses the objective with `Agent` acting as the user the interacted this device.

- **`Resume(Agent:agent)`**: `void`
  > Resumes the objective with `Agent` acting as the user the interacted this device.

- **`Restart(Agent:agent)`**: `void`
  > Restarts the objective with `Agent` acting as the user the interacted this device.

- **`Complete(Agent:agent)`**: `void`
  > Completes the objective with `Agent` acting as the user the interacted this device.


### Class: `timer_device`
Inherits from: `creative_device_base`

Provides a way to keep track of the time something has taken, either for scoreboard purposes, or to trigger actions. It can be configured in several ways, either acting as a countdown to an event that is triggered at the end, or as a stopwatch for an action that needs to be completed before a set time runs out.

**Functions:**

- **`Enable(Agent:agent)`**: `void`
  > Enables this device for `Agent`.

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable(Agent:agent)`**: `void`
  > Disables this device for `Agent`. While disabled this device will not receive signals.

- **`Disable()`**: `void`
  > Disables this device. While disabled this device will not receive signals.

- **`Reset(Agent:agent)`**: `void`
  > Resets the timer back to its base time and stops it for `Agent`.

- **`Reset()`**: `void`
  > Resets the timer back to its base time and stops it.

- **`ResetForAll(Agent:agent)`**: `void`
  > Resets the timer back to its base time and stops it for all `agent`s.

- **`ResetForAll()`**: `void`
  > Resets the timer back to its base time and stops it for all `agent`s.

- **`Start(Agent:agent)`**: `void`
  > Starts the timer for `Agent`.

- **`Start()`**: `void`
  > Starts the timer.

- **`Pause(Agent:agent)`**: `void`
  > Pauses the timer for `Agent`.

- **`Pause()`**: `void`
  > Pauses the timer.

- **`Resume(Agent:agent)`**: `void`
  > Resumes the timer for `Agent`.

- **`Resume()`**: `void`
  > Resumes the timer.

- **`Complete(Agent:agent)`**: `void`
  > Completes the timer for `Agent`.

- **`Complete()`**: `void`
  > Completes the timer.

- **`StartForAll(Agent:agent)`**: `void`
  > Starts the timer for all `agent`s.

- **`StartForAll()`**: `void`
  > Starts the timer for all `agent`s.

- **`PauseForAll(Agent:agent)`**: `void`
  > Pauses the timer for all `agent`s.

- **`PauseForAll()`**: `void`
  > Pauses the timer for all `agent`s.

- **`ResumeForAll(Agent:agent)`**: `void`
  > Resumes the timer for all `agent`s.

- **`ResumeForAll()`**: `void`
  > Resumes the timer for all `agent`s.

- **`CompleteForAll(Agent:agent)`**: `void`
  > Completes the timer for all `agent`s.

- **`CompleteForAll()`**: `void`
  > Completes the timer for all `agent`s.

- **`Save(Agent:agent)`**: `void`
  > Saves this device's data for `Agent`.

- **`Load(Agent:agent)`**: `void`
  > Loads this device's saved data for `Agent`.

- **`ClearPersistenceData(Agent:agent)`**: `void`
  > Clears this device's saved data for `Agent`.

- **`ClearPersistenceDataForAll(Agent:agent)`**: `void`
  > Clears this device's saved data for all `agent`s.

- **`ClearPersistenceDataForAll()`**: `void`
  > Clears this device's saved data for all `agent`s.

- **`SetActiveDuration(Time:float, Agent:agent)`**: `void`
  > Sets the remaining time (in seconds) on the timer, if active, on `Agent`.

- **`SetActiveDuration(Time:float)`**: `void`
  > Sets the remaining time (in seconds) on the timer, if active. Use this function if the timer is set to use the same time for all `agent`'s.

- **`GetActiveDuration(Agent:agent)`**: `float`
  > Returns the remaining time (in seconds) on the timer for `Agent`.

- **`GetActiveDuration()`**: `float`
  > Returns the remaining time (in seconds) on the timer if it is set to be global.

- **`SetLapTime(Agent:agent)`**: `void`
  > Sets the lap time indicator for `Agent`.

- **`SetLapTimeForAll(Agent:agent)`**: `void`
  > Sets the lap time indicator for all `agent`s.

- **`SetLapTimeForAll()`**: `void`
  > Sets the lap time indicator for all `agent`s.

- **`SetMaxDuration(Time:float)`**: `void`
  > Sets the maximum duration of the timer (in seconds).

- **`GetMaxDuration()`**: `float`
  > Returns the maximum duration of the timer (in seconds).

- **`IsStatePerAgent()`**
  > Succeeds if this device is tracking timer state for each individual `agent` independently. Fails if state is being tracked globally for all `agent`'s.


### Class: `tracker_device`
Inherits from: `creative_device_base`

Allows creation and HUD tracking of custom objectives for `agent`s to complete.

**Functions:**

- **`Reset(Agent:agent)`**: `void`
  > Resets the progress for `Agent` (and any `agent`s sharing progress).

- **`Assign(Agent:agent)`**: `void`
  > Assigns the device to `Agent` (and any `agent`s sharing progress).

- **`AssignToAll()`**: `void`
  > Assigns this device to all valid `agent`s.

- **`Remove(Agent:agent)`**: `void`
  > Removes this device from `Agent` (and any `agent`s sharing progress).

- **`RemoveFromAll()`**: `void`
  > Removes this device from all valid `agent`s.

- **`Complete(Agent:agent)`**: `void`
  > The objective immediately completes.

- **`Increment(Agent:agent)`**: `void`
  > Increases the tracked value by *Amount to Change on Received Signal* for `Agent`.

- **`Decrement(Agent:agent)`**: `void`
  > Decrease the tracked value by *Amount to Change on Received Signal* for `Agent`.

- **`IncreaseTargetValue(Agent:agent)`**: `void`
  > Increases the target value for `Agent` by 1.

- **`DecreaseTargetValue(Agent:agent)`**: `void`
  > Decreases the target value for `Agent` by 1.

- **`Save(Agent:agent)`**: `void`
  > Saves tracked progress for `Agent`. Only valid if *Use Persistence* is set to *Use*.

- **`Load(Agent:agent)`**: `void`
  > Loads tracked progress for `Agent`. Only valid if *Use Persistence* is set to *Use*.

- **`LoadForAll()`**: `void`
  > Loads tracked progress for all valid `agent`s. Only valid if *Use Persistence* is set to *Use*.

- **`ClearPersistence(Agent:agent)`**: `void`
  > Clears tracked progress for `Agent`. Only valid if *Use Persistence* is set to *Use*.

- **`SetDescriptionText(Text:message)`**: `void`
  > Sets a description for the `tracker_device`, which is displayed if *Show on HUD* is enabled.
  > `Text` has a 64 character limit.

- **`SetTarget(TargetValue:int)`**: `void`
  > Sets the target value that must be achieved in order for `CompleteEvent` to trigger.
  > Clamped to `0 <= TargetValue <= 10000`.

- **`GetTarget()`**: `int`
  > Returns the target value that must be achieved in order for `CompleteEvent` to trigger.
  > Clamped to `0 <= GetTarget <= 10000`.

- **`SetValue(Value:int)`**: `void`
  > Sets the current tracked value for the device for all active players.

- **`SetValue(TeamIndex:int, Value:int)`**: `void`
  > Sets the current tracked value for the device for the Team at the `TeamIndex`.
  > If *Sharing* is set to *Individual*, this will set the value for all team members.
  > If *Sharing* is set to *All*, this will set the value for all players.

- **`SetValue(Agent:agent, Value:int)`**: `void`
  > Sets the current tracked value for the device for a specific 'Agent'.
  > If *Sharing* is set to *Team*, this will set the value for their team.
  > If *Sharing* is set to *All*, this will set the value for everyone.

- **`GetValue()`**: `int`
  > Returns the current total tracked value for all players.

- **`GetValue(TeamIndex:int)`**: `int`
  > Returns the current total tracked value for the team at `TeamIndex`.

- **`GetValue(Agent:agent)`**: `int`
  > Returns the current tracked value for `Agent`.

- **`SetTitleText(Text:message)`**: `void`
  > Sets the title for the `tracker_device`, which is displayed if *Show on HUD* is enabled.
  > `Text` has a 32 character limit.

- **`IsActive(Agent:agent)`**
  > Is true if `Agent` currently has the tracker active.

- **`HasReachedTarget(Agent:agent)`**
  > Is true if `Agent` has reached the *TargetValue* for the tracker.

- **`GetActiveAgents()`**: `[]agent`
  > Returns an array of agents that currently have this tracker active.


### Class: `trick_tile_device`
Inherits from: `creative_device_base`

A trap device that destroys the tile it's placed on when activated.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device. While disabled this device will not react to incoming events.

- **`ToggleEnabled()`**: `void`
  > Flips the device between `Enabled` and `Disable`.

- **`Reset()`**: `void`
  > Restores the tile removed when this device was triggered.

- **`EnableAgentContactTrigger()`**: `void`
  > Enables this device to trigger when an `agent` makes contact with the device.

- **`DisableAgentContactTrigger()`**: `void`
  > Disables this device from triggering when an `agent` makes contact with the device.

- **`ToggleAgentContactTrigger()`**: `void`
  > Flips the device between `EnableAgentContactTrigger` and `DisableAgentContactTrigger.

- **`Trigger()`**: `void`
  > Triggers the device, removing the associated tile.

- **`TeleportTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `trick_tile_device` to the specified `Position` and `Rotation`. 
  > Only the trigger will teleport, the target buildings will not change. 

- **`TeleportTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `trick_tile_device` to the specified location defined by `Transform`, also applies rotation and scale accordingly. 
  > Only the trigger will teleport, the target buildings will not change. 

- **`MoveTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `trick_tile_device` to the specified `Position` and `Rotation` over the specified time, in seconds. 
  > Only the trigger will move, the target buildings will not change. 

- **`MoveTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `trick_tile_device` to the specified `Transform` over the specified time, in seconds. 
  > Only the trigger will move, the target buildings will not change. 


### Class: `trigger_base_device`
Inherits from: `creative_device_base`

Base class for various specialized trigger devices. See also: * `trigger_device` * `perception_trigger_device` * `attribute_evaluator_device`

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets the number of times this device has been activated. This will set `GetTriggerCountRemaining` back to `0`

- **`SetMaxTriggerCount(MaxCount:int)`**: `void`
  > Sets the maximum amount of times this device can trigger.
  > * `0` can be used to indicate no limit on trigger count.
  > * `MaxCount` is clamped between [0,20].

- **`GetMaxTriggerCount()`**: `int`
  > Gets the maximum amount of times this device can trigger.
  > * `0` indicates no limit on trigger count.

- **`GetTriggerCountRemaining()`**: `int`
  > Returns the number of times that this device can still be triggered before hitting `GetMaxTriggerCount`.
  > Returns `0` if `GetMaxTriggerCount` is unlimited.

- **`SetResetDelay(Time:float)`**: `void`
  > Sets the time (in seconds) after triggering, before the device can be triggered again (if `MaxTrigger` count allows).

- **`GetResetDelay()`**: `float`
  > Gets the time (in seconds) before the device can be triggered again (if `MaxTrigger` count allows).

- **`SetTransmitDelay(Time:float)`**: `void`
  > Sets the time (in seconds) which must pass after triggering, before this device informs other external devices that it has been triggered.

- **`GetTransmitDelay()`**: `float`
  > Gets the time (in seconds) which must pass after triggering, before this device informs other external devices that it has been triggered.


### Class: `trigger_device`
Inherits from: `trigger_base_device`

Used to relay events to other linked devices.

**Functions:**

- **`Trigger(Agent:agent)`**: `void`
  > Triggers this device with `Agent` being passed as the `agent` that triggered the action. Use an `agent` reference when this device is setup to require one (for instance, you want to trigger the device only with a particular `agent`.

- **`Trigger()`**: `void`
  > Triggers this device, causing it to activate its `TriggeredEvent` event.


### Class: `vending_machine_device`
Inherits from: `creative_device_base`

Holds and spawns items, with an optional cost for each item. Can hold up to three items, and `agent`s can cycle between these by hitting the machine with their pickaxe.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`CycleToNextItem()`**: `void`
  > Cycles the screen to show the next item.

- **`SpawnItem()`**: `void`
  > Spawns an item.


### Class: `visual_effect_powerup_device`
Inherits from: `powerup_device`

Used to trigger a visual effect (a glow or an outline) when `agent`s pick it up.


### Class: `guard_spawner_device`
Inherits from: `creative_device_base`

Used to spawn guards that can patrol and attack other `agent`s.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device. Guards will start to spawn.

- **`Disable()`**: `void`
  > Disables this device. Guards will despawn if *Despawn Guards When Disabled* is set.

- **`Reset()`**: `void`
  > Resets the spawn count allowing spawning of a new batch of guards.

- **`Spawn()`**: `void`
  > Tries to spawn a guard.

- **`Spawn(Instigator:agent)`**: `void`
  > Tries to spawn a guard. If *Auto Hire When Spawned* is set to *Triggering Player* the guard will be hired by `Instigator`.

- **`Despawn()`**: `void`
  > Despawns guards.

- **`Despawn(Instigator:agent)`**: `void`
  > Despawns guards. `Instigator` will be considered as the eliminator of those guards.

- **`Hire(Instigator:agent)`**: `void`
  > Hires guards to `Instigator`'s team.

- **`DismissAllHiredGuards()`**: `void`
  > Dismisses all hired guards.

- **`DismissAgentHiredGuards(Instigator:agent)`**: `void`
  > Dismisses all hired guards that were recruited by `Instigator`.

- **`ForceAttackTarget(Target:agent, ?ForgetTime:float = external {}, ?ForgetDistance:float = external {})`**: `void`
  > Forces guards to attack `Target`, bypassing perception checks.
  > 'ForgetTime' ranges from 0.0 to 600.0 (in seconds, default is 600.0), it is the time after which the target will be ignored if not found.
  > 'ForgetDistance' ranges from 0.0 to 100000.0 (in centimeters, default is 100000.0), it is the distance at which the target will be ignored if not found.

- **`SetGuardsHireable()`**: `void`
  > Allows guards to be hired.

- **`SetGuardsNotHireable()`**: `void`
  > Prevents guards from being hired.

- **`GetSpawnLimit()`**: `int`
  > Returns the spawn limit of the device.


### Class: `character_device`
Inherits from: `creative_device_base`

Used to configure a single interactive mannequin, that can visualize characters, clothing, and perform emotes.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Show()`**: `void`
  > Shows this device.

- **`Hide()`**: `void`
  > Hides this device.

- **`PlayEmote()`**: `void`
  > Plays an emote on the character created by this device.


### Class: `item_shop_device`
Inherits from: `creative_device_base`

Allows the item shop to be opened when activated

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.


### Class: `player_movement_settings_device`
Inherits from: `creative_device_base, enableable`

Used to update the player character's movement settings on different movement mode.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device, allowing its properties to affect the registered player characters' movement.

- **`Disable()`**: `void`
  > Disables this device, revoking its change to the registered player characters.  
  > Disabling this does not clear the list of registered players.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it's disabled.

- **`AddTo(Agent:agent)`**: `void`
  > Adds the movement settings to the provided agent, activating if it is in the highest priority.
  > * The highest priority device is applied to players and test players. Ties are broken by which is applied most recently.
  > * Fails if the provided agent is unsupported including NPC agents like Guard, Wildlife or Custom NPCs.

- **`AddToAll()`**: `void`
  > Adds the movement settings to all the agents in the scene, activating if it is in the highest priority.
  > * The highest priority device is applied to players and test players. Ties are broken by which is applied most recently.

- **`RemoveFrom(Agent:agent)`**: `void`
  > Removes the movement settings from the provided agent. 
  > Fails if the provided agent doesn't have the movement settings applied.

- **`RemoveFromAll()`**: `void`
  > Removes the movement settings from all the active agents.

- **`GetPriority()`**: `float`
  > Returns the priority of the device, the active device in the highest priority will be applied to the provided agents.

- **`GetRegisteredAgents()`**: `[]agent`
  > Returns the player agents registered to this device.


### Class: `class_selector_ui_device`
Inherits from: `creative_device_base`

Used to allow players to select their *Class* from a *Class Selector UI*.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Show(Agent:agent)`**: `void`
  > Show the *Class Selector UI* to `Agent`.


### Class: `health_powerup_device`
Inherits from: `powerup_device`

Used to regenerate an `agent`'s health and/or shields.

**Functions:**

- **`SetMagnitude(Magnitude:float)`**: `void`
  > Sets the *Magnitude* for this powerup, clamped to the Min and Max defined in the device.
  > Will not apply to any currently applied effects.
  > For the Health Powerup, this is the amount of health or shield that the powerup will add or remove,

- **`GetMagnitude()`**: `float`
  > Returns the current *Magnitude* for the powerup.
  > For the Health Powerup, this is the amount of health or shield that the powerup will add or remove,


### Class: `physics_boulder_device`
Inherits from: `physics_object_base_device`

Physics boulder that can be dislodged and damage `agent`s, vehicles, creatures, and structures.

**Functions:**

- **`DestroyBase()`**: `void`
  > Destroys the boulder's base.

- **`ReleaseRollingBoulder()`**: `void`
  > Releases the boulder sitting on the base, if there is one.

- **`DestroyRollingBoulder()`**: `void`
  > Destroys the current rolling boulder.


### Class: `physics_object_base_device`
Inherits from: `prop_spawner_base_device`

Base class for various physics-based gameplay elements (e.g. boulders/trees).


### Class: `physics_tree_device`
Inherits from: `physics_object_base_device`

Physics tree that can be chopped down, and damage players, vehicles, creatures, and structures.

**Functions:**

- **`ReleaseLog()`**: `void`
  > Releases the log from the tree, if there is one.

- **`DestroyLog()`**: `void`
  > Destroys the current log.

- **`DestroyStump()`**: `void`
  > Destroys the current stump.


### Class: `stat_creator_device`
Inherits from: `creative_device_base`

A device that generates a scoreboard stat that can be used by the game to determine Game End and Round End conditions.
The stat can apply to individual players, teams, or everyone in the match. It can also generate a Level that will increment by 1 each time Value reaches *Max Value*, resetting Value to 0 when Level increments.

**Functions:**

- **`GetValue(Agent:agent)`**
  > Returns stat Value for `Agent`.
  > Succeeds if *Scope* is set to *Player* and `Agent` passes the requirement checks on the device.

- **`GetValue(Team:team)`**
  > Returns stat Value for `Team`.
  > Succeeds if *Scope* is set to *Team* and `Team` passes the requirement checks on the device.

- **`GetValueForMatch()`**
  > Returns stat Value for the match.
  > Succeeds if *Scope* is set to *Match*.

- **`SetValue(Agent:agent, Value:int)`**
  > Updates stat Value for `Agent`.
  > Succeeds if *Scope* is set to *Agent* and `Agent` passes the requirement checks on the device.
  > If the stat does not have levels, `Value` is clamped between 0 and *Max Value*.
  > If the stat does have levels, the Value is not clamped and setting a value below 0 or above *Max Value* will
  > decrement or increment the level appropriately. e.g. if *Number of Levels* is 10, *Max Value is 100* 
  > and you are currently level 0, a `Value` of 550 will set you to Level 5 and Value 50.

- **`SetValue(Team:team, Value:int)`**
  > Updates stat Value for `Team`.
  > Succeeds if *Scope* is set to *Team* and `Team` passes the requirement checks on the device.
  > If the stat does not have levels, `Value` is clamped between 0 and *Max Value*.
  > If the stat does have levels, the Value is not clamped and setting a value below 0 or above *Max Value* will
  > decrement or increment the level appropriately. e.g. if *Number of Levels* is 10, *Max Value is 100* 
  > and you are currently level 0, a `Value` of 550 will set you to Level 5 and Value 50.

- **`SetValueForMatch(Value:int)`**
  > Updates stat Value for the match.
  > Succeeds if *Scope* is set to *Match*.
  > If the stat does not have levels, `Value` is clamped between 0 and *Max Value*.
  > If the stat does have levels, the Value is not clamped and setting a value below 0 or above *Max Value* will
  > decrement or increment the level appropriately. e.g. if *Number of Levels* is 10, *Max Value is 100* 
  > and you are currently level 0, a `Value` of 550 will set you to Level 5 and Value 50.

- **`GetLevel(Agent:agent)`**
  > Returns stat Level for `Agent`.
  > Succeeds if *Number of Levels* is set to greater than 0, *Scope* is set to *Player* 
  > and `Agent` passes the requirement checks on the device.

- **`GetLevel(Team:team)`**
  > Returns stat Level for `Team`.
  > Succeeds if *Number of Levels* is set to greater than 0, *Scope* is set to *Team* 
  > and the `Team` passes the requirement checks on the device.

- **`GetLevelForMatch()`**
  > Returns stat Level for the match.
  > Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set to *Match*.

- **`SetLevel(Agent:agent, Level:int)`**
  > Updates stat Level for `Agent`.
  > Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set to *Agent*.
  > Altering stat Level will set `Agent`'s stat Value to 0.

- **`SetLevel(Team:team, Level:int)`**
  > Updates stat Level for `Team`.
  > Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set to *Team*.
  > Altering stat Level will set `Team`'s stat Value to 0.

- **`SetLevelForMatch(Level:int)`**
  > Updates stat Level for the match.
  > Succeeds if *Number of Levels* is set to greater than 0 and *Scope* is set to *Match* .
  > Altering stat Level will set the Match's stat Value to 0.

- **`GetName()`**: `string`
  > Returns the name for the stat that is generated by this Stat Creator.


### Class: `stat_powerup_device`
Inherits from: `powerup_device`

Used to increase or decrease a stat for an `agent`.

**Functions:**

- **`SetMagnitude(Magnitude:float)`**: `void`
  > Sets the *Magnitude* for this powerup, clamped to the Min and Max defined in the device.
  > Will not apply to any currently applied effects.
  > For the Stat Powerup, this is the value of the stat that the powerup will add or remove to a player that picks up the powerup.

- **`GetMagnitude()`**: `float`
  > Returns the current *Magnitude* for the powerup.
  > For the Stat Powerup, this is the value of the stat that the powerup will add or remove to a player that picks up the powerup.


### Class: `popup_dialog_device`
Inherits from: `creative_device_base`

Used to create HUD text boxes that give players information, and allows responses to be customized to player choices.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Show(Agent:agent)`**: `void`
  > Shows the popup to `Agent`.

- **`Show()`**: `void`
  > Shows the popup to all `agent`s in the experience.

- **`Hide(Agent:agent)`**: `void`
  > Hides the popup from `Agent`.

- **`Hide()`**: `void`
  > Hides the popup from all `agent`s in the experience.

- **`SetButtonCount(Count:int)`**: `void`
  > Sets the number of buttons this popup has.
  > Button Count is not updated on active Popups.

- **`GetButtonText(Index:int)`**: `string`
  > Returns the *Button Text* for this popup at a specified index.

- **`SetButtonText(Text:message, Index:int)`**: `void`
  > Sets the *Button Text* for a button at a specific index on this popup.
  > * `Text` should be no more than `24` characters.
  > * If `Text` is empty the button will show *OK* instead.
  > * Button 1 uses `Index` 0.

- **`SetDescriptionText(Text:message)`**: `void`
  > Sets the *Description* text for this popup. `Text` should be no more than `350` characters.

- **`GetDescriptionText()`**: `string`
  > Returns the *Description* text for this popup.

- **`SetTitleText(Text:message)`**: `void`
  > Sets the *Title* text for this popup. `Text` should be no more than `32` characters.

- **`GetTitleText()`**: `string`
  > Returns the *Title* text for this popup.


### Class: `water_device`
Inherits from: `creative_device_base`

Used to create and manipulate volumes of water where players can swim, fish, or drive boats.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets the water level in the volume to the value set in the *Default Vertical Water Percentage* option.

- **`BeginVerticalEmptying()`**: `void`
  > Starts vertically emptying the water in the volume.

- **`BeginVerticalFilling()`**: `void`
  > Starts vertically filling the water in the volume.

- **`StopVerticalMovement()`**: `void`
  > Stops filling or emptying the volume.

- **`ResumeVerticalMovement()`**: `void`
  > Resumes either filling or emptying the volume.


### Class: `vehicle_mod_box_spawner_device`
Inherits from: `creative_device_base, enableable`

Used to spawn customizable boxes containing vehicle mods. Hit a box with a vehicle to apply the mod.

**Functions:**

- **`Enable()`**: `void`
  > Enable the device and start the spawn timer. While enabled, it can spawn vehicle mod boxes, and those boxes can be interacted with.

- **`Disable()`**: `void`
  > Disable the device and clear any active spawn timer. While disabled, it will be hidden and vehicle mod boxes will not spawn.

- **`IsEnabled()`**
  > Succeeds if the object is enabled, fails if it's disabled.

- **`SpawnBox()`**: `void`
  > Spawn a mod box if the device is enabled. If one is already spawned, spawn a new one without triggering `BoxDestroyEvent`.

- **`DespawnBox()`**: `void`
  > Despawn the box and clear the spawn timer without triggering `BoxDestroyEvent`. The respawn hologram will be visible, but will not progress without `StartSpawnTimer`. The device must be enabled.

- **`IsSpawned()`**
  > Check if this device currently has a spawned mod box.

- **`GetSpawnCount()`**: `int`
  > Returns the number of times the device has spawned a mod box.

- **`StartSpawnTimer()`**: `void`
  > Despawn the box if necessary without triggering `BoxDestroyEvent`, then start the spawn timer. The device must be enabled.

- **`GetInitialSpawnTimerLength()`**: `float`
  > Returns the total length of the initial spawn timer in seconds, regardless of the timer's current state.

- **`SetInitialSpawnTimer(Time:float)`**: `void`
  > Set the remaining time (in seconds) on the initial spawn timer (clamped to a minimum of `0.0`). The device must be enabled.
  > * Even if the initial spawn timer is not currently active, this sets its length.

- **`GetRespawnTimerLength()`**: `float`
  > Returns the total length of the respawn timer in seconds, regardless of the timer's current state.

- **`SetRespawnTimer(Time:float)`**: `void`
  > Set the remaining time (in seconds) on the respawn timer (clamped to a minimum of `0.0`). The device must be enabled.
  > * This also sets the length of this device's future respawn timers.

- **`GetActiveTimerRemaining()`**: `float`
  > Returns the remaining time (in seconds) of the device's active spawn timer.
  > * If there is no active timer, return `0.0`.

- **`GetCurrentIndex()`**: `int`
  > Returns the current index `int` in the device's list of mod boxes. This value is set whenever the device spawns a new mod box.
  > * The device's list starts with `0` for Custom List Mod 1.
  > * If *Possible Mods* is not set to `Custom List` or the device has never spawned a mod box, `int` will be `-1`.

- **`IsValidIndex(Index:int)`**
  > Succeeds if `Index` is a valid entry in the device's list. Fails if `Index` is an invalid entry or *Possible Mods* is not set to `Custom List`.

- **`SpawnLastChosenMod()`**: `void`
  > Spawn the same mod box this device spawned before the current one. If a mod box is already spawned, despawn that first without triggering `BoxDestroyEvent`.
  > * Does nothing if this device is disabled or has not spawned more than one mod box.

- **`CycleToPreviousValidIndex()`**: `void`
  > If the mod box is spawned, respawn it as the previous valid entry in the list without triggering `BoxDestroyEvent`.
  > * If the mod box is not spawned, that will be the next mod box.
  > * The list wraps, which means the last index is considered directly before the first index.
  > * Does nothing if this device is disabled or *Possible Mods* is not set to `Custom List`.

- **`CycleToNextValidIndex()`**: `void`
  > If the mod box is spawned, respawn it as the next valid entry in the list without triggering `BoxDestroyEvent`.
  > * If the mod box is not spawned, that will be the next mod box.
  > * The list wraps, which means the first index is considered directly after the last index.
  > * Does nothing if this device is disabled or *Possible Mods* is not set to `Custom List`.

- **`SetNextModIndex(Index:int)`**: `void`
  > Set the next mod box to spawn to be the one at `Index` in the device's list.
  > * The first index in the list is `0` for Custom List Mod 1.
  > * Does nothing if this device is disabled, *Possible Mods* is not set to `Custom List`, or `Index` is invalid.

- **`SpawnModBoxByIndex(Index:int)`**: `void`
  > Spawn the mod box at `Index` in the device's list. If a mod box is already spawned, despawn that first without triggering `BoxDestroyEvent`.
  > * The first index in the list is `0` for Custom List Mod 1.
  > * Does nothing if this device is disabled, *Possible Mods* is not set to `Custom List`, or `Index` is invalid.

- **`TryApplyModByAgent(Index:int, Agent:agent)`**
  > Apply the mod at `Index` in the device's list to the vehicle that `Agent` is riding.
  > * The first index in the list is `0` for Custom List Mod 1.
  > * Triggers `ModAppliedEvent`, `ModApplyFailEvent`, and `NoModEvent` as appropriate, regardless of `SetOverrideModApplyEvent`.
  > * Fails if this device is disabled, *Possible Mods* is not set to `Custom List`, `Index` or `Agent` is invalid, or `Agent` is not riding a vehicle.

- **`TryApplyModByVehicle(Index:int, Vehicle:fort_vehicle)`**
  > Apply the mod at `Index` in the device's list to `Vehicle`.
  > * The first index in the list is `0` for Custom List Mod 1.
  > * Triggers `ModAppliedEvent`, `ModApplyFailEvent`, and `NoModEvent` as appropriate, regardless of `SetOverrideModApplyEvent`.
  > * Fails if this device is disabled, *Possible Mods* is not set to `Custom List`, or `Index` or `Vehicle` is invalid.
  > * `Vehicle` must be an actual `fort_vehicle`. A vehicle spawner device will not be valid.
  > * `ModApplyOverriddenEvent`, `ModAppliedEvent`, `ModApplyFailEvent`, and `NoModEvent` are a few ways to get a `fort_vehicle` value.

- **`SetOverrideModApplyEvent(Override:logic)`**: `void`
  > If `Override` is `true`, destroying the mod box with a vehicle will trigger `ModApplyOverriddenEvent` and a mod will not be applied.
  > * In this case, destroying the mod box will not trigger `ModAppliedEvent`, `ModApplyFailEvent`, or `NoModEvent`.
  > * The values returned by `ModApplyOverriddenEvent` can be used for `TryApplyModByAgent` and `TryApplyModByVehicle`, so the event can be handled manually.
  > * See `ModApplyOverriddenEvent` for more information.

- **`SetCustomModBoxName(Name:message)`**: `void`
  > Set this device's mod boxes to use the name `Name`
  > * The displayed name will not exceed 50 characters.
  > * The following characters are disallowed: {, }, <, >, \, /, and |.

- **`ResetModBoxName()`**: `void`
  > Reset the names of this device's mod boxes, if the name has been customized.

- **`SetCustomPlayerTooltipText(Text:message)`**: `void`
  > Set the `Text` of the tooltip that appears when a player gets close to the mod box without a vehicle.
  > * The displayed text will not exceed 50 characters.
  > * The following characters are disallowed: {, }, <, >, \, /, and |.

- **`ResetPlayerTooltip()`**: `void`
  > Reset the text of the tooltip that appears when a player gets close to the mod box without a vehicle, if it's been customized.


### Class: `vehicle_mod_box_settings`

Settings for vehicle mod boxes, used with vehicle_mod_box_spawner_device.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `PaintColor` | `?color` | A custom paint color on the mod box. * If the associated mod box uses default visuals, it becomes a blank box with that paint color. * Setting this value to `false` removes any custom paint color. |
| `Icon` | `?texture` | A custom icon on the mod box. Attempting to return this value will fail unless it's your own texture. * If the associated mod box uses default visuals, it becomes a blank box with that icon. * Setting this value to `false` removes any custom icon. |
| `IconColor` | `?color` | The custom color of the icon on the mod box. This value has no effect if this entry's icon is not set. * Setting this value to `false` removes any custom icon color. |
| `IconScale` | `float` | The scale multiplier of the icon on the mod box, clamped between `0.1` and `2.0`. This value has no effect if this entry's icon is not set. * This value defaults to `1.0`. |

**Functions:**

- **`ApplyDefaultVisuals()`**
  > Reset visual settings and make the associated mod box use its default non-customized visuals.
  > * Fails if this is a custom list entry set to `Empty Slot`.


### Class: `vehicle_spawner_atk_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows an ATK (all terrain kart) to be configured and spawned.


### Class: `vehicle_spawner_baller_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Baller vehicle to be configured and spawned.

**Functions:**

- **`RefillEnergy()`**: `void`
  > Refills the vehicle's energy.


### Class: `vehicle_spawner_pickup_truck_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a pickup truck to be configured and spawned.


### Class: `vehicle_spawner_biplane_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Stormwing biplane to be configured and spawned.


### Class: `vehicle_spawner_boat_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a boat to be configured and spawned.


### Class: `vehicle_spawner_cannon_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a cannon to be configured and spawned.


### Class: `vehicle_spawner_driftboard_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Driftboard to be configured and spawned.


### Class: `vehicle_spawner_big_rig_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Mudflap semi truck to be configured and spawned.


### Class: `vehicle_spawner_sedan_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Prevalent sedan to be configured and spawned.


### Class: `vehicle_spawner_quadcrasher_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Quadcrasher to be configured and spawned.


### Class: `vehicle_spawner_shopping_cart_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a shopping cart to be configured and spawned.


### Class: `vehicle_spawner_surfboard_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a surfboard to be configured and spawned.


### Class: `vehicle_spawner_taxi_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a taxi to be configured and spawned.


### Class: `vehicle_spawner_device`
Inherits from: `creative_device_base`

Base class for various specialized vehicle spawners which allow specific vehicle types to be spawned and configured with specialized options.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`AssignDriver(Agent:agent)`**: `void`
  > Sets `agent` as the vehicle's driver.

- **`DestroyVehicle()`**: `void`
  > Destroys the vehicle if it exists.

- **`RespawnVehicle()`**: `void`
  > Spawns a new vehicle. The previous vehicle will be destroyed before a new vehicle spawns.


### Class: `vehicle_spawner_sports_car_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Whiplash sports car to be configured and spawned.


### Class: `conversation_device`
Inherits from: `creative_device_base, enableable`

Used to set and trigger conversations made via the Conversation Graph. The conversation triggered is assigned to the device.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `SpeakerName` | `message` | The Speaker Name of the device. When the value is changed, active conversations are not updated. The value of SpeakerName is the default value used when initiating a conversation. |
| `ShowNameWhenNearby` | `logic` | Whether the device will show the Speaker when nearby. |
| `ShowIndicatorBubble` | `logic` | whether the device will show the Indicator Bubble when nearby. |
| `IndicatorBubbleRange` | `float` | The range that the Indicator Bubble will be seen at. Clamps to range[0, 25]. |
| `ShowConversationTextInWorldSpace` | `logic` | Whether the device will show conversation text in worldspace when using the Radial UI type. |
| `AllowedConversationCount` | `int` | Sets the number of conversations allowed at once with the device. This will not make any conversations exit if there are more current conversations than allowed after this call. |
| `CharactersPerSecond` | `?float` | The constant rate that characters are revealed over the course of a second when a Speech node activates. The exact characters in the respective speech node are revealed and do not combine into glyphs. When the value is changed, active conversations are not updated. Works with the Box and Custom UI. The value of CharactersPerSecond is the default value used when initiating a conversation. CharactersPerSecond will be clamped between 0.25 and 100.0. If set to false all the characters will reveal instantly. |

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.
  > An enabled conversation device will listen for inputs and trigger conversations.

- **`Disable()`**: `void`
  > Disables this device.
  > A disabled conversation device will not listen for inputs and trigger conversations.

- **`IsEnabled()`**
  > Check if the device is enabled.

- **`InitiateConversation(Agent:agent)`**: `void`
  > Begins the assigned conversation with the `agent`.
  > The conversation will not start if the device or the `agent` are otherwise incapable of having a conversation.

- **`IsAgentInConversation(Agent:agent)`**
  > Check if an `agent` is in an active conversation.

- **`CanInitiateConversation(Agent:agent)`**
  > Check if an `agent` can initiate a conversation.

- **`EndConversation(Agent:agent)`**: `void`
  > Ends the assigned conversation with the `agent`.

- **`EndConversationForAll()`**: `void`
  > Ends all active conversations with this device.

- **`ShowConversation(Agent:agent)`**: `void`
  > Show the conversation UI for an 'agent'. This will work with Box and Custom UI.

- **`HideConversation(Agent:agent)`**: `void`
  > Hide the conversation UI for an 'agent'. Responses cannot be selected while the UI is hidden. This will work with Box and Custom UI.

- **`GetActiveConversationsCount()`**: `int`
  > Returns the count of currently-active conversations with this device.


### Class: `roly_poly_spawner_device`
Inherits from: `creative_device_base, enableable`

Device for spawning a Roly Poly

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `AutomaticRespawn` | `logic` | If true, when a Roly Poly flees while the spawner is enabled, a new one will spawn after RespawnDelay. |
| `RespawnDelay` | `float` | Seconds to wait before respawning after a flee when AutomaticRespawn is true. |
| `SpawnOnEnabled` | `spawn_on_enable_behavior` | If not Never, enabling the spawner immediately spawns a Roly Poly, IfNone will only spawn there is no active Roly Poly. |
| `DismissOnDisabled` | `logic` | If true, disabling the spawner immediately dismisses the active roly poly. |
| `Invulnerable` | `logic` | Determines if Roly Poly will take damage when hit. |
| `MaxHealth` | `float` | Determines how much damage the Roly Poly will take before fleeing. |
| `UnlimitedEnergy` | `logic` | Determines if the Roly Poly will get tired and leave after rolling around. |
| `StartingEnergy` | `float` | Determines the amount of energy the Roly Poly will spawn with. |
| `CanBeFrightened` | `logic` | Determines if the Roly Poly will curl up and hide when attacked. |
| `StartFrightened` | `logic` | Determines if the Roly Poly will spawn in curled up. |
| `SelfSootheEnabled` | `logic` | Determines if frightened Roly Poly will open up on its own. |
| `SelfSootheTime` | `float` | Determines the time in seconds that the Roly Poly will stay curled up and hide before opening up on its own. |
| `SootheTime` | `float` | Determines the time in seconds that the player needs to soothe the Roly Poly before it opens up. |
| `BuckPlayerWhenDamaged` | `logic` | Determines if the Roly Poly will remove the player when it takes damage. |

**Functions:**

- **`Enable()`**: `void`
  > Enable the spawner. While enabled, the spawner maintains at most one active Roly Poly.

- **`Disable()`**: `void`
  > Disable the spawner: dismiss the active Roly Poly (if 'DismissOnDisabled' is true) and prevent any further spawns.
  > Any pending respawn timers are cancelled.

- **`IsEnabled()`**
  > Succeeds if the Spawner is enabled, fails if it's disabled.

- **`Spawn()`**: `void`
  > Spawn a Roly Poly now. If one is active, dismiss it first, then spawn.
  > If the spawner is disabled, this call does nothing.

- **`Dismiss()`**: `void`
  > Dismiss the active Roly Poly if present.
  > If 'AutomaticRespawn' is true, a respawn timer for 'RespawnDelay' seconds will be created.

- **`Ride(Agent:agent)`**: `void`
  > Attempt to set 'agent' as the spawned Roly Poly's rider.

- **`GetActiveRolyPoly()`**


### Class: `roly_poly`
Inherits from: `positional, healthful, healable, damageable`

Roly Poly spawned from the 'roly_poly_spawner_device'

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Energy` | `float` | Set/Get the Energy level of the spawned Roly Poly. Energy will be clamped to 0 - 100. |

**Functions:**

- **`GetTransform()`**
  > Returns the transform of the Roly Poly

- **`GetHealth()`**: `float`
  > Returns the health state of the Roly Poly. This value will be between 0.0 and 'GetMaxHealth'

- **`SetHealth(Health:float)`**: `void`
  > Sets the health state of the Roly Poly to 'Health'.
  > * Health state will be clamped between 1.0 and 'GetMaxHealth'.
  > * Health state cannot be directly set to 0.0. To eliminate the Roly Poly, use the 'Dismiss' function on the spawner instead.

- **`GetMaxHealth()`**: `float`
  > Returns the maximum health of the Roly Poly. This value will be between 1.0 and 9999.0.

- **`SetMaxHealth(MaxHealth:float)`**: `void`
  > Sets the maximum health state of the Roly Poly.
  > * MaxHealth will be clamped between 1.0 and 9999.0.
  > * Current health state will be scaled up or down based on the scale difference between the old and new MaxHealth state.

- **`Heal(Amount:float)`**: `void`
  > Heal the Roly Poly anonymously by 'Amount'. Setting 'Amount' to less than 0 will cause no healing.
  > Use 'Heal(:healing_args):void' when healing is being applied from a known instigator and source.

- **`Heal(Args:healing_args)`**: `void`
  > Heal the Roly Poly by 'Args.Amount'. Setting 'Amount' to less than 0 will cause no healing.

- **`HealedEvent()`**: `listenable`
  > Signaled when healing is applied to the Roly Poly.

- **`Damage(Amount:float)`**: `void`
  > Damage the Roly Poly anonymously by 'Amount'. Setting 'Amount' to less than 0 will cause no damage.
  > Use 'Damage(:damage_args):void' when damage is being applied from a known instigator and source.
  > Damage caused by events will not cause players to be bucked from the Roly Poly.

- **`Damage(Args:damage_args)`**: `void`
  > Damage the Roly Poly by 'Args.Amount'. Setting 'Amount' to less than 0 will cause no damage.
  > Damage caused by events will not cause players to be bucked from the Roly Poly.

- **`DamagedEvent()`**: `listenable`
  > Signaled when damage is applied to the Roly Poly.

- **`SetFrightened(Frightened:logic, Agent:?agent)`**: `void`
  > Set the Frightened status of the Roly Poly.
  > * Setting to true will frighten the Roly Poly.
  > * Setting to false will soothe the Roly Poly.
  > * An 'agent' can be provided and will be passed back as the signaled events 'agent'.
  > * Depending on the state the Roly Poly is in, it may take a few seconds for the FrightenedEvent to be signaled. Ex. When a player is in the Roly Poly, it will buck the player and enter the frightened state when it lands on solid ground.


### Class: `nitro_hoop_device`
Inherits from: `creative_device_base`

Use to create a flaming hoop that accelerates and applies nitro to players and vehicles.

**Functions:**

- **`Enable()`**: `void`
  > Enable the device. If the device is currently in the cooldown state, this also ends the cooldown state.

- **`Disable()`**: `void`
  > Disable the device. This causes the device to enter the cooldown state until the device is re-enabled by `Enable`, `DisallowCooldown`, or `Enable on Phase`.

- **`AllowCooldown()`**: `void`
  > Allow the device to enter the cooldown state after a player or vehicle triggers it.

- **`DisallowCooldown()`**: `void`
  > Prevent the device from entering the cooldown state after use. Until `AllowCooldown` is called, triggering the device will not begin cooldown.
  > If the device is currently in the cooldown state, this ends the cooldown state and re-enables the device.

- **`StartCooldown(Seconds:float)`**: `void`
  > Enter the cooldown state for `Seconds` seconds. If the device is already in the cooldown state, re-enable it after `Seconds` seconds.
  > `Seconds` is clamped to a minimum of `1.0`.

- **`IsEnabled()`**
  > Succeeds if the device is currently enabled.
  > The device is not enabled if it is in the cooldown state, or has otherwise been manually disabled.

- **`GetDefaultCooldownDuration()`**: `float`
  > Return the default duration of the cooldown state in seconds.

- **`SetDefaultCooldownDuration(Seconds:float)`**: `void`
  > Set the default duration of the cooldown state to `Seconds`.
  > * `Seconds` is clamped between `1.0` and `60.0`.

- **`GetCooldownDelay()`**: `float`
  > Return the duration of the cooldown delay in seconds. This is the delay between triggering a cooldown and entering the cooldown phase.

- **`SetCooldownDelay(Seconds:float)`**: `void`
  > Set the duration of the cooldown delay to `Seconds`. This is the delay between triggering a cooldown and entering the cooldown phase.
  > * The cooldown delay does not apply to cooldowns triggered by *StartCooldown* or *Disable*.
  > * `Seconds` is clamped between `0.0` and `5.0`.


### Class: `vehicle_spawner_octane_device`
Inherits from: `vehicle_spawner_device`

Spawns a lightweight vehicle made for defying gravity with its rocket boosting, jumping, and aerial maneuverability capabilities.


### Class: `vehicle_spawner_hammerhead_choppa_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Hammerhead Choppa to be configured and spawned.


### Class: `vehicle_spawner_dirtbike_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a dirtbike to be configured and spawned.


### Class: `vehicle_spawner_armored_battle_bus_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows an armored battle bus to be configured and spawned.


### Class: `vehicle_spawner_helicopter_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a helicopter to be configured and spawned.


### Class: `vehicle_spawner_siege_cannon_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a siege cannon to be configured and spawned.


### Class: `vehicle_spawner_ufo_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a UFO to be configured and spawned.


### Class: `vehicle_spawner_nitro_drifter_sedan_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Nitro Drifter sedan to be configured and spawned.


### Class: `vehicle_spawner_heavy_turret_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows an anti-vehicle turret to be configured and spawned.


### Class: `vehicle_spawner_sportbike_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a sportbike to be configured and spawned.


### Class: `vehicle_spawner_valet_suv_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a valet SUV to be configured and spawned.


### Class: `vehicle_spawner_tank_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a tank to be configured and spawned.


### Class: `nitro_barrel_spawner_device`
Inherits from: `creative_device_base`

Used to create an environmental prop that applies Nitro to those around it when it is destroyed.

**Functions:**

- **`Enable()`**: `void`
  > Enables and shows the barrel.Enabling the device when it's disabled will spawn a new barrel.

- **`Disable()`**: `void`
  > Disables and hides the barrel.Disabling the device will remove an existing barrel and reset the respawn delay.

- **`IsEnabled()`**
  > Succeeds if the barrel is enabled and visible.

- **`SetLaunchForceMultiplier(LaunchForceMultiplier:float)`**: `void`
  > Sets the multiplier applied to the force used when launching.This is clamped between `0.25` and `2.0`.

- **`GetLaunchForceMultiplier()`**: `float`
  > Returns the force multiplier to launch the barrel.

- **`AllowRespawn()`**: `void`
  > Allows the barrel to respawn after it explodes, waiting *RespawnDelay* seconds.

- **`DisallowRespawn()`**: `void`
  > Prevents the barrel from respawning.The *RespawnDelay* countdown will not start. If the countdown has already started, the barrel will not respawn when it ends.

- **`IsRespawnAllowed()`**
  > Succeeds if the barrel has respawn allowed.

- **`SetRespawnDelay(RespawnDelay:float)`**: `void`
  > Sets the delay time to respawn the barrel, clamped between `0.0` and `1000.0` seconds.This will override the delay timer if set during the delay countdown.

- **`GetRespawnDelay()`**: `float`
  > Returns the delay between exploding and respawning (if allowed), in seconds.


### Class: `vehicle_spawner_getaway_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a GetAway Car to be configured and spawned.


### Class: `earth_sprite_device`
Inherits from: `creative_device_base, enableable`

Use to create a sprite that players can trade in a weapon for a random legendary weapon or a custom item list.

**Functions:**

- **`Enable()`**: `void`
  > Enable the device, and resets all trade counts the Sprite is tracking.

- **`Disable()`**: `void`
  > Disable the device.

- **`IsEnabled()`**
  > Succeeds if the device is enabled, fails if it's disabled.

- **`EnableItemGranting()`**: `void`
  > Enable the device’s ability to grant items.

- **`DisableItemGranting()`**: `void`
  > Disable the device’s ability to grant items. Can still interact and consume weapons.

- **`Hide()`**: `void`
  > Makes the Earth Sprite invisible.

- **`Show()`**: `void`
  > Makes the Earth Sprite visible.

- **`EnableTradingForPlayer(Agent:agent)`**: `void`
  > Allows a `agent` to trade, and will reset the `agent`'s trade count for this Sprite.

- **`DisableTradingForPlayer(Agent:agent)`**: `void`
  > Prevents the `agent` from trading.


### Class: `rift_point_volume_device`
Inherits from: `creative_device_base, enableable`

The Rift Point volume is used to interface with and manage the Rift Point item,
and provides an area that enables players to plant the item to create search and destroy style gameplay.

**Functions:**

- **`IsInVolume(Agent:agent)`**
  > Is true when `Agent` is in the volume.

- **`GetAgentsInVolume()`**: `[]agent`
  > Returns an array of agents that are currently occupying the volume.

- **`Enable()`**: `void`
  > Enables the device, allowing the Rift Point to be planted.

- **`Disable()`**: `void`
  > Disables the device, preventing the Rift Point from being planted.

- **`IsEnabled()`**
  > Succeeds if the component is enabled, fails if it’s disabled.


### Class: `vehicle_spawner_war_bus_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a war bus to be configured and spawned.


### Class: `wilds_plant_device`
Inherits from: `creative_device_base`

Used to create plants with explosive pods that players can detonate and launch.

**Functions:**

- **`Enable()`**: `void`
  > Enables the device to allow interaction and let it grow.

- **`Disable()`**: `void`
  > Disables the device to prevent interaction and growth.

- **`Grow()`**: `void`
  > Grows the plant if the device is enabled. If *Infinite Regrowths* is `false`, this is limited by *Maximum Regrowths*.

- **`Explode()`**: `void`
  > Detonates the plant if the device is enabled.

- **`SetInfiniteRegrowths(InfiniteRegrowths:logic)`**: `void`
  > Sets whether the plant can always regrow after launching a projectile or being destroyed.

- **`SetMaximumRegrowths(MaximumRegrowths:int)`**: `void`
  > Sets how many times the plant can regrow after launching a projectile or being destroyed.
  > * This applies across the device’s entire lifetime and is unaffected by *Enable* and *Disable*.
  > * This value is clamped.


### Class: `grind_rail_device`
Inherits from: `creative_device_base`

Used to create customizable Grind Rails.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device, letting players grind on the rail.

- **`Disable()`**: `void`
  > Disables this device, preventing players from grinding on the rail.

- **`SetRailColor(Color:color)`**: `void`
  > Sets the color of the Grind Rail.

- **`Hide()`**: `void`
  > Hides the track. Players can still grind on the track if it is enabled.

- **`Show()`**: `void`
  > Make this track visible.


### Class: `vine_rail_device`
Inherits from: `creative_device_base`

Used to create a customizable vine version of the Grind Rails.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device, letting players grind on the vines.

- **`Disable()`**: `void`
  > Disables this device, preventing players from grinding on the vines.

- **`Hide()`**: `void`
  > Hides the track. Players can still grind on the track if it is enabled.

- **`Show()`**: `void`
  > Make this track visible.


### Class: `npc_spawner_device`
Inherits from: `creative_device_base`

Used to spawn NPCs made with Character Definition asset.

**Functions:**

- **`Enable()`**: `void`
  > Enables this device. Characters will start to spawn.

- **`Disable()`**: `void`
  > Disables this device. Characters will despawn if *Despawn AIs When Disabled* is set.

- **`Reset()`**: `void`
  > Resets the spawn count allowing spawning of a new batch of characters.

- **`Spawn()`**: `void`
  > Tries to spawn a character.

- **`DespawnAll(Instigator:?agent)`**: `void`
  > Despawns all characters. If set, `Instigator` will be considered as the eliminator of those characters.

- **`GetAgents()`**: `[]agent`
  > Get all agents created by this device.


### Class: `healing_cactus_device`
Inherits from: `creative_device_base`

Use to create a cactus with healing fruits that can be burst to heal nearby players.

**Functions:**

- **`Enable()`**: `void`
  > Enables the device to allow interaction and let it grow.

- **`Disable()`**: `void`
  > Disables the device to prevent interaction and growth.

- **`Grow()`**: `void`
  > Grows the plant if the device is enabled. If `Infinite Regrowths` is `false`, this is limited by `Maximum Regrowths`.
  > If someone is too close, the plant won't grow until they move away.

- **`Burst(Agent:agent)`**: `void`
  > Burst the plant if the device is enabled, passing in the triggering `agent`.
  > If there is no triggering `agent`, players will only be healed if `Heal Targets` is set to `Everyone`.

- **`Burst()`**: `void`
  > Burst the plant if the device is enabled, passing in the triggering `agent`.
  > If there is no triggering `agent`, players will only be healed if `Heal Targets` is set to `Everyone`.


### Class: `scout_spire_device`
Inherits from: `creative_device_base, has_spire_functionality`

A boss-like environmental encounter that will attack players with different abilities

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `ActivationDistance` | `float` | Determines the distance where approaching players activate the Spire. * Values are clamped between `500.0` and `10000.0` cm |
| `MaxHealth` | `float` | The maximum health of this Spire. |
| `Health` | `float` | The Spire's current health. Clamped between 0 and `MaxHealth`.  * Setting this value does nothing if the Spire is destroyed. |
| `ShowMapIcon` | `logic` | Determines if a Spire-specific icon should be displayed on the map while the Spire is spawned. |
| `IsShieldActive` | `logic` | If the invulnerable shield for this Spire is active. While active, the Spire cannot take damage.  * Setting this value does nothing if the Spire is destroyed. |
| `LaserAttackDamageToPlayers` | `float` | Determines how much total damage the laser attack does to players.  * Values are clamped between `0.0` and `10000.0` |
| `LaserAttackDamageToVehicles` | `float` | Determines how much total damage the laser attack does to vehicles.  * Values are clamped between `0.0` and `10000.0` |
| `LaserAttackDamageToBuildings` | `float` | Determines how much total damage the laser attack does to buildings.  * Values are clamped between `0.0` and `10000.0` |
| `LaserAttackDamageToWildlife` | `float` | Determines how much total damage the laser attack does to wildlife.  * Values are clamped between `0.0` and `10000.0` |
| `LaserAttackDamageToCreatures` | `float` | Determines how much total damage the laser attack does to creatures.  * Values are clamped between `0.0` and `10000.0` |
| `LaserAttackDamageToGuards` | `float` | Determines how much total damage the laser attack does to guards.  * Values are clamped between `0.0` and `10000.0` |
| `LaserChargeTime` | `float` | Determines the time it takes for the Spire to charge up its laser attack.  * Values are clamped between `0.5` and `60.0` |
| `LaserCooldownTime` | `float` | Determines the amount of time that the Spire must wait to use the laser attack after previously using it.  * Values are clamped between `0.5` and `60.0` |
| `LaserHorizontalImpulseForce` | `float` | Determines the multiplicative horizontal force of the impulse applied to targets of the laser attack based on distance.  * Values are clamped between `0.0` and `10000.0` |
| `LaserVerticalImpulseForce` | `float` | Determines the multiplicative vertical force of the impulse applied to targets of the laser attack based on distance.  * Values are clamped between `0.0` and `10000.0` |
| `LaserAdditionalVerticalImpulseForce` | `float` | Determines the additive vertical force of the impulse applied to targets of the laser attack.  * Values are clamped between `0.0` and `10000.0` |
| `LasersPerCharge` | `int` | Determines the number of targets the Spire can shoot lasers at per charged attack.  * Values are clamped between `1` and `50` |
| `LaserEffectRadius` | `float` | Determines the radius of the blast from where the laser hits.  * Values are clamped between `100.0` and `1000.0` |

**Functions:**

- **`Enable()`**: `void`
  > Enable the device, causing the Spire to become activated when players are within the `Activation Distance`.
  > * Does nothing if the Spire is destroyed or already enabled.

- **`Disable()`**: `void`
  > Disable the device which causes the Spire to become deactivated, stopping the behaviors and attacks, as well as preventing activation when players are within the `Activation Distance`. 
  > * Does nothing if the Spire is destroyed or already disabled.

- **`IsEnabled()`**
  > Succeeds if the Spire is enabled and fails if it is disabled.
  > * While disabled, the Spire is inactive: it will not react to players or take damage. 
  > * If the Spire is currently despawned, this function instead reports the enabled state the Spire will have the next time it is spawned.

- **`IsActivated()`**
  > If this Spire is currently activated.
  > * Succeeds if activated. Fails if deactivated 
  > * An activated Spire will react to enemies and take damage * Becomes activated from being enabled and players entering the `Activation Distance`

- **`Spawn()`**: `void`
  > Spawns the Spire, causing it to become visible and enabling collision 
  > *  Does nothing if the Spire is already spawned or destroyed.

- **`IsSpawned()`**
  > Succeeds if this Spire is in a spawned state. Fails if the Spire is destroyed or has not spawned.

- **`Destroy()`**: `void`
  > Sets the Spire's health to zero, destroying it. 
  > *  Does nothing if the Spire has not spawned or is already destroyed.

- **`IsDestroyed()`**
  > Succeeds if this Spire's health has reached 0. Fails otherwise.

- **`Reset()`**: `void`
  > Resets the Spire to its initial state.

- **`Despawn()`**: `void`
  > Hides the spire immediately without playing any vfx 
  > * Does nothing if the Spire is already destroyed or despawned.


### Class: `cinematic_sequence_device`
Inherits from: `creative_device_base`

Used to trigger level sequences that allow coordination of cinematic animation, transformation, and audio tracks.

**Functions:**

- **`Play()`**: `void`
  > Plays the sequence. This will only work when the device is set to *Everyone*

- **`Play(Agent:agent)`**: `void`
  > Plays the sequence. An instigating 'Agent' is required when the device is set to anything except *Everyone*.

- **`PlayReverse()`**: `void`
  > Plays the sequence in reverse. This will only work when the device is set to *Everyone*

- **`PlayReverse(Agent:agent)`**: `void`
  > Plays the sequence in reverse. An instigating 'Agent' is required when the device is set to anything except *Everyone*.

- **`Stop()`**: `void`
  > Stops the sequence.

- **`Stop(Agent:agent)`**: `void`
  > Stops the sequence. An instigating 'Agent' is required when the device is set to anything except *Everyone*.

- **`GoToEndAndStop()`**: `void`
  > Go to the end and stop the sequence.

- **`GoToEndAndStop(Agent:agent)`**: `void`
  > Go to the end and stop the sequence. An instigating 'Agent' is required when the device is set to anything except *Everyone*.

- **`Pause()`**: `void`
  > Pauses the sequence.

- **`Pause(Agent:agent)`**: `void`
  > Pauses the sequence. An instigating 'Agent' is required when the device is set to anything except *Everyone*.

- **`TogglePause()`**: `void`
  > Toggles between `Play` and `Stop`.

- **`TogglePause(Agent:agent)`**: `void`
  > Toggles between `Play` and `Stop`. An instigating 'Agent' is required when the device is set to anything except *Everyone*.

- **`SetPlaybackFrame(PlaybackFrame:int)`**: `void`
  > Set the playback position (in frames) of the sequence.

- **`GetPlaybackFrame()`**: `int`
  > Returns the playback position (in frames) of the sequence.

- **`SetPlaybackTime(PlaybackTime:float)`**: `void`
  > Set the playback position (in time/seconds) of the sequence.

- **`GetPlaybackTime()`**: `float`
  > Returns the playback position (in time/seconds) of the sequence.

- **`SetPlayRate(PlayRate:float)`**: `void`
  > Set the playback rate of the sequence.

- **`GetPlayRate()`**: `float`
  > Returns the playback rate of the sequence.


### Class: `vehicle_spawner_rocketracing_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows a Rocket Racing Vehicle to be configured and spawned.


### Class: `bank_vault_device`
Inherits from: `creative_device_base, bank_vault_interface`

A vault door that requires a start of a sequence to damage a number of weakpoints to open.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `RequireThermite` | `logic` | Whether the player needs thermite when interacting with the door to start the vault opening sequence. |
| `WeakpointDamagePerSecond` | `float` | Damage dealt to the active weakpoint each second. Negative numbers heal the weakpoint. Weakpoints can only be damaged while the vault sequence is active. |
| `WeakpointTakesExternalDamage` | `logic` | Whether the weakpoint takes damage from weapons and items while vault sequence is active. |
| `MaxWeakpointHealth` | `float` | The max health of this device's weakpoints. |

**Functions:**

- **`Enable()`**: `void`
  > Enable the device.

- **`Disable()`**: `void`
  > Disable the device. Pauses vault sequence.

- **`IsEnabled()`**
  > Succeeds if the device is enabled, fails if it's disabled.

- **`ForceOpen()`**: `void`
  > Destroys the remaining weakpoints and opens the vault door. Requires the device to be enabled.

- **`StartSequence()`**: `void`
  > Begin the sequence of events to open the vault door without thermite, or unpauses the sequence if it was paused. Requires the device to be enabled. Weakpoints can only be damaged while the vault sequence is active.

- **`PauseSequence()`**: `void`
  > Disable the weakpoint vulnerability and freeze the progress of each one. Weakpoints can only be damaged while the vault sequence is active.

- **`Reset()`**: `void`
  > Restores vault to default state, deactivates the device, and heals all weakpoints to max health. Requires the device to be enabled.

- **`IsSequenceActive()`**
  > Whether the vault sequence is currently active and not paused.

- **`DestroyActiveWeakpoint()`**: `void`
  > Destroy the active weakpoint. Requires the device to be enabled. Must have active weakpoint.

- **`RestoreActiveWeakpoint()`**: `void`
  > Restores the active weakpoint to full health. Requires the device to be enabled. Must have active weakpoint.

- **`GetActiveWeakpointIndex()`**
  > Gets the active weakpoint's index starting at `0`, regardless of device's enabled state. Returns false if there is no active weakpoint, such as when the sequence is not active or directly after a weakpoint is destroyed.

- **`GetWeakpointCount()`**: `int`
  > Gets the total number of weakpoints.

- **`GetActiveWeakpointHealth()`**
  > Get active weakpoint's health. If there is no active weakpoint, returns false.

- **`SetActiveWeakpointHealth(NewHealth:float)`**: `void`
  > Set active weakpoint's health. Setting it to `0.0` will destroy the weakpoint. Clamps to maximum of WeakpointMaxHealth.


### Class: `overlord_spire_device`
Inherits from: `creative_device_base, has_spire_functionality`

A boss-like environmental encounter that will attack players with different abilities

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `ActivationDistance` | `float` | Determines the distance where approaching players activate the Spire. * Values are clamped between `500.0` and `10000.0` cm |
| `MaxHealth` | `float` | The maximum health of this Spire. |
| `Health` | `float` | The Spire's current health. Clamped between 0 and `MaxHealth`.  * Setting this value does nothing if the Spire is destroyed. |
| `ShowMapIcon` | `logic` | Determines if a Spire-specific icon should be displayed on the map while the Spire is spawned |
| `MinimumTimeBetweenAbilities` | `float` | Determines the minimum amount of time that the Spire must wait to use another ability after previously using one  * The actual time to wait after each ability is chosen at random between this value and MaximumTimeBetweenAbilities  * This is effectively a global cooldown across all abilities.  * Values are clamped between `0.0` and `60.0` seconds |
| `MaximumTimeBetweenAbilities` | `float` | Determines the maximum amount of time that the Spire must wait to use another ability after previously using one  * The actual time to wait after each ability is chosen at random between this value and MinimumTimeBetweenAbilities  * This is effectively a global cooldown across all abilities.  * Values are clamped between `0.0` and `60.0` seconds |
| `IsBeamAttackEnabled` | `logic` | Determines if the Spire is able to use the beam attack. Setting this to false will not interrupt the attack if it is currently in progress. |
| `BeamCooldownTime` | `float` | Determines the amount of time that the Spire must wait to use the beam attack after previously using it * Values are clamped between `0.0` and `60.0` seconds |
| `BeamDuration` | `float` | Determines how long the Spire takes to complete the beam attack * Values are clamped between `1.0` and `60.0` seconds |
| `BeamArc` | `float` | Determines the distance/angle that the beam will travel  * Values are clamped between `0.0` and `360.0` degrees |
| `BeamDamagePerSecondToPlayers` | `float` | Determines how much total damage the beam attack does per second to players. * Values are clamped between `0.0` and `1000.0` * A portion of the damage is applied multiple times per second while a target is within the beam. |
| `BeamDamagePerSecondToVehicles` | `float` | Determines how much total damage the beam attack does per second to vehicles. * Values are clamped between `0.0` and `1000.0` * A portion of the damage is applied multiple times per second while a target is within the beam. |
| `BeamDamagePerSecondToBuildings` | `float` | Determines how much total damage the beam attack does per second to buildings. * Values are clamped between `0.0` and `1000.0` * A portion of the damage is applied multiple times per second while a target is within the beam. |
| `BeamDamagePerSecondToWildlife` | `float` | Determines how much total damage the beam attack does per second to wildlife. * Values are clamped between `0.0` and `1000.0` * A portion of the damage is applied multiple times per second while a target is within the beam. |
| `BeamDamagePerSecondToCreatures` | `float` | Determines how much total damage the beam attack does per second to creatures. * Values are clamped between `0.0` and `1000.0` * A portion of the damage is applied multiple times per second while a target is within the beam. |
| `BeamDamagePerSecondToGuards` | `float` | Determines how much total damage the beam attack does per second to guards. * Values are clamped between `0.0` and `1000.0` * A portion of the damage is applied multiple times per second while a target is within the beam. |
| `IsHomingProjectileAttackEnabled` | `logic` | Determines if the Spire is able to use the homing projectile attack. Setting this to false will not interrupt the attack if it is currently in progress. |
| `NumberOfHomingProjectiles` | `int` | Determines the number of homing projectiles that can be fired per attack. * Values are clamped between `1` and `20` projectiles |
| `HomingProjectileMaxSpeed` | `float` | Determines the maximum speed that homing projectiles can accelerate to. * Values are clamped between `100.0` and `5000.0` meters per second |
| `HomingProjectileCooldownTime` | `float` | Determines the amount of time that the Spire must wait to use the homing projectile attack after previously using it * Values are clamped between `0.0` and `60.0` seconds |
| `HomingProjectileDamageToPlayers` | `float` | Determines how much total damage the homing projectile attack does to players. * Values are clamped between `0.0` and `10000.0` |
| `HomingProjectileDamageToVehicles` | `float` | Determines how much total damage the homing projectile attack does to vehicles. * Values are clamped between `0.0` and `10000.0` |
| `HomingProjectileDamageToBuildings` | `float` | Determines how much total damage the homing projectile attack does to buildings. * Values are clamped between `0.0` and `10000.0` |
| `HomingProjectileDamageWildlife` | `float` | Determines how much total damage the homing projectile attack does to wildlife. * Values are clamped between `0.0` and `10000.0` |
| `HomingProjectileDamageCreatures` | `float` | Determines how much total damage the homing projectile attack does to creatures. * Values are clamped between `0.0` and `10000.0` |
| `HomingProjectileDamageToGuards` | `float` | Determines how much total damage the homing projectile attack does to guards. * Values are clamped between `0.0` and `10000.0` |
| `IsSlamAttackEnabled` | `logic` | Determines if the Spire is able to use the slam attack. Setting this to false will not interrupt the attack if it is currently in progress. |
| `SlamCooldownTime` | `float` | Determines the amount of time the Spire must wait to use the slam attack after previously using it * Values are clamped between `0.0` and `60.0` seconds |
| `SlamInitialRadius` | `float` | Determines the radius that the slam attack initially affects before the shockwave spreads. * Values are clamped between `100.0` and `1000.0` meters |
| `SlamShockwaveMaxRadius` | `float` | Determines the maximum radius that the slam attack's shockwave can spread * Values are clamped between `100.0` and `5000.0` meters |
| `SlamShockwaveDuration` | `float` | Determines the time it takes for the slam attack's shockwave to reach the maximum radius. * Values are clamped between `1.0` and `30.0` seconds |
| `SlamRecoveryTime` | `float` | Determines the amount of time it takes for the Spire to recover from the slam attack. * Values are clamped between `0.0` and `60.0` seconds * The higher the value, the longer the weakpoint is exposed. |
| `SlamAttackDamageToPlayers` | `float` | Determines how much total damage the slam attack does to players. * Values are clamped between `0.0` and `10000.0` |
| `SlamAttackDamageToVehicles` | `float` | Determines how much total damage the slam attack does to vehicles. * Values are clamped between `0.0` and `10000.0` |
| `SlamAttackDamageToBuildings` | `float` | Determines how much total damage the slam attack does to buildings. * Values are clamped between `0.0` and `10000.0` |
| `SlamAttackDamageWildlife` | `float` | Determines how much total damage the slam attack does to wildlife. * Values are clamped between `0.0` and `10000.0` |
| `SlamAttackDamageCreatures` | `float` | Determines how much total damage the slam attack does to creatures. * Values are clamped between `0.0` and `10000.0` |
| `SlamAttackDamageToGuards` | `float` | Determines how much total damage the slam attack does to guards. * Values are clamped between `0.0` and `10000.0` |
| `IsScreamAttackEnabled` | `logic` | Determines if the Spire is able to perform the scream attack.  * The scream is an ability used when the spire drops below a health threshold. It performs an animation and events can be hooked up to it for things like spawning a wave of Guards to fight for it.  * Setting this to false will not interrupt the ability if it is currently in progress. |
| `WaitForAllProjectilesToSpawnBeforeNextAttack` | `logic` | Succeeds if the Spire must wait until all projectiles have spawned before moving on to the next attack  * Fails if the Spire will move on to the next attack when it finishes the spawning animation.  * This setting is useful to make the encounter more challenging by allowing the Spire to shoot a large number of homing projectiles and to move on to another attack while they are still spawning |

**Functions:**

- **`Enable()`**: `void`
  > Enable the device, causing the Spire to become activated when players are within the `Activation Distance`.
  > * Does nothing if the Spire is destroyed or already enabled.

- **`Disable()`**: `void`
  > Disable the device which causes the Spire to become deactivated, stopping the behaviors and attacks, as well as preventing activation when players are within the `Activation Distance`. 
  > * Does nothing if the Spire is destroyed or already disabled.

- **`IsEnabled()`**
  > Succeeds if the device is enabled. Fails if the Spire is disabled. While disabled, the Spire is deactivated and will not react to approaching players, nor take damage.

- **`IsActivated()`**
  > If this Spire is currently activated.
  > * Succeeds if activated. Fails if deactivated 
  > * An activated will react to enemies and take damage * Becomes activated from being enabled and players entering the `Activation Distance`

- **`Spawn()`**: `void`
  > Spawns the Spire, causing it to become visible and enabling collision 
  > *  Does nothing if the Spire is already spawned or destroyed

- **`IsSpawned()`**
  > Succeeds if this Spire is in a spawned state. Fails if the Spire is destroyed or has not spawned.

- **`Destroy()`**: `void`
  > Sets the Spire's health to zero, destroying it. 
  > *  Does nothing if the Spire has not spawned or is already destroyed.

- **`IsDestroyed()`**
  > Succeeds if this Spire's health has reached 0. Fails otherwise

- **`Reset()`**: `void`
  > Resets the Spire to its initial state.

- **`SetTarget(TargetAgent:?agent)`**: `void`
  > Sets the main target of the Spire, causing the Spire to focus attacks on the 'TargetAgent' while they are within the `Activation Distance`. 
  > * `TargetAgent` is an invalid `agent`, this function will clear the target.

- **`ClearTarget()`**: `void`
  > Removes the target set from `SetTarget` and allows the Spire to return to its normal targeting pattern

- **`ShowClouds()`**: `void`
  > Fades in the preview clouds above where the Spire spawns.

- **`HideClouds()`**: `void`
  > Fades out the preview clouds above where the Spire spawns.


### Class: `wildlife_spawner_device`
Inherits from: `creative_device_base`

Used to customize the properties of NPCs spawned by this device.
Changing properties will only affect newly spawned wildlife creatures.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `Damage` | `?float` | If a value is given, the `Damage` value of the wildlife creature is overridden. If an override is not specified, the default `Damage` of the wildlife creature is used. This value is clamped between 1.0 and 500.0. |
| `DamageToPlayer` | `?float` | If a value is given, the `Damage` value of the wildlife creature is overridden when damaging players. If an override is not specified, the default `Damage` of the wildlife creature is used. This value is clamped between 1.0 and 500.0. |
| `DamageToEnvironment` | `?float` | If a value is given, the `Damage` value of the wildlife creature is overridden when damaging the environment. If an override is not specified, the default `Damage` of the wildlife creature is used. This value is clamped between 1.0 and 500.0. |
| `SpeedMultiplier` | `float` | If a value is given, the `SpeedMultiplier` value is applied to the default speed of the wildlife creature. If an override is not specified, the wildlife creature moves at its default speed. This value is clamped between 0.1 and 2.0. |
| `TamedFollowDistance` | `?float` | Distance in meters from the player who tamed it that the wildlife creature will try to stay within. If a value is given, the `TamedFollowDistance` value of the wildlife creature is overridden. If an override is not specified, the default `TamedFollowDistance` of the wildlife creature is used. This value is clamped between 2.0 and 30.0. |
| `WanderRange` | `?float` | Distance in meters from its spawn position from which the wildlife creature will peacefully roam. If a value is given, the `WanderRange` value of the wildlife creature is overridden. If an override is not specified, the default `WanderRange` of the wildlife creature is used. This value is clamped between 10.0 and 100.0. |
| `Invincible` | `logic` | Whether the NPC can receive damage. |
| `MaxHealth` | `?float` | If a value is given, the `MaxHealth` value of the wildlife creature is overridden. If an override is not specified, the default Health of the wildlife creature is used. This value is clamped between 1.0 and 10000.0. |
| `InitialEnergy` | `int` | The amount of riding energy the wildlife creature spawns with. This value is clamped between 0 and 100. |
| `MaxEnergy` | `int` | The maximum riding energy the wildlife creature spawns with. This value is clamped between 0 and 100. |
| `EnergyRestorationAmount` | `int` | The amount of riding energy that is restored when the `RestoreEnergy` function is called. This value is clamped between 0 and 100. |
| `EnergyConsumptionAmount` | `int` | The amount of riding energy that is consumed when the `ConsumeEnergy` function is called. This value is clamped between 0 and 100. |
| `CanTame` | `logic` | If true and the wildlife creature supports being tamed, agents can tame the NPC. |
| `CanRide` | `logic` | If true, agents can ride the wildlife creature. |
| `PreventDismount` | `logic` | If true, agents cannot manually use the interact action to dismount from the wildlife creature. |

**Functions:**

- **`Enable()`**: `void`
  > Enables this device.

- **`Disable()`**: `void`
  > Disables this device.

- **`Reset()`**: `void`
  > Resets the count on the *Total Spawn Count* option.

- **`Spawn()`**: `void`
  > Spawns wildlife from this device. If spawn count is exceeded the oldest wildlife will be eliminated.

- **`Despawn(Agent:agent)`**: `void`
  > Despawns wildlife. `Agent` is marked as the one who eliminated the wildlife.

- **`DestroySpawner(Agent:agent)`**: `void`
  > Destroys this device, marking `Agent` as the destroyer of the device.

- **`Tame(Agent:agent)`**: `void`
  > Tames wildlife, making them AI partners of `Agent`.

- **`Untame(Agent:agent)`**: `void`
  > Untames any tamed wildlife that belong to `Agent`.

- **`UntameAll()`**: `void`
  > Untames all wildlife.

- **`Ride(Agent:agent)`**: `void`
  > Teleports `Agent` to the nearest wildlife, then `Agent` mounts that wildlife.

- **`Dismount(Agent:agent)`**: `void`
  > Dismounts `Agent` from wildlife.

- **`DismountAll()`**: `void`
  > Dismounts all `agent`s from wildlife.

- **`RestoreEnergy(Agent:agent)`**: `void`
  > Restores energy to wildlife belonging to `Agent` by *Energy Restore Amount*.

- **`RestoreEnergyForAll()`**: `void`
  > Restores energy to wildlife by *Energy Restore Amount*.

- **`ConsumeEnergy(Agent:agent)`**: `void`
  > Consumes energy from wildlife belonging to `Agent` by *Energy Consume Amount*.

- **`ConsumeEnergyForAll()`**: `void`
  > Consumes energy from wildlife by *Energy Consume Amount*.

- **`GetSpawnLimit()`**: `int`
  > Returns the spawn limit of the device.

- **`GetAgents()`**: `[]agent`
  > Get all agents created by this device.


### Class: `vehicle_spawner_armored_transport_device`
Inherits from: `vehicle_spawner_device`

Specialized `vehicle_spawner_device` that allows an armored transport to be configured and spawned.


### Class: `hive_stash_device`
Inherits from: `creative_device_base, enableable, healthful`

A strange organic object that may have something or someone inside of it.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `ShouldKeepLinkOnReset` | `logic` | Whether to keep or clear a spawner link when *Reset* is called. Links can always be cleared with *ClearSpawnerLink*. * `true` by default. |
| `ShouldPlayRescuedAnimation` | `logic` | Whether an `agent` spawned from registered data or teleported by *FreeAgent* plays a short animation to get them off the hive stash. * The animation may not work properly on skeletons other than the average player skeleton. * `true` by default. |
| `CanBeDamaged` | `logic` | Whether the hive stash can be damaged. * `true` by default. |
| `CanDropItems` | `logic` | Whether the hive stash drops items when opened. This can happen in addition to an `agent` being rescued. * `true` by default. |
| `InteractTextOverride` | `message` | If set, this overrides the text shown when interacting while the hive stash is closed. |
| `HiveStashStyle` | `hive_stash_style` | Determines what players can see inside the hive stash, as well as its interaction text. This does not affect what happens when it opens. * `Empty` shows nothing and says `Break Open`. * `Loot` shows a chest and says `Break Open`. * `Trapped` shows a floating character and says `Rescue`. |

**Functions:**

- **`Enable()`**: `void`
  > Enable the device, allowing players to interact with it.

- **`Disable()`**: `void`
  > Disable the device, preventing players from interacting with it. Changes to health and state, such as those caused by damage, can still be applied.

- **`IsEnabled()`**
  > Succeeds if the device is enabled, fails if it's disabled.

- **`GetHealth()`**: `float`
  > Get the device's current health.

- **`SetHealth(Health:float)`**: `void`
  > Set the device's current health.

- **`GetMaxHealth()`**: `float`
  > Get the device's current maximum health.

- **`SetMaxHealth(MaxHealth:float)`**: `void`
  > Set the device's current maximum health.

- **`SetLinkedSpawnerFromAgent(Agent:agent)`**
  > If `Agent` was spawned by a `guard_spawner_device` or `npc_spawner_device`, link the hive stash to that spawner. This overrides the hive stash's existing link if one exists.
  > * Fails if `Agent` is not from a `guard_spawner_device` or `npc_spawner_device`, or if `Agent` was already eliminated.
  > * If the hive stash opens with a linked spawner, trigger the spawner and rescue the resulting `agent` from the hive stash.
  > * The rescued `agent` respects its spawner's events, functions, spawn count, and spawn limits.

- **`SetLinkedSpawner(GuardSpawner:guard_spawner_device)`**: `void`
  > Link the hive stash to `GuardSpawner`. This overrides the hive stash's existing link if one exists.
  > * If the hive stash opens with a linked spawner, trigger the spawner and rescue the resulting `agent` from the hive stash.
  > * The rescued `agent` respects its spawner's events, functions, spawn count, and spawn limits.

- **`SetLinkedSpawner(NPCSpawner:npc_spawner_device)`**: `void`
  > Link the hive stash to `NPCSpawner`. This overrides the hive stash's existing link if one exists.
  > * If the hive stash opens with a linked spawner, trigger the spawner and rescue the resulting `agent` from the hive stash.
  > * The rescued `agent` respects its spawner's events, functions, spawn count, and spawn limits.

- **`ClearSpawnerLink()`**: `void`
  > Clear the link between the hive stash and a spawner device.

- **`HasLinkedSpawner()`**
  > Succeeds if the device currently has a linked spawner, fails otherwise.

- **`Open()`**: `void`
  > Open the hive stash. If a spawner is linked, trigger it and rescue the resulting `agent` from the hive stash.
  > * When the `agent` is rescued, if *ShouldPlayRescuedAnimation* is `true`, they will play a short animation to get off the hive stash.

- **`IsOpen()`**
  > Succeeds if the hive stash is currently open, fails otherwise.

- **`RescueAgent(Agent:agent)`**: `void`
  > Teleport `Agent` to the hive stash. If *ShouldPlayRescuedAnimation* is `true`, they will play a short animation to get off the hive stash.
  > * If the hive stash is closed, it will burst open first, ignoring a linked spawner. This will not clear a linked spawner.
  > * Has no effect if `Agent` cannot be teleported for any reason, such as not being in the game anymore.

- **`Reset()`**: `void`
  > Reset the hive stash. This closes it, sets it to full health, and sets *ShouldPlayRescuedAnimation*, *CanBeDamaged*, *CanDropItems*, *InteractTextOverride*, and *HiveStashStyle* to their initial values.
  > * This can also clear the link to a spawner depending on *ShouldKeepLinkOnReset*. 
  > * The hive stash will not reset if the rescue animation is currently playing.


### Class: `supply_drop_spawner_device`
Inherits from: `creative_device_base`

Used to spawn and configure an aerial supply drop that can provide players with customized weapons/supplies.

**Functions:**

- **`Spawn(Agent:agent)`**: `void`
  > Spawns a supply drop provided one hasn't already spawned. *Owning Team* is set to `Agent`'s team.

- **`Spawn()`**: `void`
  > Spawns a supply drop provided one hasn't already spawned.

- **`DestroyBalloon()`**: `void`
  > Destroys the balloon and causes the supply crate to freefall.

- **`Open(Agent:agent)`**: `void`
  > Opens the supply crate, ignoring the locked or unlocked state. `Agent` acts as the instigator of the open action.

- **`Lock()`**: `void`
  > Locks the supply crate so `agent`s cannot open it.

- **`Unlock()`**: `void`
  > Unlocks the supply crate so `agent`s can open it.

- **`DestroySpawnedDrops()`**: `void`
  > Destroys supply drops spawned by this device.


### Class: `hero_chest_device`
Inherits from: `creative_device_base, enableable`

An indestructible chest that can be locked and unlocked.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `ChestRank` | `hero_chest_rank` | Determines the hologram that appears above the chest, as well as the loot the chest contains. * From low to high, the ranks are C, B, A, and S. |
| `ShowHologram` | `logic` | Whether to show the rank hologram while the chest is closed. |
| `LockedLabel` | `message` | Main text shown when interacting while the chest is locked. * The default is 'Rank X Chest' where X is the value of *Rank*. |
| `LockedSublabel` | `message` | Additional text shown when interacting while the chest is locked. * By default, this says 'Unable to open'. |
| `LockedDescription` | `message` | Descriptive text shown when interacting while the chest is locked. * By default, this says 'You cannot open this right now.'. |

**Functions:**

- **`Enable()`**: `void`
  > Enable the device, allowing interaction.

- **`Disable()`**: `void`
  > Disable the device. While disabled, the chest can't be interacted with.

- **`IsEnabled()`**
  > Succeeds if the device is enabled, fails if it's disabled.

- **`Open()`**: `void`
  > Open the chest.

- **`IsOpen()`**
  > Succeeds if the chest is currently open, fails if it's closed.

- **`LockForAll()`**: `void`
  > Lock the chest for everyone, and set this chest's default state to Locked.

- **`UnlockForAll()`**: `void`
  > Unlock the chest for everyone, and set this chest's default state to Unlocked.

- **`IsLockedForAll()`**
  > Succeeds if the chest's default locked state is Locked.
  > * The default locked state is initialized by the *Start Locked* user option and is overridden by *LockForAll* and *UnlockForAll*.

- **`Lock(Agent:agent)`**: `void`
  > Lock the chest for `Agent`. Has no effect if the chest is open.

- **`Unlock(Agent:agent)`**: `void`
  > Unlock the chest for `Agent`. Has no effect if the chest is open.

- **`IsLocked(Agent:agent)`**
  > Succeeds if the chest is locked for `Agent`.

- **`Reset()`**: `void`
  > Close the chest, refresh its loot, and set the chest to its default locked state for everyone.
  > * The default locked state is initialized by the *Start Locked* user option and is overridden by *LockForAll* and *UnlockForAll*.

- **`GetRankAsString()`**: `string`
  > Returns the chest rank as a `string`.


### Module: `CreativeAnimation`

Module import path: /Fortnite.com/Devices/CreativeAnimation


#### Class: `cubic_bezier_parameters`

A structure for defining Bezier interpolation parameters.
See https://en.wikipedia.org/wiki/B%C3%A9zier_curve for more info on Bezier curves.


#### Module: `InterpolationTypes`

Module import path: /Fortnite.com/Devices/CreativeAnimation/InterpolationTypes
Convenience interpolation modes. These built in modes are based on the CSS animation standard: https://www.w3.org/TR/css-easing-1/


#### Class: `keyframe_delta`

Instead of specifying the actual keyframe positions, we specify the keyframe *deltas*. This allows us to treat the initial position of the prop as keyframe 0 and avoid the question of how to get the prop to its initial location. For a `animation_mode.Loop` animation, the net rotation and translation must both be zero. Each delta is interpreted as a world-space transformation to be concatenated onto the previous transform(s).


#### Enum: `animation_mode`

Animation play modes.

- `OneShot`: Stop after playing the animation once.
- `PingPong`: Reverse direction after reaching the final `keyframe_delta`, then play the animation in reverse.
- `Loop`: Play the animation in a loop. This requires the animation ends exactly where it began.


#### Enum: `animation_controller_state`

`animation_controller` states.

- `InvalidObject`: The target of the animation is not an animatable prop. This could be because: * It is not a `creative_prop` that can be animated. * It was disposed or otherwise destroyed. * It has the 'Register with Structural Grid' option set in UEFN.
- `AnimationNotSet`: No animation has been successfully set via `animation_controller.SetAnimation`, or that animation has been cleared by a failed call to `animation_controller.SetAnimation`.
- `Stopped`: Animation has either never started, finished, or was explicitly stopped.
- `Playing`: Animation is playing.
- `Paused`: Animation is paused.


#### Enum: `await_next_keyframe_result`

Results for `animation_controller.AwaitNextKeyframe` function.

- `KeyframeReached`: The next keyframe has been reached successfully.
- `NotPlaying`: No animation is currently playing and this function call has returned immediately.
- `AnimationAborted`: The animation was canceled either due to the object being destroyed, becoming invalid, or because it was moved via some other API.


#### Class: `animation_controller`

Used to move and animate the position of `creative_prop` objects.
* See `creative_prop.GetAnimationController` for information on acquiring an instance of an
`animation_controller` for a given `creative_prop`.
* See `SetAnimation` for details on authoring movement and animations.

**Functions:**

- **`AwaitNextKeyframe()`**: `await_next_keyframe_result`
  > Suspends at the callsite until the next `keyframe_delta` is finished. This will also return if the animation is aborted or not playing. See `await_next_keyframe_result` if your code needs to take different paths based on why `AwaitNextKeyframe` returned.

- **`Play()`**: `void`
  > Starts or resumes playback of the animation.

- **`Pause()`**: `void`
  > Pauses the animation if it is already playing.

- **`Stop()`**: `void`
  > Stops playback and resets the animation to the first keyframe. Also resets the prop transform. Calling this method is valid while the animation is in the `Playing` or `Paused` states.

- **`GetState()`**: `animation_controller_state`
  > Returns the current state of this `animation_controller`.

- **`IsValid()`**
  > Succeeds if this `animation_controller`s target is still valid (i.e., the target has not been disposed of either via `Dispose` or through any external system.)

- **`SetAnimation(Keyframes:[]keyframe_delta, ?Mode:animation_mode)`**: `void`
  > Sets the animation for the `animation_controller`. Animations are processed in the order provided in `Keyframes`. See notes in `keyframe_delta` and `animation_mode` for more details on controlling the animations.


### Class: `creative_device`
Inherits from: `creative_object_interface`

Inherit from this to create a custom creative device. Inherited classes will appear in the UEFN content browser the next time Verse compiles. Instances of your derived `creative_device` can then be placed in the island by dragging them from the content browser into the scene.

**Functions:**

- **`OnBegin()`**: `void`
  > Override to add custom logic when the game experience begins.

- **`OnEnd()`**: `void`
  > Override to add custom logic when the game experience ends. Any coroutines spawned inside `OnEnd` may never execute.

- **`GetTransform()`**
  > Returns the transform of the `creative_device` with units in cm.

- **`TeleportTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `creative_device` to the specified `Position` and `Rotation`.

- **`TeleportTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `creative_device` to the specified location defined by `Transform`, also applies rotation and scale accordingly.

- **`MoveTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `creative_device` to the specified `Position` and `Rotation` over the specified time, in seconds. If an animation is currently playing on the `creative_device` it will be stopped and put into the `AnimationNotSet` state.

- **`MoveTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `creative_device` to the specified `Transform` over the specified time, in seconds. If an animation is currently playing on the `creative_device` it will be stopped and put into the `AnimationNotSet` state.

- **`Show()`**: `void`
  > Shows this device in the world.

- **`Hide()`**: `void`
  > Hides this device in the world.


### Class: `creative_device_base`
Inherits from: `creative_object`

Base class for creative_device.


### Class: `creative_device_asset`

Internal asset for representing creative devices.


### Class: `creative_object_interface`
Inherits from: `positional`


### Class: `creative_object`
Inherits from: `creative_object_interface`

Base class for creative devices and props.

**Functions:**

- **`GetTransform()`**
  > Returns the transform of the `creative_object` with units in cm. You must check `creative_object.IsValid` before calling this if there is a possibility the object has been disposed or destroyed by gameplay.
  > Otherwise a runtime error will result.

- **`TeleportTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `creative_object` to the specified `Position` and `Rotation`.

- **`TeleportTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `creative_object` to the specified location defined by `Transform`, also applies rotation and scale accordingly.

- **`MoveTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `creative_object` to the specified `Position` and `Rotation` over the specified time, in seconds. If an animation is currently playing on the `creative_object` it will be stopped and put into the `AnimationNotSet` state.

- **`MoveTo(Transform:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Moves the `creative_object` to the specified `Transform` over the specified time, in seconds. If an animation is currently playing on the `creative_object` it will be stopped and put into the `AnimationNotSet` state.


### Class: `creative_prop`
Inherits from: `creative_object, invalidatable`

A Fortnite prop that has been placed or spawned in the island.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `CanBeDamaged` | `logic` | Enable/disable whether this prop can be damaged. If disabled, the creative prop will not take damage from attacks. |

**Functions:**

- **`Dispose()`**: `void`
  > Destroys the `creative_prop` and remove it from the island.

- **`IsDisposed()`**
  > Succeeds if this object has been disposed of either via `Dispose()` or through an external system.

- **`IsValid()`**
  > Succeeds if this object has not been disposed of either via `Dispose()` or through an external system.

- **`SetMesh(Mesh:mesh)`**: `void`
  > Changes the Mesh used by this instance.

- **`SetMaterial(Material:material, ?Index:int = external {})`**: `void`
  > Changes the Material of the Mesh used by this instance. Optionally can specify which Mesh element index to apply the material to, otherwise defaults to the 0 (default) Mesh element

- **`Show()`**: `void`
  > Shows the `creative_prop` in the world and enable collisions.

- **`Hide()`**: `void`
  > Hides the `creative_prop` in the world and disable collisions.


### Class: `creative_prop_asset`

Asset used to spawn `creative_prop` instances.


### Enum: `spawn_prop_result`

Results for `SpawnProp`.

- `Ok`: Success.
- `UnknownError`: An unknown error occurred. If this happens frequently, contact Epic support.
- `InvalidSpawnPoint`: The spawn point contains NaN or Inf.
- `SpawnPointOutOfBounds`: The spawn point is outside the island's boundaries.
- `InvalidAsset`: The asset is not a valid `creative_prop`.
- `TooManyProps`: More props have been spawned than are permitted by the island's rules (currently 100 per script device and 200 total per island).


### Class: `device_ai_interaction_result`

Payload of `device_event_ai_interaction`.


### Class: `carryable_spawner_agent_impact_result`

Payload of `device_event_carryable_spawner_agent_impact`.


### Enum: `move_to_result`

Results for `MoveTo`.

- `DestinationReached`: The destination has been reached.
- `WillNotReachDestination`: The destination will not be reached. See debug log in UEFN for more info.


## Module: `Itemization`


### Module: `FortniteItemCategories`

Module import path: /Fortnite.com/Itemization/FortniteItemCategories


### Module: `AbsoluteDoomItems`

Module import path: /Fortnite.com/Itemization/AbsoluteDoomItems


### Module: `BallisticItems`

Module import path: /Fortnite.com/Itemization/BallisticItems


### Module: `CH4S1Items`

Module import path: /Fortnite.com/Itemization/CH4S1Items


### Module: `CH6MS2Items`

Module import path: /Fortnite.com/Itemization/CH6MS2Items


### Module: `CreativeItems`

Module import path: /Fortnite.com/Itemization/CreativeItems


### Module: `CubedItems`

Module import path: /Fortnite.com/Itemization/CubedItems


### Module: `FlippedItems`

Module import path: /Fortnite.com/Itemization/FlippedItems


### Module: `FortniteItems`

Module import path: /Fortnite.com/Itemization/FortniteItems


### Module: `FortniteOGItems`

Module import path: /Fortnite.com/Itemization/FortniteOGItems


### Module: `HuntersItems`

Module import path: /Fortnite.com/Itemization/HuntersItems


### Module: `InvasionItems`

Module import path: /Fortnite.com/Itemization/InvasionItems


### Module: `LastResortItems`

Module import path: /Fortnite.com/Itemization/LastResortItems


### Module: `LawlessItems`

Module import path: /Fortnite.com/Itemization/LawlessItems


### Module: `MEGAItems`

Module import path: /Fortnite.com/Itemization/MEGAItems


### Module: `MythsAndMortalsItems`

Module import path: /Fortnite.com/Itemization/MythsAndMortalsItems


### Module: `ParadiseItems`

Module import path: /Fortnite.com/Itemization/ParadiseItems


### Module: `PrimalItems`

Module import path: /Fortnite.com/Itemization/PrimalItems


### Module: `RebellionItems`

Module import path: /Fortnite.com/Itemization/RebellionItems


### Module: `ShockNAwesomeItems`

Module import path: /Fortnite.com/Itemization/ShockNAwesomeItems


### Module: `SuperItems`

Module import path: /Fortnite.com/Itemization/SuperItems


### Module: `UndergroundItems`

Module import path: /Fortnite.com/Itemization/UndergroundItems


### Module: `VibinItems`

Module import path: /Fortnite.com/Itemization/VibinItems


### Module: `WildsItems`

Module import path: /Fortnite.com/Itemization/WildsItems


### Module: `WreckedItems`

Module import path: /Fortnite.com/Itemization/WreckedItems


## Module: `AI`

Module import path: /Fortnite.com/AI


### Class: `equipped_sidekick_component`
Inherits from: `sidekick_component, showable`

Component to manage functionality specifically for an agent's equipped Sidekick.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `MoodOverride` | `?sidekick_mood` | By default, Sidekicks will change their mood depending on actions in the game. This value will lock the Sidekick into the mood passed in, overriding the automatic mood system. |
| `Show` | `logic` | Is the Sidekick visible? |
| `AutomaticReactionsEnabled` | `logic` | The Sidekick will run animations to react to the state of the player. Is this system enabled? |
| `DefaultInteractionEnabled` | `logic` | Sidekicks have a built-in player interaction; this can be disabled by setting this to false. |

**Functions:**

- **`GetMood()`**: `sidekick_mood`
  > Get the Sidekick's current mood.

- **`PlayReaction(Reaction:sidekick_reaction)`**
  > Request to play a given reaction on the sidekick.
  > This reaction is not guaranteed to play immediately; instead, the StartPlayReactionEvent should be used to monitor this.
  > This will fail if the Sidekick cannot play the given reaction.

- **`GetOwningAgent()`**
  > Get the agent that owns this Sidekick.


### Class: `spark_mode_component`
Inherits from: `component`

component to manage an entity that supports a Spark mode.
Spark mode will transform the entity into a floating spark.
The entity will enter `spark mode` whenever it enters impassable terrain or to reduce visual clutter.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `SparkModeAlwaysActive` | `logic` | Automatic switching in and out of spark mode can be turned off, forcing spark mode always, by setting this value to true. |


### Class: `focus_interface`

**Functions:**

- **`MaintainFocus(Location:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Look At specified location. Will never complete unless interrupted.

- **`MaintainFocus(Agent:agent)`**: `void`
  > Look At specified Agent. Will never complete unless interrupted.


### Class: `fort_leashable`

**Functions:**

- **`SetLeashPosition(Location:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Set custom leash position.
  > 'InnerRadius' ranges from 0.0 to 20000.0 (in centimeters).
  > 'OuterRadius' ranges from 0.0 to 20000.0 (in centimeters) and no less than 'InnerRadius'.

- **`SetLeashAgent(Agent:agent, InnerRadius:float, OuterRadius:float)`**: `void`
  > Set the agent to be the new center of the leash.
  > 'InnerRadius' ranges from 0.0 to 20000.0 (in centimeters).
  > 'OuterRadius' ranges from 0.0 to 20000.0 (in centimeters) and no less than 'InnerRadius'.

- **`ClearLeash()`**: `void`
  > Removes the current leash.


### Class: `navigation_target`


### Enum: `navigation_result`

Result of a navigation request

- `Reached`: The destination has been reached
- `PartiallyReached`: The destination has been partially reached (AllowPartialPath was used)
- `Interrupted`: Navigation has been interrupted before completion
- `Blocked`: The navigating agent is blocked
- `Unreachable`: The destination cannot be reached


### Class: `movement_type`


### Module: `movement_types`

Module import path: /Fortnite.com/AI/movement_types


### Class: `navigatable`

**Functions:**

- **`GetCurrentDestination()`**
  > Return the current destination of the character

- **`NavigateTo(Target:navigation_target, ?MovementType:movement_type = external {}, ?ReachRadius:float = external {}, ?AllowPartialPath:logic = external {})`**: `navigation_result`
  > Navigate toward the specified target

- **`StopNavigation()`**: `void`
  > Stop navigation

- **`Wait(?Duration:float = external {})`**: `void`
  > Wait for a specific duration

- **`SetMovementSpeedMultiplier(Multiplier:float)`**: `void`
  > Apply a multiplier on the movement speed (Multiplier is clamped between 0.5 and 2)


### Class: `npc_behavior`

Inherit from this to create a custom NPC behavior.
The npc_behavior can be defined for a character in a CharacterDefinition asset, or in a npc_spawner_device.

**Functions:**

- **`OnBegin()`**: `void`
  > This function is called when the NPC is added to the simulation.

- **`OnEnd()`**: `void`
  > This function is called when the NPC is removed from the simulation.

- **`GetAgent()`**
  > Returns the agent associated with this behavior.


### Class: `sidekick_component`
Inherits from: `component`

Component to manage functionality shared by all Sidekick types.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `MoodOverride` | `?sidekick_mood` | By default, Sidekicks will change their mood depending on actions in the game. This value will lock the Sidekick into the mood passed in, overriding the automatic mood system. |

**Functions:**

- **`GetMood()`**: `sidekick_mood`
  > Get the Sidekick's current mood.

- **`PlayReaction(Reaction:sidekick_reaction)`**
  > Request to play a given reaction on the Sidekick.
  > This reaction is not guaranteed to play immediately; instead, the StartPlayReactionEvent should be used to monitor this.
  > This will fail if the Sidekick cannot play the given reaction.


### Class: `npc_sidekick_component`
Inherits from: `sidekick_component`

Component to manage functionality specifically for an NPC Sidekick.

**Properties:**

| Name | Type | Description |
| --- | --- | --- |
| `MoodOverride` | `?sidekick_mood` | By default, Sidekicks will change their mood depending on actions in the game. This value will lock the Sidekick into the mood passed in, overriding the automatic mood system. |

**Functions:**

- **`GetMood()`**: `sidekick_mood`
  > Get the Sidekick's current mood.

- **`PlayReaction(Reaction:sidekick_reaction)`**
  > Request to play a given reaction on the Sidekick.
  > This reaction is not guaranteed to play immediately; instead, the StartPlayReactionEvent should be used to monitor this.
  > This will fail if the Sidekick cannot play the given reaction.


## Class: `text_button_base`
Inherits from: `widget`

Button with text message common base class. Displays a button with a custom message string.

**Functions:**

- **`OnClick()`**: `listenable`
  > Subscribable event that fires when the button is clicked.

- **`SetText(InText:message)`**: `void`
  > Sets the text displayed in the widget.

- **`GetText()`**: `string`
  > Gets the text currently in the widget.


## Class: `button_loud`
Inherits from: `text_button_base`

Text button with big and loud styling applied.


## Class: `button_regular`
Inherits from: `text_button_base`

Text button with normal styling applied.


## Class: `button_quiet`
Inherits from: `text_button_base`

Text button with quiet styling applied.


## Class: `fort_hud_controller`

A HUD controller that allows for showing and hiding of HUD elements.

**Functions:**

- **`ShowElements(HUDElements:[]hud_element_identifier)`**: `void`
  > Shows a set of HUD elements for every player. Note: This can be overridden by rules set by 'ForPlayer' functions since player specific rules are prioritized over general rules.

- **`HideElements(HUDElements:[]hud_element_identifier)`**: `void`
  > Hides a set of HUD elements for every player. Note: This can be overridden by rules set by 'ForPlayer' functions since player specific rules are prioritized over general rules.

- **`ResetElementVisibility(HUDElements:[]hud_element_identifier)`**: `void`
  > Resets the visibility for a set of HUD elements for every player. Note: This will not clear player specific rules set by the 'ForPlayer' functions which can only be reset by calling 'ResetElementsForPlayer'.

- **`ShowElementsForPlayer(Player:player, HUDElements:[]hud_element_identifier)`**: `void`
  > Shows a set of HUD elements for a single player. Note: This overrides general rules set by non-player functions for the given elements. Call 'ResetElementsForPlayer' in order to return the player to general behavior

- **`HideElementsForPlayer(Player:player, HUDElements:[]hud_element_identifier)`**: `void`
  > Hides a set of HUD elements for a single player. Note: This overrides general rules set by non-player functions for the given elements. Call 'ResetElementsForPlayer' in order to return the player to general behavior

- **`ResetElementsForPlayer(Player:player, HUDElements:[]hud_element_identifier)`**: `void`
  > Resets the player-specific visibility rules of a set of HUD elements for a single player. Note: This will not reset rules that have been set by means other than the 'PerPlayer' functions.


## Class: `creative_hud_identifier_all`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_build_menu`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_crafting_resources`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_elimination_counter`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_equipped_item`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_experience_level`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_experience_supercharged`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_experience_ui`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_health`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_health_numbers`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_hud_info`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_interaction_prompts`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_map_prompts`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_mimimap`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_minimap`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_pickup_stream`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_player_count`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_player_inventory`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_round_info`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_round_timer`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_shield_numbers`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_shileds`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_shields`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_storm_notifications`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_storm_timer`
Inherits from: `hud_element_identifier`


## Class: `creative_hud_identifier_team_info`
Inherits from: `hud_element_identifier`


## Class: `player_hud_identifier_all`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_world_resource_wood`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_world_resource_stone`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_world_resource_metal`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_world_resource_permanite`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_world_resource_gold_currency`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_world_resource_ingredient`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_visual_sound_effect_weapons`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_visual_sound_effect_loot`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_visual_sound_effect_movement`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_visual_sound_effect_vehicle`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_visual_sound_effect_healing`
Inherits from: `hud_element_identifier`


## Class: `hud_identifier_visual_sound_effect_all`
Inherits from: `hud_element_identifier`


## Class: `hud_element_identifier`

Used to identify a HUD element.


## Class: `slider_regular`
Inherits from: `widget`

Slider with a text value. Displays a slider, its progress bar and value.

**Functions:**

- **`SetValue(InValue:float)`**: `void`
  > Sets the value of the slider, will clamp the value to be within the sliders minimum and maximum value.

- **`GetValue()`**: `float`
  > Gets the value of the slider.

- **`SetMinValue(InMinValue:float)`**: `void`
  > Sets the minimum value of the slider, will enforce that the sliders maximum value is always larger than or equal to the minimum value.

- **`GetMinValue()`**: `float`
  > Gets the minimum value of the slider.

- **`SetMaxValue(InMaxValue:float)`**: `void`
  > Sets the maximum value of the slider, will enforce that the sliders maximum value is always larger than or equal to the minimum value.

- **`GetMaxValue()`**: `float`
  > Gets the maximum value of the slider.

- **`SetStepSize(InValue:float)`**: `void`
  > Sets the amount to adjust the value by, when using a controller or keyboard.

- **`GetStepSize()`**: `float`
  > Gets the amount to adjust the value by.

- **`OnValueChanged()`**: `listenable`
  > Subscribable event that fires when the value of the slider has changed.


## Class: `text_block`
Inherits from: `text_base`

Text block widget. Displays text to the user.

**Functions:**

- **`SetShadowOffset(InShadowOffset:?vector2)`**: `void`
  > Sets the direction the shadow is cast.

- **`GetShadowOffset()`**: `?vector2`
  > Gets the direction the shadow is cast.

- **`SetShadowColor(InColor:color)`**: `void`
  > Sets the color of the shadow.

- **`GetShadowColor()`**: `color`
  > Gets the color of the shadow.

- **`SetShadowOpacity(InOpacity:type {_X:float where 0.000000 <= _X, _X <= 1.000000})`**: `void`
  > Sets the opacity of the shadow.

- **`GetShadowOpacity()`**: `type`
  > Gets the opacity of the shadow.


## Module: `Marketplace`


## Module: `Animation`

Module import path: /Fortnite.com/Animation


### Module: `PlayAnimation`

Module import path: /Fortnite.com/Animation/PlayAnimation


#### Enum: `play_animation_result`

Result of a PlayAndAwait request.

- `Completed`: The animation completed successfully.
- `Interrupted`: The animation was interrupted whilst playing.
- `Error`: The animation encountered an error during initialization or whilst playing.


#### Class: `play_animation_controller`

An interface for playing an animation on an object.

**Functions:**

- **`PlayAndAwait(AnimationSequence:animation_sequence, ?PlayRate:float = external {}, ?PlayCount:float = external {}, ?StartPositionSeconds:float = external {}, ?BlendInTime:float = external {}, ?BlendOutTime:float = external {})`**: `play_animation_result`
  > Play an animation sequence.

- **`Play(AnimationSequence:animation_sequence, ?PlayRate:float = external {}, ?PlayCount:float = external {}, ?StartPositionSeconds:float = external {}, ?BlendInTime:float = external {}, ?BlendOutTime:float = external {})`**: `play_animation_instance`
  > Start an animation sequence and obtain an instance to query and manipulate.


#### Class: `play_animation_instance`

An animation instance created from play_animation_controller.Play that can be queried and manipulated.

**Functions:**

- **`GetState()`**: `play_animation_state`
  > Returns the state of the animation playback.

- **`Stop()`**: `void`
  > Stops the animation.

- **`Await()`**: `play_animation_result`
  > Helper function that waits for the animation to complete or be interrupted.

- **`IsPlaying()`**
  > Helper function that succeeds if the state is Playing, BlendingIn, or BlendingOut.


#### Enum: `play_animation_state`

The potential states of a play animation instance.

- `BlendingIn`: The animation is blending in.
- `Playing`: The animation has blended in, is playing, and has not begun blending out.
- `BlendingOut`: The animation is playing and is blending out.
- `Completed`: The animation completed successfully.
- `Stopped`: The animation was stopped internally.
- `Interrupted`: The animation was interrupted externally.
- `Error`: An error occurred at creation or during playback.


## Module: `Characters`

Module import path: /Fortnite.com/Characters


### Class: `fort_character`
Inherits from: `positional, healable, healthful, damageable, shieldable, game_action_instigator, game_action_causer`

Main API implemented by Fortnite characters.

**Functions:**

- **`GetAgent()`**
  > Returns the agent associated with this `fort_character`. Use this when interacting with APIs that require an `agent` reference.

- **`EliminatedEvent()`**: `listenable`
  > Signaled when this `fort_character` is eliminated from the match.

- **`GetViewRotation()`**
  > Returns the rotation where this `fort_character` is looking or aiming at.

- **`GetViewLocation()`**
  > Returns the location where this `fort_character` is looking or aiming from.

- **`JumpedEvent()`**: `listenable`
  > Signaled when this `fort_character` jumps. Returns a listenable with a payload of this `fort_character`.

- **`CrouchedEvent()`**: `listenable`
  > Signaled when this `fort_character` changes crouch state.
  > Sends `tuple` payload:
  > - 0: the `fort_character` that changed crouch states.
  > - 1: `true` if the character is crouching. `false` if the character is not crouching.

- **`SprintedEvent()`**: `listenable`
  > Signaled when this `fort_character` changes sprint state.
  > Sends `tuple` payload:
  > - 0: the `fort_character` that changed sprint state.
  > - 1: `true` if the character is sprinting. `false` if the character stopped sprinting.

- **`IsActive()`**
  > Succeeds if this `fort_character` is in the world and has not been eliminated. Most fort_character actions will silently fail if this fails. Please test IsActive if you want to handle these failure cases rather than allow them to silently fail.

- **`IsDownButNotOut()`**
  > Succeeds if this `fort_character` is in the 'Down But Not Out' state. In this state the character is down but can still be revived by teammates for a period of time.

- **`IsCrouching()`**
  > Succeeds if this `fort_character` is crouching.

- **`IsOnGround()`**
  > Succeeds if this `fort_character` is standing on the ground.

- **`IsInAir()`**
  > Succeeds if this `fort_character` is standing in the air.

- **`IsInWater()`**
  > Succeeds if this `fort_character` is inside water volume.

- **`IsFalling()`**
  > Succeeds if this `fort_character` is in falling locomotion state.

- **`IsGliding()`**
  > Succeeds if this `fort_character` is in gliding locomotion state.

- **`IsFlying()`**
  > Succeeds if this `fort_character` is in flying locomotion state.

- **`PutInStasis(Args:stasis_args)`**: `void`
  > Puts this `fort_character` into stasis, preventing certain types of movement specified by `Args`.

- **`ReleaseFromStasis()`**: `void`
  > Release this `fort_character` from stasis.

- **`Show()`**: `void`
  > Sets this `fort_character` visibility to visible.

- **`Hide()`**: `void`
  > Sets this `fort_character` visibility to invisible.

- **`SetVulnerability(Vulnerable:logic)`**: `void`
  > Control if this `fort_character` can be damaged.

- **`IsVulnerable()`**
  > Succeeds if this `fort_character` can be damaged. Fails if this `fort_character` cannot be damaged.

- **`TeleportTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports this `fort_character` to the provided `Position` and applies the yaw and pitch of `Rotation`. Will fail if the `Position` specified is e.g. outside of the playspace or specifies a place where the character cannot fit.

- **`GetEntity()`**
  > Returns the entity associated with this `fort_character`. Use this when interacting with APIs that require an `entity` reference.


### Class: `stasis_args`

Parameters for `fort_character.PutInStasis` function.


## Module: `FortPlayerUtilities`

Module import path: /Fortnite.com/FortPlayerUtilities


## Module: `Game`

Module import path: /Fortnite.com/Game


### Class: `elimination_result`

Result data for `fort_character` elimination events.


### Class: `fort_round_manager`

This interface is implemented by the round manager living on the simulation entity.

**Functions:**

- **`SubscribeRoundStarted(Callback:type {_()`**: `void`
  > Subscribed callbacks will be invoked in two scenarios:
  > - When a new Fortnite round starts
  > - If a round is ongoing, your callback will be invoked immediately
  > Upon the round ending, all callbacks will be canceled

- **`SubscribeRoundEnded(Callback:type {_()`**: `void`
  > Subscribed callbacks will be invoked when a Fortnite round ends


### Class: `positional`

Implemented by objects to allow reading position information.

**Functions:**

- **`GetTransform()`**
  > Returns the transform of the object.


### Class: `healthful`

Implemented by Fortnite objects that have health state and can be eliminated.

**Functions:**

- **`GetHealth()`**: `float`
  > Returns the health state of the object. This value will be between 0.0 and `GetMaxHealth`

- **`SetHealth(Health:float)`**: `void`
  > Sets the health state of the object to `Health`.
  > * Health state will be clamped between 1.0 and `GetMaxHealth`.
  > * Health state cannot be directly set to 0.0. To eliminate `healthful` objects use the `damageable.Damage` functions instead.

- **`GetMaxHealth()`**: `float`
  > Returns the maximum health of the object. This value will be between 1.0 and Inf.

- **`SetMaxHealth(MaxHealth:float)`**: `void`
  > Sets the maximum health state of the object.
  > * MaxHealth will be clamped between 1.0 and Inf.
  > * Current health state will be scaled up or down based on the scale difference between the old and new MaxHealth state.


### Class: `shieldable`

Implemented by Fortnite objects that have shields. A shield is a method of protection that can take incoming damage while leaving the health state unchanged.

**Functions:**

- **`GetShield()`**: `float`
  > Returns the shield state of the object. This value will be between 0.0 and `MaxShield`

- **`SetShield(Shield:float)`**: `void`
  > Sets the shield state of the object.
  > * Shield state will be clamped between 0.0 and `MaxShield`.

- **`GetMaxShield()`**: `float`
  > Returns the maximum shield state of the object. This value will be between 0.0 and Inf.

- **`SetMaxShield(MaxShield:float)`**: `void`
  > Sets the maximum shield state of the object.
  > * MaxShield will be clamped between 0.0 and Inf.
  > * Current shield state will be scaled up or down based on the scale difference between the old and new MaxShield state.

- **`DamagedShieldEvent()`**: `listenable`
  > Signaled when the shield is damaged.

- **`HealedShieldEvent()`**: `listenable`
  > Signaled when the shield is healed.


### Class: `damageable`

Implemented by Fortnite objects that can be damaged.

**Functions:**

- **`Damage(Amount:float)`**: `void`
  > Damage the `damageable` object anonymously by `Amount`. Setting `Amount` to less than 0 will cause no damage.
  > Use `Damage(:damage_args):void` when damage is being applied from a known instigator and source.

- **`Damage(Args:damage_args)`**: `void`
  > Damage the `damageable` object by `Args.Amount`. Setting `Amount` to less than 0 will cause no damage.

- **`DamagedEvent()`**: `listenable`
  > Signaled when damage is applied to the `damageable` object.


### Class: `healable`

Implemented by Fortnite objects that can be healed.

**Functions:**

- **`Heal(Amount:float)`**: `void`
  > Heal the `healable` object anonymously by `Amount`. Setting `Amount` to less than 0 will cause no healing.
  > Use `Heal(:healing_args):void` when healing is being applied from a known instigator and source.

- **`Heal(Args:healing_args)`**: `void`
  > Cause `Args.Amount` damage to the `damageable` object. Setting `Amount` to less than 0 will cause no damage.

- **`HealedEvent()`**: `listenable`
  > Signaled when healing is applied to the `healable` object.


### Class: `damage_args`

Parameters for common damage functions on Fortnite objects.


### Class: `damage_result`

Results for damage events on Fortnite objects.


### Class: `healing_args`

Parameters for common healing functions on Fortnite objects.


### Class: `healing_result`

Results for healing events on Fortnite objects.


### Class: `game_action_instigator`

Implemented by Fortnite objects that initiate game actions, such as damage and heal. For example, player or agents.
Event listeners often use `game_action_instigators` to calculate player damage scores.


### Class: `game_action_causer`

Implemented by Fortnite objects that can be passed through game action events, such as damage and heal.
For example: player, vehicle, or weapon.

Event Listeners often use `game_action_causer` to pass along additional information about what weapon caused the damage.
Systems will then use that information for completing quests or processing game specific event logic.


## Module: `Playspaces`

Module import path: /Fortnite.com/Playspaces


### Class: `fort_playspace`

A nested container that scopes objects, style, gameplay rules, visuals, etc. All objects and players in an experience will belong to a fort_playspace. There is typically one `fort_playspace` for an entire experience, though this may change in the future as the platform evolves.

To access the `fort_playspace` for a `creative_device` use `creative_device.GetPlayspace`.

**Functions:**

- **`GetPlayers()`**: `[]player`
  > Get all human `player`s that are in the current `fort_playspace`.

- **`GetTeamCollection()`**: `fort_team_collection`
  > Get the `fort_team_collection` for the current `fort_playspace`.

- **`PlayerAddedEvent()`**: `listenable`
  > Signaled when a human `player` joins the `fort_playspace`. Returns a subscribable with a payload of the`player` that entered the `fort_playspace`.

- **`PlayerRemovedEvent()`**: `listenable`
  > Signaled when a human `player` leaves the `fort_playspace`. Returns a subscribable with a payload of the`player` that left the `fort_playspace`.

- **`GetParticipants()`**: `[]agent`
  > Get all `agent`s that are participating in the current `fort_playspace` experience. Participants might be human players (of `player` type) or AI-controlled characters (of `agent` type) that are registered and affecting the participant's count.

- **`ParticipantAddedEvent()`**: `listenable`
  > Signaled when a participant `agent` joins the `fort_playspace`. Returns a subscribable with a payload of the`agent` that entered the `fort_playspace`.

- **`ParticipantRemovedEvent()`**: `listenable`
  > Signaled when a participant `agent` leaves the `fort_playspace`. Returns a subscribable with a payload of the`agent` that left the `fort_playspace`.


## Module: `Teams`

Module import path: /Fortnite.com/Teams


### Enum: `team_attitude`

A generic set of team attitudes. Use this enum to model relationship behavior between your experience's agents/teams.

- `Friendly`: Agents/teams are friends. In Fortnite games two `agent`s on the same `team` are `friendly`.
- `Neutral`: Agents/teams are neutral. In Fortnite games items and AI not belonging to a `friendly` or `hostile` team are `neutral`.
- `Hostile`: Agents/teams are hostile. In fortnite games two `agent`s on opposing `team`s are `hostile`.


### Class: `fort_team_collection`

Collection used to manage `team`s and `agent`s on those teams.
Use `fort_playspace.GetTeamCollection()` to get the `team_collection` for the active experience.

**Functions:**

- **`GetTeams()`**: `[]team`
  > Returns an array of all the `team`s known to this `fort_team_collection`

- **`AddToTeam(InAgent:agent, InTeam:team)`**
  > Adds `InAgent` to `InTeam`.
  > Fails if `InTeam` is not part of the `fort_team_collection`.

- **`IsOnTeam(InAgent:agent, InTeam:team)`**
  > Succeeds if `InAgent` is on `InTeam`.
  > Fails if:
  > * `InAgent` is not on `InTeam`.
  > * `InTeam` is not part of the `fort_team_collection`.

- **`GetAgents(InTeam:team)`**
  > Returns an array of all `agent`s on `InTeam`.
  > Fails if `InTeam` is not part of the `fort_team_collection`.

- **`GetTeam(InAgent:agent)`**
  > Get the `team` that `InAgent` is on.
  > Fails if `InAgent` is not on a team in this `fort_team_collection`.

- **`GetTeamAttitude(Team1:team, Team2:team)`**
  > Returns the `team_attitude` between `Team1` and `Team2`.
  > Fails if:
  > * `Team1` is not in this `fort_team_collection`.
  > * `Team2` is not in this `fort_team_collection`.

- **`GetTeamAttitude(Agent1:agent, Agent2:agent)`**
  > Returns the `team_attitude` between `Agent1` and `Agent2`.
  > Fails if:
  > * `Agent1` is not on a team in this `fort_team_collection`.
  > * `Agent2` is not on a team in this `fort_team_collection`.


## Module: `Vehicles`

Module import path: /Fortnite.com/Vehicles


### Class: `fort_vehicle`
Inherits from: `positional, healthful, damageable, game_action_causer`

Main API implemented by Fortnite vehicles.

**Functions:**

- **`IsOnGround()`**
  > Succeeds if this `fort_vehicle` is standing on ground.

- **`IsInAir()`**
  > Succeeds if this `fort_vehicle` is standing in air.

- **`IsInWater()`**
  > Succeeds if this `fort_vehicle` is standing in water.

- **`GetPassengers()`**: `[]fort_character`
  > Returns an array with all the passengers of the vehicle.

- **`GetFuelRemaining()`**: `float`
  > Returns the fuel state of the vehicle. If the vehicle uses fuel, this value will be between 0.0 and `GetFuelCapacity`. Otherwise, this value will be -1.0.

- **`GetFuelCapacity()`**: `float`
  > Returns the maximum fuel capacity of the vehicle. If the vehicle uses fuel, this value will be between 1.0 and Inf. Otherwise, this value will be -1.0.

- **`TeleportTo(Position:(/UnrealEngine.com/Temporary/SpatialMath:)`**
  > Teleports the `fort_vehicle` to the specified `Position` and `Rotation`.


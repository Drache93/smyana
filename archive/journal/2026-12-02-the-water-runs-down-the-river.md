# The water runs down the river (2026-12-02)

Dominic, watching the first Shorts: the river's ripples moved sideways. Claude gave each stream a flow in Creel (per
tile, from a walk out along the water from the end where it meets the map's edge) and carried the ripples along it.

His next look: "the water is now always running up". The flow was right in Creel, but Smyana builds its own copy of the
ground-under-props texture for the autumn leaves and the scree, and that copy wrote zeros where the flow lives. Zero
flow decoded as a vector pointing straight up the screen, so every stream ran uphill. Creel now keeps the flow it
built (`water_flow_texels`) and Smyana writes it into its copy. Claude checked it by painting the flow's direction as
colour on the water and by tracking the ripples between frames: the top reach runs left and a little down, the lower
reach straight down the screen.

The river after the fix:

![](../images/2026-12-02/01-river-ripples-follow-the-stream.png)

This is on the `next` branches of Smyana and Creel, with the filming mode. The build people play during voting is
unchanged.

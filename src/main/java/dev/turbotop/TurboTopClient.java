package dev.turbotop;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.minecraft.world.entity.vehicle.boat.AbstractBoat;
import net.minecraft.world.phys.Vec3;

/** Teknedeyken: Koşma tuşu = boost, Zıplama tuşu = zıpla. */
public class TurboTopClient implements ClientModInitializer {
	private int cooldown;

	@Override
	public void onInitializeClient() {
		ClientTickEvents.END_CLIENT_TICK.register(client -> {
			if (cooldown > 0) cooldown--;
			if (client.player == null || !(client.player.getVehicle() instanceof AbstractBoat boat)) return;

			Vec3 v = boat.getDeltaMovement();
			if (client.options.keySprint.isDown() && v.horizontalDistance() < 1.6) {
				double yaw = Math.toRadians(boat.getYRot());
				v = v.add(-Math.sin(yaw) * 0.06, 0, Math.cos(yaw) * 0.06);
			}
			if (client.options.keyJump.isDown() && cooldown == 0 && Math.abs(v.y) < 0.05) {
				v = new Vec3(v.x, 0.6, v.z);
				cooldown = 20;
			}
			boat.setDeltaMovement(v);
		});
	}
}

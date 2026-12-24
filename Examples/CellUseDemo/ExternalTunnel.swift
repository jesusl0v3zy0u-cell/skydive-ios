import CellUseTunnel
import PhoneProbeCore

/// Free Apple accounts can't sign a packet tunnel, so LocalDevVPN supplies the route.
@MainActor final class ExternalTunnel {
    enum Status { case connected, disconnected }

    var status: Status {
        guard let route = try? ConnectionRoute(mode: .localVPN, peer: TunnelConfiguration.standard.deviceAddress),
              VPNRouteCheck.status(for: route) == .tunnel else { return .disconnected }
        return .connected
    }

    func connect(displayName: String) async throws {
        guard status == .connected else { throw TunnelError.connectionStopped }
    }

    /// The user turns LocalDevVPN off in its own app.
    func disconnect() {}
}

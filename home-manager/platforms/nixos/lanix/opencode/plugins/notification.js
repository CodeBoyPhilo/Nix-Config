export const NotificationPlugin = async ({ project, client, $, directory, worktree }) => {
  return {
    event: async ({ event }) => {
      if (event.type === "session.idle") {
        const hasDesktopNotifications = Boolean(process.env.DISPLAY || process.env.WAYLAND_DISPLAY)

        if (hasDesktopNotifications) {
          try {
            await $`sh -c 'notify-send "opencode" "Session completed!" >/dev/null 2>&1'`
            return
          } catch {
            // Fall back to terminal bell below.
          }
        }

        await $`printf '\a'`
      }
    },
  }
}

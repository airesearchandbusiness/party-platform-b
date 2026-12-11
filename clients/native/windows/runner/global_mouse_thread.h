#ifndef RUNNER_GLOBAL_MOUSE_THREAD_H_
#define RUNNER_GLOBAL_MOUSE_THREAD_H_

#include <windows.h>

#include <atomic>
#include <future>
#include <thread>

#include "global_input.h"

// Party: reads mouse buttons system-wide for GlobalInput (opt-in, Windows).
//
// A dedicated thread owns a message-only window registered for mouse Raw
// Input (usage page 0x01, usage 0x02) with RIDEV_INPUTSINK and
// RIDEV_DEVNOTIFY. Never RIDEV_NOLEGACY, RIDEV_CAPTUREMOUSE or
// RIDEV_EXINPUTSINK, and no hook: every click still reaches the focused
// app, and nothing is delayed or consumed. Motion and every button outside
// the mask are dropped on this thread; only masked button flags are posted
// to the notify window (kPartyMouseButtonsMessage), plus a device removal
// (kPartyMouseDeviceRemovedMessage). All held-button state stays with
// GlobalInput on the platform thread.
class GlobalMouseThread : public MouseButtonListener {
 public:
  GlobalMouseThread() = default;
  ~GlobalMouseThread() override;

  GlobalMouseThread(const GlobalMouseThread&) = delete;
  GlobalMouseThread& operator=(const GlobalMouseThread&) = delete;

  // Spawns the thread and waits up to 1 s for the registration to be
  // confirmed. On failure or timeout the thread is stopped and joined (never
  // left detached) and this returns false. Called on the platform thread.
  bool Start(HWND notify, unsigned mask) override;
  void SetMask(unsigned mask) override;
  // Asks the thread to remove its registration, destroy its window and
  // exit, then joins it. Idempotent.
  void Stop() override;

 private:
  void Run(std::promise<bool> ready);
  void HandleRawInput(HRAWINPUT handle);
  static LRESULT CALLBACK WindowProc(HWND window, UINT message, WPARAM wparam,
                                     LPARAM lparam);

  std::thread thread_;
  std::atomic<unsigned> mask_{0};
  std::atomic<bool> stop_requested_{false};
  // The worker's window once its registration is confirmed; null otherwise.
  std::atomic<HWND> window_{nullptr};
  // Written before the thread starts, then only read by it.
  HWND notify_ = nullptr;
};

#endif

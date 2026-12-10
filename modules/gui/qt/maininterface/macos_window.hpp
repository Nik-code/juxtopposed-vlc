// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef VLC_QT_MACOS_WINDOW_HPP_
#define VLC_QT_MACOS_WINDOW_HPP_

class QWindow;

/* Keeps the native window frame (rounded corners, shadow, edge resizing and
 * traffic lights) while the interface draws across the whole window. */
void macosSetupWindowChrome(QWindow *window);

/* Sends the key presses of the main window to the interface, whichever native
 * view holds the keyboard focus. The video view and the window itself can
 * take it, and neither has hotkeys. */
void macosKeepKeyboardFocus(QWindow *interfaceWindow);

#endif

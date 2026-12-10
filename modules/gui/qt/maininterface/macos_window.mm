// SPDX-License-Identifier: GPL-2.0-or-later
#import <Cocoa/Cocoa.h>

#include <QWindow>

#include "macos_window.hpp"

void macosSetupWindowChrome(QWindow *window)
{
    NSWindow *nsWindow = reinterpret_cast<NSView *>(window->winId()).window;
    if (!nsWindow)
        return;

    nsWindow.styleMask |= NSWindowStyleMaskFullSizeContentView;
    nsWindow.titleVisibility = NSWindowTitleHidden;
    nsWindow.titlebarAppearsTransparent = YES;
    nsWindow.titlebarSeparatorStyle = NSTitlebarSeparatorStyleNone;
    nsWindow.backgroundColor = NSColor.blackColor;
    nsWindow.tabbingMode = NSWindowTabbingModeDisallowed;
    nsWindow.collectionBehavior |= NSWindowCollectionBehaviorFullScreenPrimary;
}

void macosKeepKeyboardFocus(QWindow *interfaceWindow)
{
    NSView *view = reinterpret_cast<NSView *>(interfaceWindow->winId());
    if (!view)
        return;

    // The monitor lives as long as the application, like the main window.
    // Once the view leaves its window, the monitor does nothing.
    [NSEvent addLocalMonitorForEventsMatchingMask:NSEventMaskKeyDown
                                          handler:^NSEvent *(NSEvent *event) {
        NSWindow *window = view.window;
        if (window && event.window == window && window.attachedSheet == nil
            && window.firstResponder != view)
            [window makeFirstResponder:view];
        return event;
    }];
}

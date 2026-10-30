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

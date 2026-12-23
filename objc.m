// Empty on purpose: an Objective-C object file makes the linker mark the binary so that
// macOS registers its selectors. Without it the first message sent to AppKit aborts.
// https://github.com/anomalyco/blood/issues/2919

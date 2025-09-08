#import <Foundation/Foundation.h>

#if __has_attribute(swift_private)
#define AC_SWIFT_PRIVATE __attribute__((swift_private))
#else
#define AC_SWIFT_PRIVATE
#endif

/// The "cat" asset catalog image resource.
static NSString * const ACImageNameCat AC_SWIFT_PRIVATE = @"cat";

/// The "dog" asset catalog image resource.
static NSString * const ACImageNameDog AC_SWIFT_PRIVATE = @"dog";

/// The "hungry" asset catalog image resource.
static NSString * const ACImageNameHungry AC_SWIFT_PRIVATE = @"hungry";

/// The "sleeping" asset catalog image resource.
static NSString * const ACImageNameSleeping AC_SWIFT_PRIVATE = @"sleeping";

#undef AC_SWIFT_PRIVATE

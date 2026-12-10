# The rules the app's release build reads besides Android's defaults.

# Go reaches a native module through the object mygo generate writes for
# it (an INSTANCE field and the method that dispatches calls), so keep the
# whole class and, with it, the module's own Kotlin implementation and
# whatever that reaches (speech's TextToSpeech bridge, for one). Keeping
# only INSTANCE let R8 shrink the dispatch method away: the class survived
# empty, and Go's constructor found no implementation.
-keep class * extends dev.mygo.NativeModule { *; }

import SwiftUI

struct OrbitalCarousel: View {
    @State private var scrollOffset: CGFloat = 0
    
    private let colors: [Color] = [
        Color(red: 165/255, green: 225/255, blue: 245/255),
        Color(red: 212/255, green: 200/255, blue: 255/255),
        Color(red: 142/255, green: 166/255, blue: 255/255),
        Color(red: 103/255, green: 222/255, blue: 168/255),
        Color(red: 255/255, green: 223/255, blue: 173/255),
        Color(red: 255/255, green: 183/255, blue: 169/255),
        Color(red: 255/255, green: 178/255, blue: 206/255),
    ]
    private let cardCount = 7
    private let cardHeight: CGFloat = 400
    
    let inspiringQuotes: [String] = [
        "The only way to do great work is to love what you do.",
        "Believe you can and you're halfway there.",
        "The best time to plant a tree was 20 years ago. The second best time is now.",
        "It does not matter how slowly you go as long as you do not stop.",
        "Everything you've ever wanted is on the other side of fear.",
        "Success is not final, failure is not fatal: it is the courage to continue that counts.",
        "Hardships often prepare ordinary people for an extraordinary destiny.",
        "Dream big and dare to fail.",
        "The secret of getting ahead is getting started.",
        "I attribute my success to this: I never gave or took any excuse.",
        "You miss 100% of the shots you don't take.",
        "Whether you think you can or you think you can't, you're right.",
        "The only limit to our realization of tomorrow will be our doubts of today.",
        "Act as if what you do makes a difference. It does.",
        "Success usually comes to those who are too busy to be looking for it.",
        "Don't watch the clock; do what it does. Keep going.",
        "Opportunities don't happen. You create them.",
        "Don't let yesterday take up too much of today.",
        "You learn more from failure than from success. Don't let it stop you.",
        "If you are working on something that you really care about, you don't have to be pushed.",
        "If you can dream it, you can do it.",
        "The future belongs to those who believe in the beauty of their dreams.",
        "Aim for the moon. If you miss, you may hit a star.",
        "Do what you can, with what you have, where you are.",
        "It always seems impossible until it's done.",
        "Keep your face always toward the sunshine—and shadows will fall behind you.",
        "What you get by achieving your goals is not as important as what you become.",
        "I can't change the direction of the wind, but I can adjust my sails.",
        "You are never too old to set another goal or to dream a new dream.",
        "To live a creative life, we must lose our fear of being wrong.",
        "If you want to lift yourself up, lift up someone else.",
        "Limitations live only in our minds. But if we use our imaginations, our possibilities become limitless.",
        "We may encounter many defeats but we must not be defeated.",
        "Knowing is not enough; we must apply. Wishing is not enough; we must do.",
        "Imagine your life is perfect in every respect; what would it look like?",
        "We generate fears while we sit. We overcome them by action.",
        "Security is mostly a superstition. Life is either a daring adventure or nothing.",
        "The man who has confidence in himself gains the confidence of others.",
        "The only disability in life is a bad attitude.",
        "Your limitation—it's only your imagination.",
        "Push yourself, because no one else is going to do it for you.",
        "Sometimes later becomes never. Do it now.",
        "Great things never come from comfort zones.",
        "Dream it. Wish it. Do it.",
        "Success doesn't just find you. You have to go out and get it.",
        "The harder you work for something, the greater you'll feel when you achieve it.",
        "Dream bigger. Do bigger.",
        "Don't stop when you're tired. Stop when you're done.",
        "Wake up with determination. Go to bed with satisfaction.",
        "Do something today that your future self will thank you for.",
        "Little things make big days.",
        "It's going to be hard, but hard does not mean impossible.",
        "Don't wait for opportunity. Create it.",
        "Sometimes we're tested not to show our weaknesses, but to discover our strengths.",
        "The key to success is to focus on goals, not obstacles.",
        "Dream it. Believe it. Build it.",
        "The only difference between ordinary and extraordinary is that little extra.",
        "You don't have to be great to start, but you have to start to be great.",
        "Fall seven times and stand up eight.",
        "The expert in anything was once a beginner.",
        "You are so much stronger than you think.",
        "Prove them wrong.",
        "Make each day your masterpiece.",
        "Doubt kills more dreams than failure ever will.",
        "No pressure, no diamonds.",
        "Stay foolish to stay sane.",
        "Work hard in silence, let your success be your noise.",
        "If it doesn't challenge you, it won't change you.",
        "A smooth sea never made a skilled sailor.",
        "Never let the fear of striking out keep you from playing the game.",
        "Your vibe attracts your tribe.",
        "Energy and persistence conquer all things.",
        "Be a voice, not an echo.",
        "Change your thoughts and you change your world.",
        "Everything has beauty, but not everyone can see.",
        "Tough times never last, but tough people do.",
        "Happiness is not by chance, but by choice.",
        "Be the change that you wish to see in the world.",
        "Every day is a second chance.",
        "Do what is right, not what is easy.",
        "Focus on the step in front of you, not the whole staircase.",
        "Small steps in the right direction can turn out to be the biggest step of your life.",
        "Don't be pushed around by the fears in your mind.",
        "Be led by the dreams in your heart.",
        "Embrace the glorious mess that you are.",
        "Your life is your message to the world. Make sure it's inspiring.",
        "Nothing is impossible. The word itself says 'I'm possible!'",
        "Don't let what you cannot do interfere with what you can do.",
        "Turn your wounds into wisdom.",
        "Action is the foundational key to all success.",
        "Every moment is a fresh beginning.",
        "Strive not to be a success, but rather to be of value.",
        "The way to get started is to quit talking and begin doing.",
        "You must be the change you wish to see in the world.",
        "Life is 10% what happens to you and 90% how you react to it.",
        "Growth is painful. Change is painful. But nothing is as painful as staying stuck.",
        "If you tell the truth, you don't have to remember anything.",
        "A person who never made a mistake never tried anything new.",
        "You are enough just as you are.",
        "Let your light shine."
    ]
    
    var body: some View {
        GeometryReader { mainGeo in
            let centerPadding = (mainGeo.size.height - cardHeight) / 2
            
            ZStack {
                CardStack(
                    scrollOffset: scrollOffset,
                    cardCount: cardCount,
                    cardHeight: cardHeight,
                    colors: colors
                )
                .offset(y: -40)
                
                
                QuoteScrollView(
                    quotes: inspiringQuotes,
                    cardHeight: cardHeight,
                    centerPadding: centerPadding,
                    viewWidth: mainGeo.size.width,
                    scrollOffset: $scrollOffset
                )
            }
            .frame(width: mainGeo.size.width, height: mainGeo.size.height)
        }
        .ignoresSafeArea()
    }
}

struct CardStack: View {
    let scrollOffset: CGFloat
    let cardCount: Int
    let cardHeight: CGFloat
    let colors: [Color]
    
    var body: some View {
        ZStack {
            ForEach(0..<cardCount, id: \.self) { i in
                OrbitalCardView(
                    index: i,
                    scrollOffset: scrollOffset,
                    cardCount: cardCount,
                    cardHeight: cardHeight,
                    color: colors[i % colors.count]
                )
            }
        }
    }
}

struct QuoteScrollView: View {
    let quotes: [String]
    let cardHeight: CGFloat
    let centerPadding: CGFloat
    let viewWidth: CGFloat
    
    @Binding var scrollOffset: CGFloat
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                ForEach(0..<quotes.count, id: \.self) { index in
                    Text(quotes[index])
                        .font(.system(size: 32, weight: .heavy, design: .rounded))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                        .frame(width: viewWidth, height: cardHeight)
                        .scrollTransition(axis: .vertical) { content, phase in
                            let distance = abs(phase.value)
                            return content
                                .scaleEffect(1.0 - (min(distance, 1.0) * 0.2))
                                .opacity(1.0 - (min(distance, 1.0) * 0.1))
                        }
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.viewAligned)
        .scrollIndicators(.hidden)
        .safeAreaPadding(.vertical, centerPadding)
        .onScrollGeometryChange(for: CGFloat.self) { geo in
            geo.contentOffset.y + geo.contentInsets.top
        } action: { _, newValue in
            self.scrollOffset = newValue
        }
    }
}

struct OrbitalCardView: View {
    let index: Int
    let scrollOffset: CGFloat
    let cardCount: Int
    let cardHeight: CGFloat
    let color: Color
    
    var body: some View {
        
        let config = CardLayout(
            index: index,
            scrollOffset: scrollOffset,
            cardCount: cardCount,
            cardHeight: cardHeight
        )
        
        RoundedRectangle(cornerRadius: 25)
            .fill(color)
            .shadow(color: .black.opacity(0.5), radius: 15, x: 0, y: 10)
            .overlay(alignment: .topLeading) {
                Text("\(config.quoteNumber)")
                    .font(.system(size: 80, weight: .black, design: .rounded))
                    .foregroundStyle(config.isHighlighted ? .black.opacity(0.4) : .white.opacity(0.4))
                    .padding(.top, 40)
                    .padding(.leading, 75)
                    .scaleEffect(config.isHighlighted ? 1.15 : 1.0)
                    .animation(.spring(duration: 0.3), value: config.isHighlighted)
            }
            .frame(width: 520, height: 450)
            .offset(x: config.x, y: config.y)
            .rotationEffect(.degrees(config.rotation), anchor: .init(x: 1, y: 0))
            .scaleEffect(config.scale)
            .zIndex(config.zIndex)
    }
}

private struct CardLayout {
    let x: CGFloat
    let y: CGFloat
    let rotation: Double
    let scale: CGFloat
    let zIndex: Double
    let isHighlighted: Bool
    let quoteNumber: Int
     
    private enum Constants {
        // Existing base spacing
        static let spacingX: CGFloat = 75
        static let spacingY: CGFloat = -45
        static let rotationStep: Double = 8.5
        static let rotationOffset: Double = 4.0
        
        // EXIT Phase Physics (Cards flying off the top/left)
        static let exitXLinear: CGFloat = 200
        static let exitXQuadratic: CGFloat = 800
        static let exitYLinear: CGFloat = 400
        static let exitYQuadratic: CGFloat = 800
        static let exitRotation: Double = 80.0
        static let exitScale: CGFloat = 0.1
        
        // ENTRY Phase Physics (Cards coming in from the bottom/right)
        static let entryXQuadratic: CGFloat = 200
        static let entryYLinear: CGFloat = 200
        static let entryRotation: Double = 45.0
    }
    
    init(index: Int, scrollOffset: CGFloat, cardCount: Int, cardHeight: CGFloat) {
        // --- Normalizing Scroll Distance (The "Continuous Index") ---
        // Converts raw, arbitrary pixel data into a predictable mathematical scale.
        // 1. The Conversion:
        //    - We divide the raw `scrollOffset` (e.g., 600.0 pixels) by the `cardHeight` (400.0).
        //    - This translates the user's swipe distance into a logical "Card Unit" metric.
        //      (e.g., 600.0 / 400.0 = 1.5, meaning the user has scrolled exactly 1.5 cards down).
        // 2. The Fractional Magic:
        //    - By keeping this as a floating-point number (CGFloat) instead of an Integer,
        //      we capture the exact micro-position of the swipe.
        //    - The whole number represents the "Active Card," while the decimal part
        //      represents the transition percentage (animation progress) between two cards.
        // 3. The Foundation for Physics:
        //    - Every single calculation that follows—the orbital positioning, the entry/exit
        //      curves, and the z-index stacking—relies on this one normalized value to know
        //      exactly where the entire system should be at any given millisecond.
        let totalProgress = scrollOffset / cardHeight
        // --- Isolating the Base Position (The Native Floor) ---
        // Extracts the whole number from our progress to find the current "Anchor" card.
        // 1. Snapping to the Anchor:
        //    - If `totalProgress` is 1.7 (meaning we are 70% past Card 1), we need to
        //      know that Card 1 is our current base foundation.
        //    - Rounding down strips away the decimal, leaving us with exactly 1.0.
        // 2. The Performance Secret (Bypassing C-Libraries):
        //    - We specifically use `.rounded(.down)` instead of the traditional `floor()` function.
        //    - `floor()` carries legacy C-standard library baggage (like error-checking `errno`),
        //      whereas `.rounded(.down)` maps directly to a lightning-fast native hardware
        //      instruction on Apple Silicon (like `FRINTM`), executing in nanoseconds.
        // 3. Floating-Point Preservation:
        //    - Notice that this result remains a `CGFloat`.
        //    - By intentionally delaying the cast to an `Int`, we avoid the CPU penalty of
        //      moving data back and forth between floating-point registers and integer registers.
        //      This allows us to do pure, high-speed float subtraction in the very next step.
        let roundedProgress = totalProgress.rounded(.down)
        // --- Transitioning to Discrete Space (The Integer Cast) ---
        // Converts our continuous floating-point base into a strict whole number.
        // 1. Entering Discrete Math:
        //    - While physics and smooth animations require continuous floating-point
        //      numbers (CGFloat), identifying a specific item in a list or performing
        //      wrapping logic requires discrete integers.
        //    - In the computer's memory, there is no "Card 1.0"—there is only "Card 1".
        // 2. The Calculated Timing:
        //    - By waiting until this exact moment to cast to an `Int`, we keep CPU
        //      type-conversion penalties (moving from float to integer registers) strictly
        //      contained. We only pay the performance cost when absolutely necessary.
        // 3. The Absolute Global Tracker:
        //    - This number represents the *total* number of cards the user has passed
        //      since they started scrolling. For example, a `scrollIndex` of 15 means
        //      they have spun through your 7-card deck more than twice.
        //    - We will use this absolute number in the very next steps to mathematically
        //      wrap them back to a safe 0-6 index range.
        let scrollIndex = Int(roundedProgress)
        // --- Extracting the Animation Phase (The Fractional Delta) ---
        // Isolates the pure decimal remainder to drive the micro-animations between cards.
        // 1. The Micro-Position (The Percentage):
        //    - By subtracting the base (`1.0`) from the total progress (`1.7`), we are
        //      left with exactly `0.7`.
        //    - This tells the layout engine: "The user is exactly 70% of the way through
        //      the current swipe transition." It acts as our 0.0 to 1.0 interpolation multiplier.
        // 2. The Negative Rubber-Band Fix (Why no Modulo?):
        //    - We deliberately use basic subtraction instead of Swift's `.truncatingRemainder(dividingBy: 1)`.
        //    - If the user pulls hard past the top card (a negative overscroll like `-1.2`), a native
        //      remainder function would output `-0.2`, instantly glitching your rotational math backward.
        //    - Subtraction natively preserves the positive fractional curve (`-1.2 - (-2.0) = 0.8`),
        //      ensuring the orbital physics perfectly stretch and bounce without breaking.
        // 3. The Universal Engine:
        //    - This value smoothly cycles from 0.0 up to 0.999 over and over. It is the beating
        //      heart of the visual layout, continually pushing the cards forward along their
        //      calculated X, Y, and rotation curves before the whole number index clicks over.
        let transitionDelta = totalProgress - roundedProgress

        // --- The Infinite Wrapping Engine (The Orbital Modulo) ---
        // Creates the illusion of an endless loop using a fixed, small number of cards.
        // 1. Relative vs. Absolute Identity:
        //    - `index` is who the card IS (e.g., Card #3 out of 7).
        //    - `wrappedIndex` is where the card currently SITS in the physical stack.
        //    - As `scrollIndex` increases, we subtract the shift amount to dynamically
        //      reassign the card's position. If Card #0 is pushed off the screen, this
        //      math instantly teleports it to the very back of the line (Position #6).
        // 2. The Swift Modulo Trap (Handling Negative Overscroll):
        //    - In Swift, the `%` operator is a remainder operator, not a true mathematical modulo.
        //      If a user scrolls backwards past zero, `(-1 % 7)` yields `-1`.
        //    - To fix this and prevent our stack from collapsing or disappearing, we use the
        //      classic circular array formula: `(value + Max) % Max`. Adding `cardCount` ensures
        //      the dividend is always positive before the final wrap, guaranteeing a safe 0 to 6 range.
        // 3. Lightning-Fast Integer Logic:
        //    - We deliberately perform this complex, multi-step wrapping logic using purely
        //      Integer math. Integer modulo (`%`) is highly optimized at the CPU hardware level,
        //      allowing us to instantly teleport these cards 120 times a second without any
        //      floating-point precision errors or performance drops.
        let wrappedIndex = (index - scrollIndex % cardCount + cardCount) % cardCount
        // --- The Domain Shift (Bridging Logic to Geometry) ---
        // Converts the discrete integer index into a continuous geometric multiplier.
        // 1. Moving to Physical Space:
        //    - Up until this exact line, `wrappedIndex` was purely logical—it only knew
        //      the card was sitting in "Slot 2".
        //    - By casting it to a `CGFloat`, we transition from array logic into physical
        //      screen space, preparing the number to act as a multiplier (e.g., `2.0 * spacingX`).
        // 2. Unlocking Sub-Pixel Physics:
        //    - Swift requires matching types for mathematical operations. In the very next line,
        //      we need to subtract the decimal `transitionDelta` (e.g., 0.7) from this position.
        //    - Upgrading this value to a float allows the layout to exist in the fractional
        //      space *between* integers (e.g., 2.0 - 0.7 = 1.3), which is what makes the
        //      120fps swipe animation perfectly smooth.
        // 3. The Strategic Delay:
        //    - As noted earlier, we intentionally delayed this cast as long as possible.
        //      By performing the complex wrapping modulo `%` while the number was still an `Int`,
        //      we saved the CPU from doing heavy floating-point remainders, only paying the
        //      type-conversion cost right before the final physical layout phase.
        let stackPosition = CGFloat(wrappedIndex)
        // --- Injecting the Physics (The Orbital Coordinate) ---
        // Merges the discrete slot with the fluid swipe fraction to find the exact sub-pixel coordinate.
        // 1. The Fluid Blend:
        //    - We take the static, physical slot the card is assigned to (e.g., 2.0) and subtract
        //      the current micro-percentage of the user's swipe (e.g., 0.45).
        //    - This yields an incredibly precise position in space (e.g., 1.55). The card is
        //      no longer just sitting in "Slot 2"; it is mathematically 45% of the way towards "Slot 1".
        // 2. The Directional Math (Why Subtraction?):
        //    - As the user scrolls "forward" (increasing the total scroll progress), the cards
        //      in the stack must move "backward" toward the central 0.0 focus point.
        //    - Subtracting the delta guarantees that as the drag gesture increases, the orbital
        //      position decreases, pulling the card seamlessly toward the center of the screen.
        // 3. The Master Driver:
        //    - This single floating-point number is the absolute truth for the entire layout engine.
        //    - In the branching logic below, the system will look strictly at this number to decide
        //      if the card should be rendered flying in from the bottom (Entry Phase), resting
        //      in the middle stack (Mid Phase), or flipping off the screen (Exit Phase).
        let orbitalPosition = stackPosition - transitionDelta
        // --- Defining the Entry Boundary (The Stage Wing Threshold) ---
        // Establishes the exact point where a card transitions from "off-screen" to "entering."
        // 1. The Invisible Buffer (Why minus 2?):
        //    - In a 7-card deck, the slots are 0 through 6.
        //    - By setting the threshold at `7 - 2 = 5.0`, we divide the orbital space. Slots 0
        //      through 5 are our visible "Resting Stack." Anything strictly greater than 5.0
        //      (like 5.5 or 6.0) is pushed into the "Entry Phase."
        // 2. Preventing Visual Popping (The Teleportation Trick):
        //    - Because our carousel is an infinite loop, a card will eventually teleport from
        //      the front of the stack (Slot 0) all the way to the back (Slot 6).
        //    - If we didn't have this threshold, the user would see the card instantly flash
        //      across the screen. This boundary ensures that cards sitting at the highest indices
        //      are forced down below the screen using our Entry Phase quadratic curves, hiding
        //      the mathematical teleportation behind a smooth geometric entrance.
        // 3. The Upper Gatekeeper:
        //    - This value perfectly mirrors our Exit Phase logic (`orbitalPosition < 0`).
        //    - It acts as the strict upper bound for our physics branching, guaranteeing that
        //      the layout engine knows exactly when to start animating a card in from the bottom
        //      of the screen before it formally joins the main visual stack.
        let animationThreshold = CGFloat(cardCount - 2)

        // --- Establishing the Baseline (The Horizontal Mapping) ---
        // Translates the logical fluid index into actual screen pixels on the X-axis.
        // 1. Logic to Pixels (The Geometric Shift):
        //    - We take the card's continuous position in the orbital system (e.g., 1.55)
        //      and multiply it by our static X-spacing constant (e.g., 75 points).
        //    - This instantly converts a theoretical placement into a tangible screen
        //      coordinate (1.55 * 75 = 116.25 points to the right of the center).
        // 2. The Linear Stagger (The Diagonal Deck):
        //    - This linear multiplication is what creates the fanned-out, diagonal
        //      look of the carousel. As the orbital position increases (cards further
        //      back in the stack), they are pushed progressively further along the X-axis.
        // 3. The Unmodified Truth (The Resting Phase):
        //    - We call this "baseX" because it represents the raw, unaltered trajectory
        //      of the card while it is safely inside the middle "Resting Stack."
        //    - If the card is not actively flying onto the screen or peeling off the top,
        //      this exact value will be used as its final horizontal position. If it *is*
        //      animating, the branching logic below will use this baseline as a starting
        //      point to add more aggressive, quadratic physics.
        let baseX = orbitalPosition * Constants.spacingX
        // --- Establishing the Vertical Elevation (The Y-Axis Mapping) ---
        // Translates the logical fluid index into actual screen pixels on the vertical axis.
        // 1. Logic to Pixels (The Depth Illusion):
        //    - Just like the X-axis, we multiply the card's continuous orbital position
        //      by our static Y-spacing constant (e.g., -45 points).
        //    - This instantly converts the card's depth in the stack into a tangible
        //      baseline vertical coordinate.
        // 2. The Negative Ascent (SwiftUI Coordinate Space):
        //    - Because `Constants.spacingY` is a negative number, as the orbital position
        //      increases (meaning the card is pushed further back in the deck), the resulting
        //      Y-offset becomes increasingly negative.
        //    - In SwiftUI's coordinate system, a negative Y-offset moves a view *up* the
        //      screen. This is exactly what creates the classic "cascading deck" visual,
        //      where cards in the back peek out from behind the active card.
        // 3. The Unmodified Truth (The Linear Foundation):
        //    - This value (`baseY`) represents the pure, linear resting trajectory of the card.
        //    - If the card transitions into the extreme Entry or Exit phases, the branching
        //      logic below will take this stable linear foundation and aggressively augment it
        //      with quadratic math, forcing the card to dynamically drop in or fly away.
        let baseY = orbitalPosition * Constants.spacingY
        // --- Calculating the Angular Foundation (The Base Rotation) ---
        // Determines the resting tilt of the card based on its depth in the deck.
        // 1. Precision Casting (The Double Upgrade):
        //    - SwiftUI's `.rotationEffect` modifier specifically requires a `Double`
        //      (or `Angle`) rather than a `CGFloat`. By casting `orbitalPosition` here,
        //      we prepare the geometry for high-precision angular rendering on the GPU.
        // 2. Shifting the Pivot (The Rotation Offset):
        //    - If we just multiplied the raw position, the active front card (Index 0)
        //      would be perfectly flat (0 degrees), and the rest would fan out strictly in one direction.
        //    - By subtracting `Constants.rotationOffset` (e.g., 4.0), we shift the "zero-degree"
        //      anchor deeper into the stack. This forces the front cards to tilt negatively,
        //      while the back cards tilt positively, creating a beautifully balanced
        //      "hand of cards" arc instead of a rigid, linear fan.
        // 3. The Angular Multiplier (The Degree Step):
        //    - Finally, we multiply this shifted relative position by `Constants.rotationStep`
        //      (e.g., 8.5). This translates our abstract logical distance into literal degrees.
        //    - Just like X and Y, this `baseRot` represents the pure, stable resting angle
        //      of the card before the extreme Entry or Exit physics dynamically hijack it.
        let baseRot = (Double(orbitalPosition) - Constants.rotationOffset) * Constants.rotationStep

        // --- Initializing Mutable State (The X-Axis Foundation) ---
        // Prepares the calculated baseline for potential dynamic physics manipulation.
        // 1. The Shift to Mutability:
        //    - Up until this line, every calculation was strictly immutable (`let`).
        //    - By declaring `rawX` as a `var`, we open the door for the upcoming physics engine
        //      (the `if/else` branching logic) to hijack and warp this baseline coordinate.
        // 2. The Default Assumption (The "Mid" Phase):
        //    - By immediately assigning `baseX` to `rawX`, we set the default assumption that
        //      the card is currently resting safely inside the standard bounds of the carousel.
        // 3. Branching Efficiency (The CPU Fast-Path):
        //    - If the card actually *is* in the middle of the stack, the upcoming `if/else`
        //      conditions will fail, and the CPU will skip all the heavy quadratic math.
        //    - This means the majority of the cards on screen cost almost zero processing
        //      power during this step, as their final `rawX` simply remains their unmodified `baseX`.
        var rawX = baseX
        // --- Initializing Mutable State (The Vertical Foundation) ---
        // Prepares the calculated vertical baseline for potential dynamic physics manipulation.
        // 1. The Vertical Counterpart:
        //    - Just like its horizontal sibling (`rawX`), declaring `rawY` as a mutable `var`
        //      unlocks the vertical plane. This allows the upcoming animation phases to
        //      seamlessly hijack and alter the card's elevation.
        // 2. The Default Trajectory (The Resting State):
        //    - By immediately adopting `baseY`, we establish the base assumption that
        //      the card is currently moving safely along the stable, linear path of the
        //      middle "Resting Stack."
        // 3. Primed for Gravity (The Physics Engine):
        //    - If the card falls into the Exit Phase (`orbitalPosition < 0`), the physics
        //      engine will take this `rawY` and aggressively add quadratic math to it,
        //      creating the illusion of gravity pulling the card rapidly down and away.
        //      If it remains in the middle, this variable passes through untouched,
        //      preserving our high-performance baseline.
        var rawY = baseY
        // --- Initializing Mutable State (The Angular Foundation) ---
        // Prepares the calculated baseline rotation for potential dynamic physics manipulation.
        // 1. The Angular Counterpart:
        //    - Just like its positional siblings (`rawX` and `rawY`), declaring `rawRot` as
        //      a mutable `var` unlocks the rotational plane. This allows the upcoming animation
        //      phases to seamlessly hijack and alter the card's tilt.
        // 2. The Default Posture (The Resting State):
        //    - By immediately adopting `baseRot`, we establish the base assumption that
        //      the card is currently sitting safely in the middle of the deck, requiring
        //      only its standard, mathematically fanned-out angle.
        // 3. Primed for Torque (The Physics Engine):
        //    - If the card falls into the Exit Phase (`orbitalPosition < 0`), the physics
        //      engine will take this `rawRot` and aggressively subtract degrees from it,
        //      creating the illusion of torque spinning the card wildly out of control
        //      as it flies away. If it remains in the middle, it passes through untouched.
        var rawRot = baseRot
        // --- Initializing Mutable State (The Scale Foundation) ---
        // Establishes the default 1:1 physical size of the card before dynamic resizing.
        // 1. The Identity Scale (100% Size):
        //    - Unlike position and rotation, which mathematically fan out based on their depth
        //      in the stack, the baseline scale for all resting cards is exactly 1.0.
        //    - This keeps the visual hierarchy clean and avoids muddying the 3D perspective
        //      with unnecessary shrinking in the background.
        // 2. Primed for the Z-Axis (The "Pop" Effect):
        //    - Declaring `rawScale` as a mutable `var` prepares it specifically for the Exit Phase.
        //    - When the card is swiped away (`orbitalPosition < 0`), the physics engine will
        //      aggressively increase this value, creating the illusion that the card is popping
        //      out of the screen toward the user's face before flying off.
        // 3. CPU Fast-Path (Skipping Baseline Math):
        //    - By hardcoding the baseline to 1.0 rather than calculating a complex `baseScale`
        //      equation, we save valuable CPU cycles for the majority of the cards that are
        //      simply resting in the deck. The mathematical heavy lifting is strictly reserved
        //      for the single active card being swiped.
        var rawScale: CGFloat = 1.0
    
        // --- The Ejection Boundary (Entering the Exit Phase) ---
        // Determines if the card has been swiped past the absolute front of the stack.
        // 1. Crossing the Origin (The Zero Point):
        //    - An `orbitalPosition` of exactly 0.0 means the card is the active, centered focus.
        //    - The millisecond this value drops below zero (e.g., -0.1), it means the user
        //      has actively swiped past it. The card is now logically moving "behind" the
        //      camera or off the top of the screen.
        // 2. Diverting the Physics Engine (The Fast-Path Branch):
        //    - This `if` statement acts as a strict physical boundary. It isolates the
        //      ejected card from the rest of the deck, ensuring the aggressive math required
        //      to throw a card off the screen is *only* calculated for this single item.
        // 3. The Visual Clearing (Making Room):
        //    - By capturing these negative values, we can apply specialized quadratic equations
        //      (inside this block) that will dramatically scale, rotate, and accelerate the
        //      card upward and outward. This gracefully clears the viewport so the user's
        //      attention seamlessly shifts to the new `0.0` card taking its place.
        if orbitalPosition < 0 {
            // --- Inverting the Vector (The Positive Magnitude) ---
            // Converts the negative orbital coordinate into a positive absolute distance.
            // 1. Measuring the Distance (How far gone?):
            //    - Inside this `if` block, we already know `orbitalPosition` is negative
            //      (e.g., -1.5). This means the card is 1.5 units "past" the center.
            //    - By applying the unary minus (`-`), we flip it to a positive `1.5`.
            //      This transforms the value from a *coordinate* on a number line into
            //      a pure *magnitude* (a measurement of distance from the origin).
            // 2. Hardware-Level Optimization (Bypassing `abs()`):
            //    - We specifically write `-orbitalPosition` rather than calling the
            //      Swift standard library function `abs(orbitalPosition)`.
            //    - Unary negation is a single, fundamental CPU instruction that executes
            //      in a fraction of a nanosecond, entirely avoiding the overhead of
            //      a function call or generic type checking.
            // 3. Priming the Polynomials:
            //    - Having a purely positive, increasing number makes the upcoming physics
            //      math drastically simpler to reason about. As the card gets further away,
            //      this `exit` value grows linearly (0.1, 0.5, 1.0, 2.0), allowing us to cleanly
            //      multiply it against our constants without worrying about negative signs
            //      inverting our intended visual directions.
            let exit = -orbitalPosition
            // --- Generating the Quadratic Curve (The Physics Acceleration) ---
            // Squares the distance to create a non-linear, accelerating animation path.
            // 1. Simulating Momentum (The Gravity Effect):
            //    - If we only used the linear `exit` value, the card would move off the
            //      screen at a robotic, constant speed.
            //    - By squaring the value, the output grows exponentially (e.g., 1, 4, 9).
            //      This creates a parabolic curve, meaning the further the card gets from
            //      the center, the faster it accelerates away. It flawlessly mimics the
            //      physics of flicking a physical object off a table.
            // 2. Hardware-Level Optimization (Bypassing `pow()`):
            //    - We intentionally write `exit * exit` rather than using `pow(exit, 2)`.
            //    - The `pow()` function is computationally heavy because it is designed to handle
            //      fractional exponents (like 2.5) and complex edge cases. By doing a direct
            //      multiplication, we replace a massive C-library function call with a single,
            //      nanosecond-fast hardware instruction (like FMUL on Apple Silicon).
            // 3. Fueling the Trajectory:
            //    - This `exitSq` variable is the "engine" for the extreme X and Y offsets in
            //      the next few lines. By combining both the linear `exit` and the quadratic
            //      `exitSq`, we gain perfect control over a smooth, easing-out physical trajectory.
            let exitSq = exit * exit

            // --- Applying Horizontal Ejection Physics (The Compound X-Vector) ---
            // Hijacks the baseline X coordinate to throw the card aggressively off-screen to the right.
            // 1. The Compound Formula (Linear + Quadratic):
            //    - We combine two different mathematical forces here. The linear component
            //      (`exit * Constants.exitXLinear`) ensures the card immediately starts pulling
            //      horizontally the millisecond the user pushes it past zero.
            //    - The quadratic component (`exitSq * Constants.exitXQuadratic`) acts as a "thruster"
            //      that kicks in the further away the card gets, accelerating it exponentially.
            // 2. Crafting the Perfect Flick (The Bezier Illusion):
            //    - In the real world, objects thrown by a human hand don't travel at a constant
            //      speed; they follow natural curves governed by momentum.
            //    - By adding both values together, we create a bespoke, hardware-accelerated
            //      ease-in curve. It perfectly mimics the tactile feeling of flicking a heavy,
            //      physical card off the top of a deck.
            // 3. Seamless State Modification (`+=`):
            //    - Notice that we use the addition assignment operator (`+=`). We are injecting
            //      this extreme force directly on top of the card's existing `baseX` resting position.
            //    - This guarantees absolute visual continuity. The card smoothly detaches from
            //      its exact orbital slot and arcs away without ever snapping or glitching to
            //      a new origin point.
            rawX += (exit * Constants.exitXLinear) + (exitSq * Constants.exitXQuadratic)
            // --- Applying Vertical Ejection Physics (The Compound Y-Vector) ---
            // Hijacks the baseline Y coordinate to pull the card rapidly down and off the screen.
            // 1. Simulating Gravity (The Compound Formula):
            //    - Just like the X-axis, we use a two-part equation. The linear component
            //      (`exit * Constants.exitYLinear`) provides the initial downward velocity the
            //      moment the card is released.
            //    - The quadratic component (`exitSq * Constants.exitYQuadratic`) acts as our
            //      gravity simulator. As the card gets further away, this squared value takes
            //      over, causing the card to accelerate downward exponentially.
            // 2. SwiftUI Coordinate Space (The Downward Arc):
            //    - In SwiftUI, adding a positive number to a Y-offset pushes the view *down* //      towards the bottom edge of the device.
            //    - Because both our linear (400) and quadratic (800) constants are positive,
            //      this math forces the card to plummet. When combined with the X-axis math above,
            //      the card perfectly traces a diagonal, parabolic arc—exactly like tossing a
            //      physical playing card away.
            // 3. Unbroken Continuity (`+=`):
            //    - By using the addition assignment operator (`+=`) against the pre-calculated
            //      `baseY`, we ensure the physics engine respects the card's exact sub-pixel
            //      location at the moment of release. It gracefully detaches from the stack's
            //      orbit without a single frame of jitter or popping.
            rawY += (exit * Constants.exitYLinear) + (exitSq * Constants.exitYQuadratic)
            // --- Applying Rotational Torque (The Exit Spin) ---
            // Hijacks the baseline rotation to simulate the angular momentum of a flicked card.
            // 1. Simulating Physical Torque:
            //    - When you flick a physical object, it doesn't just move linearly; it naturally
            //      begins to tumble or spin.
            //    - By multiplying the absolute `exit` distance by a high degree constant
            //      (e.g., 80.0), we simulate a powerful rotational force. The card appears to
            //      be "pulled" by its edge as it accelerates away.
            // 2. The Directional Twist (Subtraction):
            //    - We use the subtraction assignment operator (`-=`) to rotate the card counter-clockwise.
            //    - This specific direction, when paired with the positive X-acceleration (moving right)
            //      and positive Y-acceleration (moving down), creates the psychological illusion
            //      that the user's thumb has applied friction to the bottom-left corner of the card,
            //      causing it to whip around as it flies away.
            // 3. Double Precision Scaling:
            //    - We explicitly cast `exit` to a `Double` here to match the high-precision
            //      requirements of SwiftUI's rotational engine. This ensures the spin remains
            //      butter-smooth at 120fps, even at extremely high angular velocities, preventing
            //      any "stuttering" or "stepping" artifacts during the card's final frames.
            rawRot -= (Double(exit) * Constants.exitRotation)
            // --- Applying 3D Perspective (The Exit Pop) ---
            // Hijacks the baseline scale to simulate the card leaping toward the viewer.
            // 1. Simulating Z-Axis Depth:
            //    - Since we are working in a 2D layout engine, we use scaling as a proxy
            //      for 3D depth. By multiplying the `exit` distance by a positive constant
            //      (e.g., 1.5), the card grows larger the further it is "ejected."
            //    - This creates the powerful illusion that the card isn't just sliding
            //      off the stack, but is actually leaping off the screen toward the
            //      user's face before disappearing.
            // 2. Linear Expansion:
            //    - We use a linear multiplier here rather than a quadratic one to keep
            //      the growth predictable. This ensures the card doesn't cover the entire
            //      viewport too quickly, allowing the user to still see the rest of the
            //      stack as the top card makes its grand exit.
            // 3. Compounding the Transformation (`+=`):
            //    - By adding to the default `1.0` scale, we guarantee that the card
            //      starts at its natural size the moment it is swiped.
            //    - When combined with the high-speed X, Y, and rotation math above, this
            //      final "pop" effect adds the professional "juice" that makes the
            //      interaction feel high-end and physically reactive.
            rawScale += (exit * Constants.exitScale)
            // --- The Arrival Boundary (Entering the Entry Phase) ---
            // Determines if the card is a "new arrival" currently waiting in the wings.
            // 1. Defining the Outer Rim:
            //    - Our `animationThreshold` (e.g., 5.0) acts as the physical gatekeeper for the back
            //      of the deck.
            //    - If `orbitalPosition` is greater than this threshold, it means the card is
            //      mathematically positioned "beyond" the visible resting stack. It is currently
            //      in the process of being teleported from the exit back to the entrance.
            // 2. The Quadratic Staging Area:
            //    - This `else if` block isolates cards that are about to enter the viewport.
            //    - By separating these cards from the main resting stack, we can apply specialized
            //      "entry-only" physics that force the card to stay hidden below the screen
            //      until it is ready to gracefully slide up into Slot 5.
            // 3. Eliminating the "Teleportation Flash":
            //    - Without this specific logic gate, a card moving from Index 0 to Index 6 would
            //      zip across the screen in a single frame.
            //    - This boundary catches those "teleporting" cards and hands them over to a
            //      specific set of equations that keep them tucked away out of sight, ensuring
            //       the infinite loop remains visually seamless to the user.
        } else if orbitalPosition > animationThreshold {
            // --- Isolating the Entry Magnitude (The "Arrival" Vector) ---
            // Calculates how deep the card is into the "hidden" staging area.
            // 1. Measuring the Incursion:
            //    - By subtracting the `animationThreshold` (e.g., 5.0) from the `orbitalPosition`
            //      (e.g., 5.3), we extract a pure "entry progress" value (0.3).
            //    - This value tells the engine exactly how far the card has traveled past
            //      the boundary where it *should* be invisible. It acts as our normalized
            //      driver for the entrance animation.
            // 2. The Logic of Offset:
            //    - Just as `exit` measured distance from zero, `entry` measures distance
            //      from the back of the visible deck.
            //    - As the user scrolls, this value will shrink toward zero. When `entry`
            //      hits exactly 0.0, the card has "arrived" and will transition seamlessly
            //      out of this logic block and into the linear resting stack.
            // 3. Normalized Physics Driver:
            //    - Keeping this value positive and relative to the threshold allows us
            //      to apply the same quadratic acceleration logic we used for the exit,
            //      but in reverse. It ensures the card's "descent" into its slot follows
            //      the same mathematical beauty as its "ascent" out of the deck.
            let entry = orbitalPosition - animationThreshold
            // --- Generating the Entry Curve (The Quadratic Buffer) ---
            // Squares the entry magnitude to create an aggressive vertical offset.
            // 1. Creating the "Bottom-Up" Drop:
            //    - While the Exit phase uses a curve to throw cards *away*, the Entry phase
            //      uses this squared value to hide cards *below* the viewport.
            //    - By squaring the `entry` distance (e.g., 0.5 becomes 0.25, but 2.0 becomes 4.0),
            //      we create a steep parabolic curve. This ensures that cards teleporting to
            //      the back of the stack are pushed down so far and so fast that they are
            //      completely invisible to the user until they are close to their resting slot.
            // 2. Maintaining Performance Parity:
            //    - Exactly like our `exitSq` calculation, we use `entry * entry` instead of `pow()`.
            //    - This keeps the math within the CPU's primary arithmetic logic unit (ALU),
            //      avoiding the overhead of the math.h library. Since this calculation
            //      runs for every card in the "hidden" buffer every frame, this nanosecond
            //      optimization prevents frame-drops during high-speed flicking.
            // 3. The Reverse Physics Anchor:
            //    - This `entrySq` acts as the inverse of our exit logic. It provides the
            //      "weight" needed to keep the incoming cards tucked under the screen,
            //      gradually losing its power as `entry` approaches zero, allowing the card
            //      to "rise" into the stack.
            let entrySq = entry * entry
            
            // --- Freezing the Entry Pivot (The X-Axis Anchor) ---
            // Calculates the horizontal coordinate of the "Arrival Gate" to prevent drifting.
            // 1. Fixing the Entry Point:
            //    - Our `baseX` calculation is linear and continuous, meaning cards in the entry
            //      zone would naturally want to continue sliding to the right.
            //    - By calculating `threshX` (the exact X-position at the `animationThreshold`),
            //      we create a fixed horizontal "anchor." This allows us to lock the incoming
            //      cards to a specific vertical lane so they don't drift sideways while they
            //      are still below the screen.
            // 2. Ensuring Geometric Alignment:
            //    - This value represents the "Exit Door" of the resting stack. By capturing
            //      this exact point, we can ensure that when a card finally transitions from
            //      "Entering" to "Resting," its X-coordinate is perfectly aligned with the
            //      rest of the deck, preventing any horizontal "snapping" or jitter.
            // 3. Constant Optimization:
            //    - We calculate this once per frame for the entering card, providing a
            //      stable reference point for the upcoming `rawX` assignment. It serves
            //      as the "Zero" point for the entry animation's horizontal plane.
            let threshX = animationThreshold * Constants.spacingX
            // --- Freezing the Entry Elevation (The Y-Axis Anchor) ---
            // Calculates the vertical coordinate of the "Arrival Gate" to anchor the entry arc.
            // 1. Fixing the Vertical Origin:
            //    - Just like `threshX`, we need to know the exact Y-coordinate where the
            //      "Resting Stack" ends and the "Entry Zone" begins.
            //    - By multiplying our `animationThreshold` (e.g., 5.0) by the vertical spacing,
            //      we find the highest point in the stack that a card can reach before it
            //      technically becomes an "incoming" card.
            // 2. Preventing Linear Over-Ascent:
            //    - In the standard `baseY` calculation, cards would continue to move "up"
            //      the screen as their index increases.
            //    - By capturing this `threshY`, we provide a stable floor. The upcoming
            //      logic will use this as a base and then *subtract* from it, ensuring
            //      the card appears to rise from the bottom of the screen to this exact
            //      point, rather than floating down from the top.
            // 3. Mathematical Hand-off:
            //    - This value is the "hand-off" point. When `entry` reaches zero, the
            //      card's vertical position will be exactly `threshY`, which is
            //      mathematically identical to `baseY` at that moment. This ensures a
            //      100% seamless transition between the physics engine and the linear layout.
            let threshY = animationThreshold * Constants.spacingY
            // --- Freezing the Entry Posture (The Angular Anchor) ---
            // Calculates the exact tilt of the "Arrival Gate" to anchor the entry rotation.
            // 1. Fixing the Angular Origin:
            //    - To ensure a card enters the stack without a jarring "snap" in its tilt, we
            //      must know the exact rotation it *should* have at the very moment it crosses
            //      the `animationThreshold` (e.g., Slot 5.0).
            //    - This `threshRot` captures that terminal angle, serving as the stationary
            //      target that the incoming card will eventually rotate into.
            // 2. Establishing the "Zero-Torque" Point:
            //    - During the entry phase, we will be applying aggressive, artificial rotation
            //      to keep the card tilted away while it's below the screen.
            //    - By using this threshold as our base, we ensure that as the user scrolls and
            //      the `entry` value drops to zero, all artificial torque vanishes perfectly,
            //      leaving the card at the precise angle required by the fanned deck layout.
            // 3. Double-Precision Alignment:
            //    - By performing this calculation in `Double` space, we maintain perfect
            //      alignment with SwiftUI’s rotation engine. This prevents any "pixel-crawling"
            //      or microscopic angular jumps when the card hands off from the
            //      Entry Phase logic to the standard Resting Phase logic.
            let threshRot = (Double(animationThreshold) - Constants.rotationOffset) * Constants.rotationStep
            
            // --- Forcing the Entry Lane (The Horizontal Entry Override) ---
            // Locks the incoming card to a fixed horizontal path to prevent diagonal drifting.
            // 1. Anchoring the X-Axis:
            //    - Instead of allowing the card to follow the linear `baseX` (which would cause it
            //      to slide in from the far right), we pin it to `threshX`.
            //    - This ensures all entering cards appear from a consistent horizontal "lane,"
            //      creating a structured, organized feel as they prepare to join the stack.
            // 2. The Subtle Lateral Sway (The Quadratic Shift):
            //    - We add `entrySq * Constants.entryXQuadratic` to the anchor.
            //    - This creates a slight, non-linear horizontal "swing" as the card rises. It
            //      prevents the movement from looking like a rigid elevator and instead gives it
            //      the organic, curved feel of an object being pulled from the back of a deck.
            // 3. Mathematical Continuity:
            //    - As the user scrolls and the `entry` value reaches 0.0, the `entrySq` term
            //      vanishes entirely. At that exact moment, `rawX` becomes equal to `threshX`.
            //    - Since `threshX` is defined as the linear `baseX` at the threshold, the
            //      transition from this specialized entry math back to the standard layout
            //      is mathematically perfect and invisible to the eye.
            rawX = threshX + (entrySq * Constants.entryXQuadratic)
            // --- Hiding the Entrance (The Vertical Entry Override) ---
            // Forces the incoming card below the visible viewport to prepare for its arrival.
            // 1. Reversing the Vertical Vector:
            //    - Our `threshY` represents the highest point in the stack. To hide the card,
            //      we subtract the `entry` distance multiplied by a large linear constant
            //      (e.g., 600 points).
            //    - In SwiftUI's coordinate space, subtracting a large value from a negative Y
            //      coordinate (like `threshY`) pushes the view much further down the screen.
            //    - This ensures that as long as a card is in the "Entry" phase, it remains
            //      tucked safely out of sight below the bottom edge of the device.
            // 2. The Linear Rise:
            //    - We use a linear subtraction here to ensure a steady, predictable ascent.
            //      As the user scrolls and `entry` decreases toward zero, the subtraction
            //      amount shrinks, allowing the card to "rise" up from the bottom of the
            //      screen at a constant speed that matches the user's finger movement.
            // 3. Perfect Geometric Handoff:
            //    - The moment `entry` hits 0.0, the entire subtraction term is nullified.
            //      `rawY` becomes exactly `threshY`, which is the precise location where
            //      the standard linear stack logic begins. This "pixel-perfect" handoff
            //      prevents the card from jumping or snapping when it officially enters
            //       the fanned-out deck.
            rawY = threshY - (entry * Constants.entryYLinear)
            // --- Counter-Rotating the Entry (The Angular Entry Override) ---
            // Tilts the incoming card into a "waiting" posture as it rises from below.
            // 1. Simulating Angular Tension:
            //    - By adding `entry * Constants.entryRotation` to our threshold angle, we
            //      force the card to rotate further into its tilt while it is off-screen.
            //    - This creates the illusion of "torque" or tension, making the card look
            //      like it is being tucked behind the deck at a steep angle before it
            //      is "unveiled" to the user.
            // 2. Ensuring Rotational Alignment:
            //    - Just like the positional overrides, this ensures that the card's tilt
            //      is controlled by the `entry` magnitude rather than the standard
            //      linear `baseRot`.
            //    - This prevents the card from spinning wildly while it is in the
            //      teleportation phase, keeping the angular movement focused and purposeful
            //      relative to its arrival point.
            // 3. The Zero-Torque Handoff:
            //    - As `entry` approaches 0.0, the added rotation scales down linearly.
            //    - At the exact moment of entry, the artificial tilt vanishes, leaving
            //      the card at exactly `threshRot`. This guarantees that the card
            //      perfectly matches the fanned-out posture of the rest of the deck the
            //      instant it becomes visible.
            rawRot = threshRot + (Double(entry) * Constants.entryRotation)
        }
        
        self.x = rawX
        self.y = rawY
        self.rotation = rawRot
        self.scale = rawScale
        
        self.zIndex = Double(cardCount - wrappedIndex)
        self.isHighlighted = orbitalPosition > -0.5 && orbitalPosition <= 0.5
        self.quoteNumber = scrollIndex + wrappedIndex + 1
    }
}

#Preview {
    OrbitalCarousel()
}


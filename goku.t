# Fahadbin Alam
# FMA52

var state, img, statelab, actionlab, tim, buf

# 0 BASE
# 1 HUNGRY
# 2 TRAINING
# 3 SLEEPY
# 4 SSJ
# 5 FUSED

fun update_state_label() {
    i2s(.buf, .state)
    setlabel(.statelab, .buf)
}

fun restart_timeout(ms) {
    if (.tim != 0) {
        stoptimer(.tim)
    }
    tim : timer(.ms, "timeout_event")
}


fun timeout_event() {

    if (.state == 0) {
        state : 1
        setimg(.img, "goku_hungry.png")
        setlabel(.actionlab, "Timeout: Goku got hungry")
        update_state_label()
        restart_timeout(6000)
    }
    else if (.state == 1) {
        state : 3
        setimg(.img, "goku_sleepy.png")
        setlabel(.actionlab, "Timeout: Hungry made him sleepy")
        update_state_label()
        restart_timeout(6000)
    }
    else if (.state == 3) {
        state : 0
        setimg(.img, "goku_base.png")
        setlabel(.actionlab, "Timeout: Rested and normal")
        update_state_label()
        restart_timeout(7000)
    }
    else if (.state == 2) {
        state : 1
        setimg(.img, "goku_hungry.png")
        setlabel(.actionlab, "Timeout: Training made him hungry")
        update_state_label()
        restart_timeout(6000)
    }
    else if (.state == 4) {
        state : 3
        setimg(.img, "goku_sleepy.png")
        setlabel(.actionlab, "Timeout: SSJ drained him")
        update_state_label()
        restart_timeout(6000)
    }
    else if (.state == 5) {
        state : 3
        setimg(.img, "goku_sleepy.png")
        setlabel(.actionlab, "Timeout: Fusion ended")
        update_state_label()
        restart_timeout(6000)
    }
}


fun do_eat() {
    if (.state == 1) {
        state : 0
        setimg(.img, "goku_hungry.png")
        setlabel(.actionlab, "Eat: Goku is hungry")
    }
    else {
	state : 0
	setimg(.img,"goku_base.png")
        setlabel(.actionlab, "Eat: Goku is full")
    }
    update_state_label()
    restart_timeout(7000)
}

fun do_train() {
    if (.state == 1) {
        setlabel(.actionlab, "Train: Feed me first")
    }
    else if (.state == 2) {
        state : 4
        setimg(.img, "goku_ssj.png")
        setlabel(.actionlab, "Train: Super Saiyan")
    }
    else {
        state : 2
        setimg(.img, "goku_training.png")
        setlabel(.actionlab, "Train: Getting stronger")
    }
    update_state_label()
    restart_timeout(6000)
}

fun do_nap() {
    state : 3
    setimg(.img, "goku_sleepy.png")
    setlabel(.actionlab, "Nap: Sleeping")
    update_state_label()
    restart_timeout(7000)
}

fun do_explore() {
    if (.state == 3) {
        setlabel(.actionlab, "Explore: He is sleeping")
    }
    else {
        state : 0
        setimg(.img, "goku_explore.png")
        setlabel(.actionlab, "Explore: Searching Dragon Balls")
    }
    update_state_label()
    restart_timeout(7000)
}

fun do_fuse() {
    if (.state == 4) {
        state : 5
        setimg(.img, "goku_fused.png")
        setlabel(.actionlab, "Fuse: Fusion success")
    }
    else {
        setlabel(.actionlab, "Fuse: Need Super Saiyan")
    }
    update_state_label()
    restart_timeout(6000)
}

# ---------------- INIT ----------------

fun init() {

    buf : alloc(16)
    tim : 0

    html("<center>")
    html("<h2>Virtual Goku Pet</h2>")

    html("<p>State Number: ")
    statelab : makelabel("0")
    html("</p>")

    html("<p>Status: ")
    actionlab : makelabel("Starting")
    html("</p>")

    html("<p>")
    img : makeimg()
    setimg(.img, "goku_base.png")
    html("</p>")

    html("<p>")
    button("Eat", do_eat)
    button("Train", do_train)
    button("Nap", do_nap)
    button("Explore", do_explore)
    button("Fuse", do_fuse)
    html("</p>")

    html("</center>")

    state : 0
    update_state_label()
    restart_timeout(7000)
}

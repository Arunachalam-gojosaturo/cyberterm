package com.termux.app.activities;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.TextView;

import androidx.appcompat.app.AppCompatActivity;

import com.termux.R;
import com.termux.app.TermuxActivity;

/**
 * CYBERTERM — Boot Animation Splash Screen
 * Hacker-style boot sequence with matrix rain + animated status lines
 * Built by Arunachalam (gojosaturo)
 */
public class SplashActivity extends AppCompatActivity {

    private TextView tvLogo, tvTitle, tvSubtitle, tvStatus, tvProgress;
    private final Handler handler = new Handler(Looper.getMainLooper());

    // Boot sequence messages
    private final String[] BOOT_MESSAGES = {
        "[  OK  ] Initializing kernel modules...",
        "[  OK  ] Mounting /data/local/tmp...",
        "[  OK  ] Starting shell daemon (zsh)...",
        "[  OK  ] Loading crypto subsystem...",
        "[  OK  ] Initializing network stack...",
        "[  OK  ] Checking root privileges...",
        "[  OK  ] uid=0(root) confirmed.",
        "[  OK  ] Loading CYBERTERM v1.0...",
        "[  OK  ] All systems operational.",
        "[  >>  ] Launching terminal...",
    };

    private int bootStep = 0;
    private int progress = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        // Full screen immersive
        getWindow().setStatusBarColor(0xFF000D0A);
        getWindow().setNavigationBarColor(0xFF000D0A);

        setContentView(R.layout.activity_splash);

        tvLogo     = findViewById(R.id.splash_logo);
        tvTitle    = findViewById(R.id.splash_title);
        tvSubtitle = findViewById(R.id.splash_subtitle);
        tvStatus   = findViewById(R.id.splash_status);
        tvProgress = findViewById(R.id.splash_progress);

        startBootSequence();
    }

    private void startBootSequence() {
        // Phase 1 — Fade in logo (0ms)
        handler.postDelayed(() -> fadeIn(tvLogo, 600), 200);

        // Phase 2 — Fade in title (800ms)
        handler.postDelayed(() -> fadeIn(tvTitle, 500), 800);

        // Phase 3 — Fade in subtitle (1300ms)
        handler.postDelayed(() -> fadeIn(tvSubtitle, 400), 1300);

        // Phase 4 — Start boot messages (1700ms)
        handler.postDelayed(this::runBootMessages, 1700);
    }

    private void runBootMessages() {
        if (bootStep >= BOOT_MESSAGES.length) {
            // All done — launch terminal
            handler.postDelayed(this::launchTerminal, 400);
            return;
        }

        tvStatus.setText(BOOT_MESSAGES[bootStep]);
        bootStep++;

        // Update progress bar
        progress = (bootStep * 100) / BOOT_MESSAGES.length;
        updateProgressBar(progress);

        // Schedule next message
        int delay = bootStep == BOOT_MESSAGES.length ? 600 : 220;
        handler.postDelayed(this::runBootMessages, delay);
    }

    private void updateProgressBar(int pct) {
        int filled  = (pct * 20) / 100;
        int empty   = 20 - filled;
        StringBuilder bar = new StringBuilder("[");
        for (int i = 0; i < filled; i++) bar.append("█");
        for (int i = 0; i < empty;  i++) bar.append("░");
        bar.append("] ").append(pct).append("%");
        tvProgress.setText(bar.toString());
    }

    private void fadeIn(TextView view, int duration) {
        ObjectAnimator anim = ObjectAnimator.ofFloat(view, "alpha", 0f, 1f);
        anim.setDuration(duration);
        anim.setInterpolator(new AccelerateDecelerateInterpolator());
        anim.start();
    }

    private void launchTerminal() {
        // Fade out entire view
        findViewById(android.R.id.content)
            .animate()
            .alpha(0f)
            .setDuration(400)
            .setListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animation) {
                    Intent intent = new Intent(SplashActivity.this, TermuxActivity.class);
                    startActivity(intent);
                    overridePendingTransition(android.R.anim.fade_in, android.R.anim.fade_out);
                    finish();
                }
            });
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        handler.removeCallbacksAndMessages(null);
    }
}

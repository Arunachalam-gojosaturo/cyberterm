package com.termux.app.activities;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.View;

import java.util.Random;

/**
 * CYBERTERM — Matrix Rain Boot Animation
 * Built by Arunachalam (gojosaturo)
 */
public class MatrixRainView extends View {

    private static final int FONT_SIZE = 28;
    private static final int FRAME_DELAY = 60; // ms

    private final Paint paintBright = new Paint();
    private final Paint paintMid    = new Paint();
    private final Paint paintDim    = new Paint();
    private final Paint paintFade   = new Paint();

    private final Random random = new Random();
    private final Handler handler = new Handler(Looper.getMainLooper());

    private int   cols;
    private int[] drops;
    private float[] speedMult;

    private static final char[] CHARS = {
        '0','1','ア','イ','ウ','エ','オ','カ','キ','ク','ケ','コ',
        'サ','シ','ス','セ','ソ','タ','チ','ツ','テ','ト','ナ','ニ',
        'A','B','C','D','E','F','G','H','I','J','K','L','M',
        'N','O','P','Q','R','S','T','U','V','W','X','Y','Z',
        '#','@','!','$','%','^','&','*','<','>','~','?','/'
    };

    public MatrixRainView(Context ctx) { super(ctx); init(); }
    public MatrixRainView(Context ctx, AttributeSet attrs) { super(ctx, attrs); init(); }

    private void init() {
        paintBright.setColor(0xFFCCFFDD);
        paintBright.setTextSize(FONT_SIZE);
        paintBright.setTypeface(android.graphics.Typeface.MONOSPACE);
        paintBright.setAntiAlias(true);

        paintMid.setColor(0xFF00FF88);
        paintMid.setTextSize(FONT_SIZE);
        paintMid.setTypeface(android.graphics.Typeface.MONOSPACE);
        paintMid.setAntiAlias(true);

        paintDim.setColor(0xFF005533);
        paintDim.setTextSize(FONT_SIZE);
        paintDim.setTypeface(android.graphics.Typeface.MONOSPACE);
        paintDim.setAntiAlias(true);

        paintFade.setColor(0x2200FF88);
        paintFade.setTextSize(FONT_SIZE);
        paintFade.setTypeface(android.graphics.Typeface.MONOSPACE);
        paintFade.setAntiAlias(true);
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        super.onSizeChanged(w, h, oldW, oldH);
        cols      = w / FONT_SIZE + 1;
        drops     = new int[cols];
        speedMult = new float[cols];
        for (int i = 0; i < cols; i++) {
            drops[i]     = random.nextInt(getHeight() / FONT_SIZE);
            speedMult[i] = 0.5f + random.nextFloat() * 1.5f;
        }
        startAnimation();
    }

    private final Runnable frameRunnable = new Runnable() {
        @Override
        public void run() {
            invalidate();
            handler.postDelayed(this, FRAME_DELAY);
        }
    };

    private void startAnimation() {
        handler.post(frameRunnable);
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        handler.removeCallbacks(frameRunnable);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);

        // Semi-transparent fade overlay
        canvas.drawColor(0xCC000D0A);

        int rows = getHeight() / FONT_SIZE + 1;

        for (int col = 0; col < cols; col++) {
            int drop = drops[col];

            // Draw trail
            for (int trail = 1; trail <= 8; trail++) {
                int row = drop - trail;
                if (row < 0 || row >= rows) continue;
                char c    = CHARS[random.nextInt(CHARS.length)];
                float x   = col * FONT_SIZE;
                float y   = row * FONT_SIZE;
                // Fade trail by distance
                if (trail == 1)      canvas.drawText(String.valueOf(c), x, y, paintBright);
                else if (trail <= 3) canvas.drawText(String.valueOf(c), x, y, paintMid);
                else if (trail <= 5) canvas.drawText(String.valueOf(c), x, y, paintDim);
                else                 canvas.drawText(String.valueOf(c), x, y, paintFade);
            }

            // Head character (brightest)
            char head = CHARS[random.nextInt(CHARS.length)];
            canvas.drawText(String.valueOf(head),
                col * FONT_SIZE, drop * FONT_SIZE, paintBright);

            // Advance drop
            if (drop * FONT_SIZE > getHeight() && random.nextFloat() > 0.975f) {
                drops[col] = 0;
            } else {
                drops[col] += speedMult[col] > 1.0f ? 1 : 0;
                if (random.nextFloat() > 0.98f) drops[col]++;
            }
        }
    }
}

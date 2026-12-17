`timescale 1ns / 1ps

module tb_pwm_channel_gate;
    reg S1, S0, PWM_IN;
    wire PWM_LED, PWM_BUZZER, PWM_SERVO;

    pwm_channel_gate uut (
        .S1(S1), .S0(S0), .PWM_IN(PWM_IN),
        .PWM_LED(PWM_LED), .PWM_BUZZER(PWM_BUZZER), .PWM_SERVO(PWM_SERVO)
    );

    // Pulsa PWM_IN periode 20 ns (duty cycle 50%)
    initial begin
        PWM_IN = 0;
        forever #10 PWM_IN = ~PWM_IN;
    end

    // Urutan selektor channel tiap 200 ns
    initial begin
        S1 = 0; S0 = 0; #200; // 0-200 ns: LED aktif
        S1 = 0; S0 = 1; #200; // 200-400 ns: Buzzer aktif
        S1 = 1; S0 = 0; #200; // 400-600 ns: Servo aktif
        S1 = 1; S0 = 1; #200; // 600-800 ns: Semua mati (Idle)
        S1 = 0; S0 = 0; #200; // 800-1000 ns: Kembali ke LED
        $stop;
    end
endmodule

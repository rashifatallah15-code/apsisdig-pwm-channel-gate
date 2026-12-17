module pwm_channel_gate (
    input  wire S1,
    input  wire S0,
    input  wire PWM_IN,
    output wire PWM_LED,
    output wire PWM_BUZZER,
    output wire PWM_SERVO
);
    assign PWM_LED    = (~S1) & (~S0) & PWM_IN;
    assign PWM_BUZZER = (~S1) & ( S0) & PWM_IN;
    assign PWM_SERVO  = ( S1) & (~S0) & PWM_IN;
endmodule

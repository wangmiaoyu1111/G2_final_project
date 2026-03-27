// --- 参数设置 ---
$fn = 20;               // 圆滑度
body_length = 200;      // 身体节数（决定长度）
segment_radius = 8;     // 身体基础粗细
scale_factor = 1.5;     // 整体放大倍数

module chinese_dragon() {
    scale([scale_factor, scale_factor, scale_factor]) {
        
        // 1. 蜿蜒的身躯
        // 使用正弦函数计算 X, Y, Z 的偏移，确保连贯性
        for (i = [0 : body_length]) {
            // 计算当前节的位置
            // x 轴线性延伸
            float_x = i * 2.5; 
            // y 轴实现 S 型摆动
            float_y = 25 * sin(i * 10); 
            // z 轴实现上下起伏
            float_z = 15 * cos(i * 5);
            
            // 身体渐变：中间粗，尾部细
            current_size = segment_radius * (1 - i/body_length * 0.8);
            
            translate([float_x, float_y, float_z])
            sphere(r = current_size);
            
            // 添加背部的鬃毛/脊刺（简单的装饰）
            translate([float_x, float_y, float_z + current_size])
            cylinder(r1 = current_size/2, r2 = 0, h = current_size * 1.5);
        }

        // 2. 龙头 (位于身体起始端)
        translate([0, 0, 15]) { // 15 是 cos(0)*15 的高度
            // 主头部
            cube([25, 18, 15], center = true);
            
            // 龙角
            for(side = [-1, 1]) {
                translate([0, side * 6, 8])
                rotate([0, -45, side * 20])
                cylinder(r = 2, h = 20);
            }
            
            // 龙须
            for(side = [-1, 1]) {
                translate([12, side * 8, -2])
                rotate([0, 40, side * 30])
                cylinder(r = 1, h = 30);
            }
            
            // 眼睛
            color("black") {
                translate([8, 6, 5]) sphere(3);
                translate([8, -6, 5]) sphere(3);
            }
            
            // 嘴巴（稍微张开）
            translate([10, 0, -5])
            cube([15, 14, 5], center = true);
        }
        
        // 3. 龙爪 (分布在身体前中段)
        leg_positions = [20, 60, 100, 140];
        for (p = leg_positions) {
            assign_y = 25 * sin(p * 10);
            assign_z = 15 * cos(p * 5);
            
            for (side = [-1, 1]) {
                translate([p * 2.5, assign_y + (side * 10), assign_z - 5])
                rotate([0, 90, 0])
                cylinder(r = 3, h = 15); // 简单的爪子示意
            }
        }
    }
}

// 渲染龙
color("Goldenrod") chinese_dragon();
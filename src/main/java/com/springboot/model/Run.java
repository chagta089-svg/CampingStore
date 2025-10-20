package com.springboot.model;


import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;

import org.springframework.boot.SpringApplication;
import org.springframework.context.ApplicationContext;

import com.springboot.SpringBootApplicationMain;
import com.springboot.repository.*;

public class Run {
    public static void main(String[] args) {
        ApplicationContext context = SpringApplication.run(SpringBootApplicationMain.class, args);

        // ดึง Repository ทั้งหมดมาใช้งาน
        UserRepository userRepo = context.getBean(UserRepository.class);
        ProductTypeRepository productTypeRepo = context.getBean(ProductTypeRepository.class);
        ProductRepository productRepo = context.getBean(ProductRepository.class);
        StockRepository stockRepo = context.getBean(StockRepository.class);
        OrderRepository orderRepo = context.getBean(OrderRepository.class);
        OrderDetailRepository orderDetailRepo = context.getBean(OrderDetailRepository.class);
        ReportRepository reportRepo = context.getBean(ReportRepository.class);
        ReviewRepository reviewRepo = context.getBean(ReviewRepository.class);

        // ========== USER ==========
        // เพิ่ม user คนที่ 5 เพื่อให้ข้อมูลตรงกับ SQL
        User u1 = new User("user01", "1234", "สมชาย ใจดี", "123 ถนนแคมป์ กรุงเทพ", "user001@email.com", "user", "0812345678");
        User u2 = new User("admin01", "1234", "admin ผู้ดูแล", "456 สำนักงาน central", "admin@camping.com", "admin", "0898765432");
        User u3 = new User("user002", "1234", "สุนิตา แซ่ลิ้ม", "789 หมู่บ้าน nature เขตบางบัว", "user002@email.com", "user", "0823456789");
        User u4 = new User("user003", "1234", "ธีรภัทร ตั้งใจ", "321 camping resort เชียงใหม่", "user003@email.com", "user", "0834567890");
        User u5 = new User("chagta02", "1234", "สมพร ผ่านมา", "111 anywhere road", "user004@email.com", "user", "0845678901");

        userRepo.saveAll(Arrays.asList(u1, u2, u3, u4, u5));
        List<User> users = userRepo.findAll(); // ดึง user ทั้งหมดมาใช้

        // ========== PRODUCT TYPE ==========
        ProductType t1 = new ProductType( "เต็นท์");
        ProductType t2 = new ProductType( "ถุงนอน");
        ProductType t3 = new ProductType("อุปกรณ์ทำอาหาร");
        ProductType t4 = new ProductType( "ไฟแคมป์และแสงสว่าง");
        ProductType t5 = new ProductType( "เฟอร์นิเจอร์แคมป์");
        ProductType t6 = new ProductType( "เครื่องใช้ส่วนตัว");
        ProductType t7 = new ProductType( "กระเป๋าและอุปกรณ์จัดเก็บ");
        ProductType t8 = new ProductType("อุปกรณ์ปฐมพยาบาลและความปลอดภัย");
        ProductType t9 = new ProductType( "มีดและเครื่องมืออเนกประสงค์");
        ProductType t10 = new ProductType( "เสื้อผ้าและรองเท้าเดินป่า");
        ProductType t11 = new ProductType( "อุปกรณ์นำทางและอิเล็กทรอนิกส์");
        ProductType t12 = new ProductType( "อุปกรณ์ทำความสะอาดและสุขอนามัย");
        ProductType t13 = new ProductType( "อุปกรณ์เสริมและเบ็ดเตล็ด");

        productTypeRepo.saveAll(Arrays.asList(t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13));
        
        // ========== PRODUCT ==========
        Product p1 = new Product( "เต็นท์โดม 4 คน", 2500.00, "เต็นท์โดมขนาด 4 คน กันน้ำได้ ระบายอากาศดี", t1);
        Product p2 = new Product( "เต็นท์ฟามิลี 6 คน", 4500.00, "เต็นท์ครอบครัวขนาด 6 คน พื้น PVC", t1);
        Product p3 = new Product( "เต็นท์อัลตราไลท์ 2 คน", 1800.00, "เต็นท์น้ำหนักเบา พกพาสะดวก", t1);
        Product p4 = new Product( "ถุงนุ่นกันหนาว 5°C", 1200.00, "ถุงนุ่นทนอุณหภูมิได้ถึง 5°C", t2);
        Product p5 = new Product( "ถุงนุ่นซัมเมอร์ 15°C", 800.00, "ถุงนุ่นสำหรับอากาศร้อน ระบายอากาศดี", t2);
        Product p6 = new Product( "ถุงนุ่นสุดกันหนาว -10°C", 3200.00, "ถุงนุ่นสำหรับภูเขาสูง กันหนาวได้ดี", t2);
        Product p7 = new Product( "เตาแก๊สพกพา", 650.00, "เตาแก๊สขนาดเล็ก พกพาสะดวก", t3);
        Product p8 = new Product( "เซตหม้อแคมป์ 3 ชิ้น", 890.00, "เซตหม้ออลูมิเนียม 3 ชิ้น พร้อมที่จับ", t3);
        Product p9 = new Product( "กระติกน้ำสแตนเลส 1L", 450.00, "กระติกน้ำเก็บอุณหภูมิได้ 24 ชม.", t3);
        Product p10 = new Product( "ชุดช้อนส้อมไทเทเนียม", 350.00, "น้ำหนักเบา ทนทาน ไม่เป็นสนิม", t3);
        Product p11 = new Product( "ที่กรองกาแฟแบบพกพา", 280.00, "สำหรับดริปกาแฟสดระหว่างตั้งแคมป์", t3);
        Product p12 = new Product( "ไฟแคมป์ LED 300LM", 350.00, "ไฟแคมป์ LED สว่าง 300 ลูเมน", t4);
        Product p13 = new Product( "โคมไฟตั้งพื้น", 550.00, "โคมไฟตั้งพื้นปรับความสูงได้", t4);
        Product p14 = new Product("ไฟหน้าผาก rechargeable", 290.00, "ไฟหน้าผากแบบชาร์จแบตเตอรี่", t4);
        Product p15 = new Product( "เก้าอี้แคมป์พับได้", 320.00, "เก้าอี้ผ้าพับได้ น้ำหนักเบา", t5);
        Product p16 = new Product("โต๊ะพกพา", 480.00, "โต๊ะขนาดเล็กพกพาสะดวก", t5);
        Product p17 = new Product("เตียงลม", 780.00, "เตียงลมแบบปั๊มไฟฟ้า", t5);
        Product p18 = new Product( "ชุดปิกนิก", 680.00, "ชุดปิกนิกพร้อมจาน ช้อน ส้อม", t6);
        Product p19 = new Product( "ที่กันฝน", 220.00, "ที่กันฝนแบบสวมใส่ง่าย", t6);
        Product p20 = new Product( "กระเป๋าเป้เดินป่า 55L", 2800.00, "กระเป๋าเป้ขนาดใหญ่สำหรับเดินทางหลายวัน มีโครงเหล็กเสริม", t7);
        Product p21 = new Product( "กระเป๋าคาดเอวกันน้ำ", 450.00, "สำหรับใส่ของสำคัญและโทรศัพท์มือถือ", t7);
        Product p22 = new Product( "ถุงกันน้ำ Dry Bag 10L", 300.00, "ป้องกันสัมภาระเปียกชื้นได้อย่างดีเยี่ยม", t7);
        Product p23 = new Product( "กระเป๋าจัดระเบียบของใช้", 250.00, "แบ่งช่องสำหรับใส่ของใช้ส่วนตัวให้เป็นระเบียบ", t7);
        Product p24 = new Product( "ชุดปฐมพยาบาลฉบับสมบูรณ์", 750.00, "ชุดใหญ่ ครบครันสำหรับกลุ่มเดินทาง", t8);
        Product p25 = new Product( "นกหวีดฉุกเฉิน", 120.00, "นกหวีดเสียงดังพิเศษสำหรับส่งสัญญาณ", t8);
        Product p26 = new Product( "ผ้าห่มฉุกเฉิน", 150.00, "เก็บความร้อนในร่างกาย ป้องกันภาวะตัวเย็น", t8);
        Product p27 = new Product( "เจลล้างมือแอลกอฮอล์พกพา", 80.00, "ขนาด 50ml สำหรับทำความสะอาดมือ", t8);
        Product p28 = new Product( "มีดพับอเนกประสงค์ 11-in-1", 680.00, "มีดพับพร้อมเครื่องมือหลากหลาย เช่น ที่เปิดกระป๋อง, ไขควง", t9);
        Product p29 = new Product( "ขวานเล็กสำหรับแคมป์ปิ้ง", 550.00, "ขวานขนาดกะทัดรัดพร้อมปลอกหนัง", t9);
        Product p30 = new Product( "พลั่วสนามพับได้", 420.00, "ใช้ขุดดิน ทำร่องน้ำรอบเต็นท์", t9);
        Product p31 = new Product( "เสื้อแจ็คเก็ตกันฝนกันลม", 1800.00, "ผ้า GORE-TEX ระบายอากาศได้ดี", t10);
        Product p32 = new Product( "กางเกงเดินป่าขายาว", 1200.00, "ผ้าแห้งไว ยืดหยุ่น คล่องตัว", t10);
        Product p33 = new Product( "รองเท้าเดินป่ากันน้ำ", 2900.00, "พื้นยึดเกาะดีเยี่ยม กันน้ำเข้า", t10);
        Product p34 = new Product( "หมวกปีกกว้างกันแดด", 380.00, "ผ้าแห้งไว ป้องกันรังสี UV", t10);
        Product p35 = new Product( "กาต้มน้ำอลูมิเนียม 1.5L", 380.00, "น้ำหนักเบา ใช้กับเตาแก๊สพกพาได้ดี", t3);
        Product p36 = new Product( "เปลญวนพร้อมเชือก", 650.00, "เปลผ้าไนลอน รับน้ำหนักได้ 150 kg", t5);
        Product p37 = new Product( "เปลญวนพร้อมมุ้งกันยุง", 950.00, "นอนสบาย ป้องกันยุงและแมลง", t5);
        Product p38 = new Product( "พาวเวอร์แบงค์โซลาร์เซลล์ 20000mAh", 1450.00, "ชาร์จไฟด้วยพลังงานแสงอาทิตย์ได้ มี 2 พอร์ต USB", t11);
        Product p39 = new Product( "วิทยุสื่อสาร Walkie-Talkie (คู่)", 1800.00, "ระยะสัญญาณ 5 กม. ในที่โล่ง เหมาะสำหรับกลุ่มใหญ่", t11);
        Product p40 = new Product( "ลำโพงบลูทูธกันน้ำ", 990.00, "ขนาดพกพา เสียงดี แบตเตอรี่ใช้งานได้ 8 ชม.", t11);
        Product p41 = new Product( "สุขาเคลื่อนที่แบบพกพา", 850.00, "ใช้งานสะดวก ทำความสะอาดง่าย", t12);
        Product p42 = new Product( "ถุงอาบน้ำพลังงานแสงอาทิตย์ 20L", 450.00, "ทำน้ำอุ่นสำหรับอาบน้ำด้วยพลังงานแสงอาทิตย์", t12);
        Product p43 = new Product( "สบู่แชมพูแบบแผ่น", 150.00, "ใช้งานง่าย พกพาสะดวก ไม่หกเลอะเทอะ", t12);
        Product p44 = new Product( "ไม้เท้าเดินป่า (คู่)", 750.00, "ปรับระดับได้ ช่วยพยุงตัวและลดแรงกระแทก", t13);
        Product p45 = new Product( "เสื่อปูพื้นเต็นท์ (Groundsheet)", 480.00, "ขนาด 3x3 เมตร ป้องกันความชื้นและของมีคม", t13);
        Product p46 = new Product( "เชือกพาราคอร์ด 30 เมตร", 220.00, "เชือกอเนกประสงค์ แข็งแรงทนทาน", t13);
        Product p47 = new Product( "ถุงเท้าเดินป่าขนแกะ (คู่)", 320.00, "หนานุ่ม ลดการเสียดสี ระบายอากาศดี", t10);

        productRepo.saveAll(Arrays.asList(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47));
        List<Product> products = productRepo.findAll(); // ดึง product ทั้งหมดมาใช้

        // ========== STOCK ==========
        stockRepo.saveAll(Arrays.asList(
            new Stock( products.get(0), 15), new Stock( products.get(1), 8), new Stock( products.get(2), 12),
            new Stock( products.get(3), 20), new Stock( products.get(4), 25), new Stock( products.get(5), 10),
            new Stock( products.get(6), 30), new Stock( products.get(7), 18), new Stock( products.get(8), 22),
            new Stock( products.get(9), 35), new Stock( products.get(10), 15), new Stock( products.get(11), 28),
            new Stock( products.get(12), 40), new Stock( products.get(13), 20), new Stock( products.get(14), 12),
            new Stock( products.get(15), 25), new Stock( products.get(16), 30), new Stock( products.get(17), 15),
            new Stock( products.get(18), 30), new Stock( products.get(19), 50), new Stock( products.get(20), 25),
            new Stock( products.get(21), 60), new Stock( products.get(22), 40), new Stock( products.get(23), 22),
            new Stock( products.get(24), 18), new Stock( products.get(25), 20), new Stock( products.get(26), 35),
            new Stock( products.get(27), 45), new Stock( products.get(28), 28), new Stock( products.get(29), 40),
            new Stock( products.get(30), 55), new Stock( products.get(31), 25), new Stock( products.get(32), 60),
            new Stock( products.get(33), 100), new Stock( products.get(34), 30), new Stock( products.get(35), 20),
            new Stock( products.get(36), 50), new Stock( products.get(37), 25), new Stock( products.get(38), 15),
            new Stock( products.get(39), 40), new Stock( products.get(40), 20), new Stock( products.get(41), 35),
            new Stock( products.get(42), 80), new Stock( products.get(43), 30), new Stock( products.get(44), 50),
            new Stock( products.get(45), 100), new Stock( products.get(46), 75)
        ));

        	
        // ========== ORDERS ==========
        Order o1 = new Order(users.get(0), LocalDateTime.of(2024, 1, 15, 10, 30, 0), 3450.00);
        Order o2 = new Order(users.get(2), LocalDateTime.of(2024, 1, 16, 14, 20, 0), 1570.00);
        Order o3 = new Order(users.get(0), LocalDateTime.of(2024, 1, 17, 9, 15, 0), 890.00);
        Order o4 = new Order(users.get(1), LocalDateTime.of(2024, 3, 5, 9, 30, 0), 3100.00);
        Order o5 = new Order(users.get(2), LocalDateTime.of(2024, 3, 10, 11, 25, 0), 1450.00);
        Order o6 = new Order(users.get(0), LocalDateTime.of(2024, 3, 12, 15, 0, 0), 3180.00);
        Order o7 = new Order(users.get(3), LocalDateTime.of(2024, 3, 18, 19, 50, 0), 870.00);
        Order o8 = new Order(users.get(4), LocalDateTime.of(2024, 4, 2, 14, 10, 0), 1230.00);
        Order o9 = new Order(users.get(1), LocalDateTime.of(2024, 4, 5, 16, 30, 0), 3280.00);
        Order o10 = new Order(users.get(3), LocalDateTime.of(2024, 4, 11, 8, 0, 0), 1130.00);
        Order o11 = new Order(users.get(0), LocalDateTime.of(2024, 4, 15, 21, 0, 0), 350.00);
        Order o12 = new Order(users.get(2), LocalDateTime.of(2024, 5, 10, 10, 20, 0), 2790.00);
        Order o13 = new Order(users.get(0), LocalDateTime.of(2024, 5, 15, 12, 0, 0), 1000.00);
        Order o14 = new Order(users.get(4), LocalDateTime.of(2024, 5, 20, 18, 45, 0), 2020.00);
        Order o15 = new Order(users.get(1), LocalDateTime.of(2024, 6, 1, 9, 0, 0), 1700.00);
        Order o16 = new Order(users.get(3), LocalDateTime.of(2024, 6, 5, 22, 15, 0), 870.00);
        orderRepo.saveAll(Arrays.asList(o1, o2, o3, o4, o5, o6, o7, o8, o9, o10, o11, o12, o13, o14, o15, o16));

        
        // ========== ORDER DETAILS ==========
        orderDetailRepo.saveAll(Arrays.asList(
            // Order 1
            new OrderDetail(o1, products.get(0), 1, 2500.00, 2500.00),
            new OrderDetail(o1, products.get(12), 2, 320.00, 640.00),
            new OrderDetail(o1, products.get(6), 1, 650.00, 650.00),
            // Order 2
            new OrderDetail(o2, products.get(3), 1, 1200.00, 1200.00),
            new OrderDetail(o2, products.get(9), 1, 350.00, 350.00),
            // Order 3
            new OrderDetail(o3, products.get(7), 1, 890.00, 890.00),
            // Order 4
            new OrderDetail(o4, products.get(1), 1, 4500.00, 4500.00),
            new OrderDetail(o4, products.get(14), 2, 780.00, 1560.00),
            // Order 5
            new OrderDetail(o5, products.get(17), 1, 2800.00, 2800.00),
            new OrderDetail(o5, products.get(19), 1, 300.00, 300.00),
            // Order 6
            new OrderDetail(o6, products.get(25), 1, 1800.00, 1800.00),
            new OrderDetail(o6, products.get(26), 1, 1200.00, 1200.00),
            new OrderDetail(o6, products.get(21), 1, 120.00, 120.00),
            // Order 7
            new OrderDetail(o7, products.get(13), 1, 480.00, 480.00),
            new OrderDetail(o7, products.get(12), 2, 320.00, 640.00),
            // Order 8
            new OrderDetail(o8, products.get(31), 1, 950.00, 950.00),
            new OrderDetail(o8, products.get(30), 1, 280.00, 280.00),
            // Order 9
            new OrderDetail(o9, products.get(35), 1, 2900.00, 2900.00),
            new OrderDetail(o9, products.get(36), 1, 380.00, 380.00),
            // Order 10
            new OrderDetail(o10, products.get(7), 1, 890.00, 890.00),
            new OrderDetail(o10, products.get(32), 3, 80.00, 240.00),
            // Order 11
            new OrderDetail(o11, products.get(29), 1, 350.00, 350.00),
             // Order 12
            new OrderDetail(o12, products.get(38), 1, 1800.00, 1800.00),
            new OrderDetail(o12, products.get(39), 1, 990.00, 990.00),
            // Order 13
            new OrderDetail(o13, products.get(44), 2, 480.00, 960.00),
            new OrderDetail(o13, products.get(21), 2, 120.00, 240.00),
            // Order 14
            new OrderDetail(o14, products.get(43), 2, 750.00, 1500.00),
            new OrderDetail(o14, products.get(46), 2, 320.00, 640.00),
            // Order 15
            new OrderDetail(o15, products.get(40), 1, 850.00, 850.00),
            new OrderDetail(o15, products.get(41), 1, 450.00, 450.00),
            new OrderDetail(o15, products.get(42), 3, 150.00, 450.00),
            // Order 16
            new OrderDetail(o16, products.get(5), 1, 3200.00, 3200.00),
            new OrderDetail(o16, products.get(45), 1, 220.00, 220.00)
        ));

        // ========== REPORTS ==========
        reportRepo.saveAll(Arrays.asList(
            new Report(users.get(0), "สินค้าเต็นท์โดม 4 คน มีรอยขาดเล็กน้อย"),
            new Report(users.get(2), "ต้องการสอบถามเกี่ยวกับการรับประกันเตาแก๊ส"),
            new Report(users.get(1), "ไฟหน้าผาก rechargeable ชาร์จไฟไม่เข้า"),
            new Report(users.get(3), "ได้รับเก้าอี้แคมป์พับได้ สีไม่ตรงตามที่สั่ง"),
            new Report(users.get(0), "ต้องการเปลี่ยนขนาดเสื้อแจ็คเก็ตกันฝน"),
            new Report(users.get(4), "ยังไม่ได้รับสินค้าจากออเดอร์ล่าสุด"),
            new Report(users.get(2), "สินค้า \"เตียงลม\" ที่ได้รับมีรอยรั่วซึม"),
            new Report(users.get(1), "ต้องการใบกำกับภาษีเต็มรูปแบบสำหรับออเดอร์ล่าสุด"),
            new Report(users.get(3), "เว็บไซต์โหลดช้าตอนเลือกสินค้าใส่ตะกร้า"),
            new Report(users.get(0), "ทำไมค่าจัดส่งถึงแพงกว่าที่คาดไว้"),
            new Report(users.get(2), "ได้รับอีเมลยืนยันการสั่งซื้อซ้ำซ้อน"),
            new Report(users.get(4), "ต้องการยกเลิกออเดอร์ล่าสุด แต่ทำในระบบไม่ได้")
        ));

        // ========== REVIEWS ==========
        reviewRepo.saveAll(Arrays.asList(
            new Review(users.get(0), products.get(0), 5, "เต็นท์คุณภาพดี กันน้ำได้จริง ใช้ครั้งแรกก็ติดใจ"),
            new Review(users.get(0), products.get(6), 4, "เตาแก๊สใช้ดี พกพาสะดวก แต่เสียงดังนิดหน่อย"),
            new Review(users.get(2), products.get(3), 5, "ถุงนุ่นกันหนาวได้ดีมาก ไปเขาค้ออากาศ 8°C ยังอุ่น"),
            new Review(users.get(2), products.get(9), 4, "ไฟแคมป์สว่างดี แบตเตอรี่อยู่ได้นาน"),
            new Review(users.get(1), products.get(1), 5, "เต็นท์ครอบครัวดีมาก กว้างขวาง กันฝนเยี่ยม"),
            new Review(users.get(3), products.get(12), 5, "เก้าอี้นั่งสบาย พกพาสะดวก ราคาไม่แพง"),
            new Review(users.get(0), products.get(12), 4, "เก้าอี้แข็งแรงดี แต่ตอนพับเก็บต้องใช้แรงนิดหน่อย"),
            new Review(users.get(2), products.get(7), 5, "เซตหม้อแคมป์ร้อนเร็ว ทำความสะอาดง่าย"),
            new Review(users.get(4), products.get(4), 4, "ถุงนอนซัมเมอร์เหมาะกับอากาศบ้านเรามาก ไม่ร้อนเกินไป"),
            new Review(users.get(1), products.get(11), 3, "ไฟหน้าผากสว่างดี แต่สายรัดศีรษะไม่ค่อยกระชับ"),
            new Review(users.get(0), products.get(25), 5, "เสื้อแจ็คเก็ตกันฝนได้สนิทจริงๆ ทดลองใส่ลุยฝนแล้ว"),
            new Review(users.get(4), products.get(19), 5, "ถุงกันน้ำใช้งานได้ดีมากครับ ของข้างในไม่เปียกเลย"),
            new Review(users.get(3), products.get(13), 4, "โต๊ะพกพาขนาดกำลังดี แต่กางยากนิดหน่อยในครั้งแรก"),
            new Review(users.get(0), products.get(26), 5, "กางเกงเดินป่าใส่สบายและยืดหยุ่นดีมาก คล่องตัวสุดๆ"),
            new Review(users.get(1), products.get(2), 5, "เต็นท์อัลตราไลท์เบาจริงๆ เหมาะกับสายเดินป่าแบกของเอง"),
            new Review(users.get(2), products.get(23), 4, "มีดพับอเนกประสงค์คมและมีประโยชน์มาก แต่บางเครื่องมือเอาออกยาก"),
            new Review(users.get(4), products.get(31), 5, "เปลนอนสบายมาก มุ้งกันยุงได้จริง หลับสบายตลอดคืน"),
            new Review(users.get(2), products.get(17), 4, "กระเป๋าเป้ 55L จุของได้เยอะ แต่ถ้าใส่ของเต็มจะหนักมาก"),
            new Review(users.get(2), products.get(39), 5, "ลำโพงเสียงดังดีมาก กันน้ำได้จริง เอาไปวางริมน้ำตกสบายๆ"),
            new Review(users.get(0), products.get(44), 4, "เสื่อปูพื้นคุณภาพดี แต่พับเก็บแล้วยังค่อนข้างใหญ่"),
            new Review(users.get(4), products.get(43), 5, "ไม้เท้าเดินป่าช่วยได้เยอะมากเวลาเดินขึ้นเขา ลดอาการปวดเข่าได้ดี"),
            new Review(users.get(1), products.get(40), 4, "สุขาเคลื่อนที่สะดวกมากสำหรับแคมป์ที่มีผู้หญิงไปด้วย แต่ต้องหาที่ทิ้งดีๆ"),
            new Review(users.get(3), products.get(5), 5, "ถุงนอน -10°C อุ่นมาก ไปนอนดอยอินทนนท์สบายเลย"),
            new Review(users.get(2), products.get(38), 4, "วิทยุสื่อสารสัญญาณชัดเจนดี แต่แบตเตอรี่หมดเร็วกว่าที่คิด"),
            new Review(users.get(0), products.get(46), 5, "ถุงเท้าดีมาก นุ่ม ไม่เหม็นอับ"),
            new Review(users.get(4), products.get(15), 4, "ชุดปิกนิกน่ารักดี แต่จานชามเล็กไปหน่อยสำหรับผู้ใหญ่")
        ));

        System.out.println("✅ Successfully inserted:");
        System.out.println("Users: " + userRepo.count());
        System.out.println("Product Types: " + productTypeRepo.count());
        System.out.println("Products: " + productRepo.count());
        System.out.println("Stocks: " + stockRepo.count());
        System.out.println("Orders: " + orderRepo.count());
        System.out.println("Order Details: " + orderDetailRepo.count());
        System.out.println("Reports: " + reportRepo.count());
        System.out.println("Reviews: " + reviewRepo.count());
    }
}
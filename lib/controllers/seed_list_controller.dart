// controllers/seed_list_controller.dart

import 'package:get/get.dart';
import '../models/seed_model.dart';

class SeedListController extends GetxController {
  final List<String> brands = ['Green Valley', 'AgriCorp', 'Nong San Xanh'];
  // Thương hiệu đang được chọn, mặc định là 'Green Valley'
  final RxString selectedBrand = 'Green Valley'.obs;

  // Sử dụng RxList để tự động cập nhật UI khi danh sách thay đổi
  final RxList<Seed> seedList = <Seed>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Tải dữ liệu mẫu khi controller được khởi tạo
    fetchSeeds();
  }

  void changeBrand(String? newBrand) {
    if (newBrand != null) {
      selectedBrand.value = newBrand;
      // TODO: Thêm logic lọc danh sách `seedList` dựa trên `selectedBrand.value` ở đây
      // Ví dụ: fetchSeeds(brand: newBrand);
    }
  }

  void fetchSeeds() {
    var sampleSeeds = [
      Seed(
        image: 'assets/images/seed_corn.png',
        title: 'Hạt giống ngô AgriCorp',
        description: 'Hạt giống năng suất cao cho sự phát triển tối ưu',
        price: '5.000 vnd',
        isSponsored: true,
        originalPrice: '10.000 vnd',
        safetyInfo: 'Luôn đeo đồ bảo hộ khi sử dụng. Tránh tiếp xúc với da và mắt. Để xa tầm tay trẻ em và thú cưng. Bảo quản nơi khô ráo, thoáng mát.',
        availability: 'Có sẵn tại đại lý bạn chọn: Green Valley Supplies',
      ),
      Seed(
        image: 'assets/images/seed_soybean.png',
        title: 'Hạt giống đậu nành AgriCorp',
        description: 'Hạt giống chịu hạn cho điều kiện khắc nghiệt',
        price: '10.000 vnd',
        isSponsored: false,
        originalPrice: '12.000 vnd',
        safetyInfo: 'Rửa tay kỹ sau khi tiếp xúc. Không để gần nguồn nước uống. Bảo quản trong bao kín tránh ẩm.',
        availability: 'Có sẵn tại đại lý: Mekong Farm Supplies',
      ),
      Seed(
        image: 'assets/images/seed_corn.png',
        title: 'Hạt giống lúa mì AgriCorp',
        description: 'Hạt giống giàu protein cho vụ thu hoạch chất lượng',
        price: '15.000 vnd',
        isSponsored: false,
        originalPrice: '18.000 vnd',
        safetyInfo: 'Tránh hít bụi khi gieo. Sử dụng bao tay bảo hộ. Để nơi khô ráo, tránh ánh nắng trực tiếp.',
        availability: 'Có sẵn tại đại lý: Central Agro Co.',
      ),
      Seed(
        image: 'assets/images/seed_soybean.png',
        title: 'Hạt giống cỏ linh lăng AgriCorp',
        description: 'Hạt giống giàu dinh dưỡng dùng làm thức ăn chăn nuôi',
        price: '20.000 vnd',
        isSponsored: false,
        originalPrice: '25.000 vnd',
        safetyInfo: 'Tránh tiếp xúc trực tiếp với da. Bảo quản nơi mát mẻ, tránh độ ẩm cao.',
        availability: 'Có sẵn tại đại lý: FarmGreen Solutions',
      ),
      Seed(
        image: 'assets/images/seed_sun.png',
        title: 'Hạt giống hướng dương AgriCorp',
        description: 'Hạt giàu dầu dùng cho mục đích thương mại',
        price: '20.000 vnd',
        isSponsored: true,
        originalPrice: '30.000 vnd',
        safetyInfo: 'Không sử dụng khi hạt bị ẩm hoặc mốc. Bảo quản trong túi kín, tránh ánh sáng trực tiếp.',
        availability: 'Có sẵn tại đại lý: SunGrow Distributor',
      ),
    ];
    seedList.assignAll(sampleSeeds);
  }
}
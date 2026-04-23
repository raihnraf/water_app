import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/support/domain/entities/support_category.dart';
import 'package:water_app/features/support/domain/entities/support_ticket.dart';
import 'package:water_app/features/support/domain/repositories/support_repository.dart';

class MockSupportRepositoryImpl implements SupportRepository {
  @override
  Future<Result<List<SupportCategory>>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 400));
    try {
      return const Success([
        SupportCategory(
          id: 'billing',
          label: 'Tagihan',
          iconName: 'receipt_long',
          description: 'Cek tagihan, riwayat & metode bayar',
          gradientColors: [0xFF0066CC, 0xFF003366],
        ),
        SupportCategory(
          id: 'technical',
          label: 'Teknis',
          iconName: 'build',
          description: 'Masalah meteran, pipa & instalasi',
          gradientColors: [0xFF00BFA6, 0xFF00696B],
        ),
        SupportCategory(
          id: 'account',
          label: 'Akun',
          iconName: 'person',
          description: 'Ubah data, verifikasi & keamanan',
          gradientColors: [0xFFFFA726, 0xFFE65C00],
        ),
        SupportCategory(
          id: 'faq',
          label: 'FAQ Umum',
          iconName: 'help_center',
          description: 'Pertanyaan yang sering diajukan',
          gradientColors: [0xFF7C4DFF, 0xFF4A148C],
        ),
      ]);
    } catch (e) {
      return const Error(ServerFailure('Gagal memuat kategori'));
    }
  }

  @override
  Future<Result<List<SupportTicket>>> getTickets() async {
    await Future.delayed(const Duration(milliseconds: 600));
    try {
      return const Success([
        SupportTicket(
          id: '#TKR-8924',
          title: 'Meteran air melaporkan lonjakan tidak wajar',
          status: 'Dalam Proses',
          updatedAt: 'Diperbarui 2 jam yang lalu',
          isResolved: false,
        ),
        SupportTicket(
          id: '#TKR-8810',
          title: 'Pengaturan pembayaran otomatis gagal dengan kartu',
          status: 'Selesai',
          updatedAt: 'Ditutup 12 Okt 2023',
          isResolved: true,
        ),
      ]);
    } catch (e) {
      return const Error(ServerFailure('Gagal memuat tiket'));
    }
  }
}

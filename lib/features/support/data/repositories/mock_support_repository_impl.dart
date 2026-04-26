import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/support/domain/entities/support_category.dart';
import 'package:water_app/features/support/domain/entities/support_ticket.dart';
import 'package:water_app/features/support/domain/repositories/support_repository.dart';

class MockSupportRepositoryImpl implements SupportRepository {
  @override
  Future<Result<List<SupportCategory>>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const Success([
      SupportCategory(
        id: 'billing',
        label: 'Tagihan',
        description: 'Cek tagihan, riwayat & metode bayar',
      ),
      SupportCategory(
        id: 'technical',
        label: 'Teknis',
        description: 'Masalah meteran, pipa & instalasi',
      ),
      SupportCategory(
        id: 'account',
        label: 'Akun',
        description: 'Ubah data, verifikasi & keamanan',
      ),
      SupportCategory(
        id: 'faq',
        label: 'FAQ Umum',
        description: 'Pertanyaan yang sering diajukan',
      ),
    ]);
  }

  @override
  Future<Result<List<SupportTicket>>> getTickets() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return Success([
      SupportTicket(
        id: '#TKR-8924',
        title: 'Meteran air melaporkan lonjakan tidak wajar',
        status: SupportTicketStatus.inProgress,
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      SupportTicket(
        id: '#TKR-8810',
        title: 'Pengaturan pembayaran otomatis gagal dengan kartu',
        status: SupportTicketStatus.resolved,
        updatedAt: DateTime(2026, 10, 12),
      ),
    ]);
  }
}

import 'package:hello_vibe/core/errors/failures.dart';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/support/domain/entities/support_category.dart';
import 'package:hello_vibe/features/support/domain/entities/support_ticket.dart';
import 'package:hello_vibe/features/support/domain/repositories/support_repository.dart';

class MockSupportRepositoryImpl implements SupportRepository {
  @override
  Future<Result<List<SupportCategory>>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 400));
    try {
      return const Success([
        SupportCategory(id: 'billing', label: 'Tagihan', iconName: 'receipt_long'),
        SupportCategory(id: 'technical', label: 'Teknis', iconName: 'build'),
        SupportCategory(id: 'account', label: 'Akun', iconName: 'person'),
        SupportCategory(id: 'faq', label: 'FAQ Umum', iconName: 'help_center'),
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

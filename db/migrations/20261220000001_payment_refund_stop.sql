-- إيقاف إعادة محاولة استرداد الدفعات الزائدة بلا نهاية:
-- refund_attempts عدد محاولات الاسترداد الفاشلة من المُجدول، refund_last_error آخر سبب مختصر،
-- refund_stopped_at وقت إيقاف المحاولات (رفض نهائي من البوابة أو بلوغ الحد الأقصى)،
-- وبعدها تحتاج الدفعة مراجعة يدوية من الإدارة. يُكتب من الخادم فقط.
alter table public.payments
  add column refund_attempts integer not null default 0 check (refund_attempts >= 0),
  add column refund_last_error text
    check (refund_last_error is null or char_length(refund_last_error) <= 500),
  add column refund_stopped_at timestamptz;

# Политики бакетов документации заданы в панели до появления в коде. Блоки import забирают их
# в состояние при первом apply; после него файл можно удалить.
import {
  to = aws_s3_bucket_policy.docs["docs.joinrpg.ru"]
  id = "docs.joinrpg.ru"
}

import {
  to = aws_s3_bucket_policy.docs["docs.dev.joinrpg.ru"]
  id = "docs.dev.joinrpg.ru"
}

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

# Политики статики уже существуют. Принимаем их под управление без изменения прав.
import {
  to = aws_s3_bucket_policy.static["ab.bastilia.ru"]
  id = "ab.bastilia.ru"
}

import {
  to = aws_s3_bucket_policy.static["alisa.bastilia.ru"]
  id = "alisa.bastilia.ru"
}

import {
  to = aws_s3_bucket_policy.static["alpha.bastilia.ru"]
  id = "alpha.bastilia.ru"
}

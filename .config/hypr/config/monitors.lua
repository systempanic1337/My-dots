-- Мониторы привязаны по модели (desc:), а не по порту: имена DP-* меняются при смене драйвера

-- Основной: Acer VG272U W2
hl.monitor({
  output = "desc:Acer Technologies VG272U W2",
  mode = "2560x1440@240",
  position = "0x0",
  scale = 1.0,
})

-- Второй: MSI MAG 275QF
hl.monitor({
  output = "desc:Microstep MSI MAG 275QF",
  mode = "2560x1440@180",
  position = "2560x0",
  scale = 1.0,
})

-- Остальные мониторы
hl.monitor({
  output = "",
  mode = "preferred",
  position = "auto",
  scale = 1.0,
})

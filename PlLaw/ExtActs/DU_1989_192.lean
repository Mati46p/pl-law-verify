import PlLaw.Ext

/-! DU/1989/192: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_192
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1948/434" => .uchylony
  | "DU/1949/494" => .uchylony
  | "DU/1950/108" => .uchylony
  | "DU/1951/2" => .uchylony
  | "DU/1952/171" => .uchylony
  | "DU/1952/234" => .uchylony
  | "DU/1959/170" => .uchylony
  | "DU/1959/436" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1960/303" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1961/160" => .uchylony
  | "DU/1961/318" => .uchylony
  | "DU/1961/320" => .obowiazujacy
  | "DU/1961/42" => .uchylony
  | "DU/1961/43" => .uchylony
  | "DU/1961/55" => .uchylony
  | "DU/1962/153" => .uchylony
  | "DU/1962/173" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1963/279" => .uchylony
  | "DU/1964/51" => .uchylony
  | "DU/1966/148" => .uchylony
  | "DU/1966/150" => .uchylony
  | "DU/1968/63" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1972/342" => .uchylony
  | "DU/1972/345" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1974/280" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1974/84" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1975/106" => .uchylony
  | "DU/1975/230" => .uchylony
  | "DU/1977/164" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/113" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1982/51" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1982/58" => .uchylony
  | "DU/1983/188" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/334" => .uchylony
  | "DU/1983/35" => .uchylony
  | "DU/1984/129" => .uchylony
  | "DU/1984/181" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/25" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/304" => .uchylony
  | "DU/1984/96" => .uchylony
  | "DU/1985/141" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/17" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1986/108" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1987/127" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨43, "DU/1961/320"⟩, ⟨87, "DU/1974/141"⟩, ⟨105, "DU/1981/58"⟩, ⟨106, "DU/1982/19"⟩, ⟨125, "DU/1982/230"⟩, ⟨148, "DU/1984/268"⟩, ⟨152, "DU/1985/49"⟩, ⟨154, "DU/1985/60"⟩, ⟨157, "DU/1985/91"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1948/434"⟩, ⟨4, "DU/1949/494"⟩, ⟨5, "DU/1950/108"⟩, ⟨9, "DU/1951/2"⟩, ⟨10, "DU/1952/171"⟩, ⟨11, "DU/1952/234"⟩, ⟨18, "DU/1959/70"⟩, ⟨19, "DU/1959/170"⟩, ⟨25, "DU/1959/436"⟩, ⟨28, "DU/1960/64"⟩, ⟨32, "DU/1960/303"⟩, ⟨36, "DU/1961/42"⟩, ⟨37, "DU/1961/43"⟩, ⟨38, "DU/1961/55"⟩, ⟨39, "DU/1961/160"⟩, ⟨44, "DU/1961/318"⟩, ⟨45, "DU/1962/48"⟩, ⟨50, "DU/1962/153"⟩, ⟨51, "DU/1962/173"⟩, ⟨55, "DU/1963/279"⟩, ⟨56, "DU/1964/51"⟩, ⟨59, "DU/1966/148"⟩, ⟨64, "DU/1966/150"⟩, ⟨73, "DU/1968/63"⟩, ⟨74, "DU/1970/134"⟩, ⟨79, "DU/1970/245"⟩, ⟨80, "DU/1971/118"⟩, ⟨81, "DU/1972/342"⟩, ⟨84, "DU/1972/345"⟩, ⟨85, "DU/1974/85"⟩, ⟨86, "DU/1974/84"⟩, ⟨91, "DU/1974/230"⟩, ⟨92, "DU/1974/282"⟩, ⟨93, "DU/1974/280"⟩, ⟨94, "DU/1975/106"⟩, ⟨95, "DU/1975/105"⟩, ⟨98, "DU/1975/230"⟩, ⟨99, "DU/1977/164"⟩, ⟨100, "DU/1980/6"⟩, ⟨104, "DU/1980/111"⟩, ⟨114, "DU/1982/58"⟩, ⟨115, "DU/1982/51"⟩, ⟨116, "DU/1982/55"⟩, ⟨117, "DU/1982/113"⟩, ⟨126, "DU/1982/267"⟩, ⟨129, "DU/1983/32"⟩, ⟨130, "DU/1983/35"⟩, ⟨131, "DU/1983/188"⟩, ⟨132, "DU/1983/334"⟩, ⟨133, "DU/1984/25"⟩, ⟨134, "DU/1984/96"⟩, ⟨137, "DU/1984/129"⟩, ⟨141, "DU/1984/181"⟩, ⟨147, "DU/1984/185"⟩, ⟨149, "DU/1984/304"⟩, ⟨150, "DU/1985/15"⟩, ⟨151, "DU/1985/17"⟩, ⟨153, "DU/1985/50"⟩, ⟨158, "DU/1985/141"⟩, ⟨159, "DU/1985/170"⟩, ⟨164, "DU/1985/181"⟩, ⟨171, "DU/1986/108"⟩, ⟨176, "DU/1986/192"⟩, ⟨183, "DU/1987/127"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_192

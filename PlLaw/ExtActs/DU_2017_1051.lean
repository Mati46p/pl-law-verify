import PlLaw.Ext

/-! DU/2017/1051: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1051
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2007/999" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1415" => .uchylony
  | "DU/2020/1740" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1977" => .uchylony
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/2153" => .uchylony
  | "DU/2021/2232" => .obowiazujacy
  | "DU/2021/2345" => .uchylony
  | "DU/2021/2438" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2459" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/790" => .uchylony
  | "DU/2022/504" => .uchylony
  | "DU/2022/551" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/2438"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/1051"⟩, ⟨1, "DU/2021/2438"⟩, ⟨5, "DU/2007/999"⟩, ⟨86, "DU/2021/1162"⟩, ⟨86, "DU/2022/655"⟩, ⟨86, "DU/1974/141"⟩, ⟨115, "DU/2020/2320"⟩, ⟨115, "DU/2021/1509"⟩, ⟨115, "DU/2021/2459"⟩, ⟨115, "DU/1964/93"⟩, ⟨162, "DU/1974/141"⟩, ⟨210, "DU/2021/1559"⟩, ⟨210, "DU/2021/2232"⟩, ⟨210, "DU/2022/583"⟩, ⟨210, "DU/2022/655"⟩, ⟨210, "DU/2022/830"⟩, ⟨210, "DU/1997/152"⟩, ⟨210, "DU/2011/1039"⟩, ⟨248, "DU/2021/2447"⟩, ⟨248, "DU/1997/553"⟩, ⟨301, "DU/2009/1240"⟩, ⟨322, "DU/2021/1598"⟩, ⟨322, "DU/2021/2106"⟩, ⟨322, "DU/2017/1089"⟩, ⟨370, "DU/1998/1118"⟩, ⟨436, "DU/1974/141"⟩, ⟨465, "DU/1964/93"⟩, ⟨507, "DU/1974/141"⟩, ⟨527, "DU/2009/1240"⟩, ⟨548, "DU/2017/1089"⟩, ⟨582, "DU/2021/2120"⟩, ⟨582, "DU/2022/830"⟩, ⟨582, "DU/2001/1381"⟩, ⟨583, "DU/2001/1381"⟩, ⟨584, "DU/2001/1381"⟩, ⟨598, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2153"⟩, ⟨86, "DU/2020/1320"⟩, ⟨115, "DU/2020/1740"⟩, ⟨210, "DU/2021/790"⟩, ⟨210, "DU/2022/551"⟩, ⟨248, "DU/2021/2345"⟩, ⟨301, "DU/2021/305"⟩, ⟨322, "DU/2020/1415"⟩, ⟨370, "DU/2022/504"⟩, ⟨582, "DU/2021/1977"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1051

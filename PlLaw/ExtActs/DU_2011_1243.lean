import PlLaw.Ext

/-! DU/2011/1243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/1824" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/742" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/573" => .uchylony
  | "DU/2021/672" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1720" => .uchylony
  | "DU/2022/1733" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/504" => .uchylony
  | "DU/2022/558" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/633" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/1243"⟩, ⟨1, "DU/2022/583"⟩, ⟨2, "DU/2022/830"⟩, ⟨4, "DU/2022/583"⟩, ⟨5, "DU/2022/830"⟩, ⟨20, "DU/1999/999"⟩, ⟨30, "DU/2022/2185"⟩, ⟨30, "DU/1960/168"⟩, ⟨31, "DU/2022/1733"⟩, ⟨31, "DU/2006/1410"⟩, ⟨32, "DU/2022/655"⟩, ⟨32, "DU/2022/974"⟩, ⟨32, "DU/2022/1079"⟩, ⟨32, "DU/2022/2280"⟩, ⟨32, "DU/2011/654"⟩, ⟨48, "DU/2022/655"⟩, ⟨48, "DU/2022/1933"⟩, ⟨48, "DU/2010/1228"⟩, ⟨62, "DU/2021/1981"⟩, ⟨62, "DU/2022/558"⟩, ⟨62, "DU/2022/1700"⟩, ⟨62, "DU/2022/1812"⟩, ⟨62, "DU/1997/776"⟩, ⟨94, "DU/2022/1504"⟩, ⟨94, "DU/1998/1118"⟩, ⟨155, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1824"⟩, ⟨20, "DU/2021/672"⟩, ⟨30, "DU/2022/2000"⟩, ⟨31, "DU/2022/1720"⟩, ⟨32, "DU/2022/633"⟩, ⟨48, "DU/2019/742"⟩, ⟨62, "DU/2021/573"⟩, ⟨94, "DU/2022/504"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1243

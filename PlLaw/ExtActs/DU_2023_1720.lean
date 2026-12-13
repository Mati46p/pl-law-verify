import PlLaw.Ext

/-! DU/2023/1720: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1720
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/272" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/295" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/8" => .uchylony
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1343" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2201" => .uchylony
  | "DU/2022/2464" => .uchylony
  | "DU/2022/2542" => .uchylony
  | "DU/2022/2666" => .uchylony
  | "DU/2022/511" => .uchylony
  | "DU/2023/1003" => .obowiazujacy
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1575" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/191" => .uchylony
  | "DU/2023/21" => .uchylony
  | "DU/2023/602" => .uchylony
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1003"⟩, ⟨0, "DU/2023/1234"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2011/13"⟩, ⟨61, "DU/1984/272"⟩, ⟨65, "DU/2023/1575"⟩, ⟨65, "DU/1992/254"⟩, ⟨66, "DU/1997/602"⟩, ⟨82, "DU/2000/948"⟩, ⟨96, "DU/2001/1371"⟩, ⟨101, "DU/2002/1112"⟩, ⟨108, "DU/2023/967"⟩, ⟨108, "DU/2023/1003"⟩, ⟨108, "DU/2003/789"⟩, ⟨131, "DU/2006/61"⟩, ⟨135, "DU/2000/948"⟩, ⟨138, "DU/2006/1829"⟩, ⟨141, "DU/2022/2185"⟩, ⟨141, "DU/2023/1394"⟩, ⟨141, "DU/2017/2361"⟩, ⟨142, "DU/2019/1123"⟩, ⟨163, "DU/2019/2019"⟩, ⟨164, "DU/2023/967"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1343"⟩, ⟨0, "DU/2022/2666"⟩, ⟨61, "DU/2020/8"⟩, ⟨65, "DU/2018/295"⟩, ⟨66, "DU/2023/1047"⟩, ⟨82, "DU/2022/2542"⟩, ⟨96, "DU/2022/2201"⟩, ⟨101, "DU/2022/1235"⟩, ⟨108, "DU/2023/602"⟩, ⟨131, "DU/2023/21"⟩, ⟨138, "DU/2023/191"⟩, ⟨141, "DU/2022/511"⟩, ⟨142, "DU/2022/2464"⟩, ⟨163, "DU/2023/1605"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1720

import PlLaw.Ext

/-! DU/2020/424: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_424
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/151" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/972" => .uchylony
  | "DU/2020/2097" => .uchylony
  | "DU/2020/424" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | "DU/2021/129" => .obowiazujacy
  | "DU/2021/147" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2056" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2254" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2023/70" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2254"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2020/424"⟩, ⟨1, "DU/2022/2254"⟩, ⟨65, "DU/2022/1370"⟩, ⟨65, "DU/2020/425"⟩, ⟨76, "DU/2022/2185"⟩, ⟨76, "DU/1960/168"⟩, ⟨78, "DU/1960/168"⟩, ⟨85, "DU/1960/168"⟩, ⟨141, "DU/1991/31"⟩, ⟨142, "DU/1960/168"⟩, ⟨229, "DU/1991/31"⟩, ⟨230, "DU/1960/168"⟩, ⟨284, "DU/2001/151"⟩, ⟨355, "DU/1960/168"⟩, ⟨362, "DU/2021/129"⟩, ⟨362, "DU/2012/1512"⟩, ⟨390, "DU/2012/1512"⟩, ⟨392, "DU/2016/542"⟩, ⟨395, "DU/2012/1512"⟩, ⟨484, "DU/1960/168"⟩, ⟨504, "DU/2016/1947"⟩, ⟨524, "DU/1960/168"⟩, ⟨536, "DU/1960/168"⟩, ⟨712, "DU/1960/168"⟩, ⟨751, "DU/2022/2185"⟩, ⟨751, "DU/2013/455"⟩, ⟨752, "DU/2013/455"⟩, ⟨755, "DU/2013/455"⟩, ⟨758, "DU/2013/455"⟩, ⟨759, "DU/2013/455"⟩, ⟨760, "DU/2013/455"⟩, ⟨761, "DU/2013/455"⟩, ⟨762, "DU/2013/455"⟩, ⟨774, "DU/2013/455"⟩, ⟨793, "DU/1960/168"⟩, ⟨899, "DU/2001/1148"⟩, ⟨918, "DU/2021/129"⟩, ⟨918, "DU/2012/1512"⟩, ⟨930, "DU/2012/1512"⟩, ⟨932, "DU/2016/542"⟩, ⟨1048, "DU/2001/1148"⟩, ⟨1049, "DU/2019/2020"⟩, ⟨1056, "DU/2019/2020"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2056"⟩, ⟨65, "DU/2021/147"⟩, ⟨76, "DU/2022/2000"⟩, ⟨141, "DU/2023/70"⟩, ⟨392, "DU/2022/1854"⟩, ⟨504, "DU/2022/813"⟩, ⟨751, "DU/2020/2097"⟩, ⟨899, "DU/2022/1124"⟩, ⟨973, "DU/1997/117"⟩, ⟨1049, "DU/2019/972"⟩, ⟨1049, "DU/2004/94"⟩, ⟨1056, "DU/2019/972"⟩, ⟨1056, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_424

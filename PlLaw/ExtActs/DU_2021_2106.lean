import PlLaw.Ext

/-! DU/2021/2106: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2106
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2020/1415" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2021/112" => .uchylony
  | "DU/2021/1192" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/737" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2105"⟩, ⟨0, "DU/1994/591"⟩, ⟨20, "DU/2021/1927"⟩, ⟨20, "DU/2021/2105"⟩, ⟨20, "DU/1992/86"⟩, ⟨21, "DU/2020/2320"⟩, ⟨21, "DU/2021/1598"⟩, ⟨21, "DU/2021/1641"⟩, ⟨21, "DU/1997/769"⟩, ⟨25, "DU/2021/1598"⟩, ⟨25, "DU/2017/1089"⟩, ⟨62, "DU/2021/1192"⟩, ⟨62, "DU/2020/695"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/217"⟩, ⟨20, "DU/2021/1800"⟩, ⟨21, "DU/2021/112"⟩, ⟨25, "DU/2020/1415"⟩, ⟨62, "DU/2021/737"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2106

import PlLaw.Ext

/-! DU/1984/97: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1984_97
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2167" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1327" => .uchylony
  | "DU/2022/1657" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2022/593" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1984/97"⟩, ⟨1, "DU/2022/2185"⟩, ⟨13, "DU/1989/104"⟩, ⟨14, "DU/2022/2280"⟩, ⟨14, "DU/2022/2674"⟩, ⟨14, "DU/2022/2705"⟩, ⟨14, "DU/2022/2770"⟩, ⟨14, "DU/2008/1570"⟩, ⟨15, "DU/2008/1570"⟩, ⟨24, "DU/1964/93"⟩, ⟨40, "DU/2022/1265"⟩, ⟨40, "DU/2022/1812"⟩, ⟨40, "DU/2003/873"⟩, ⟨52, "DU/2022/655"⟩, ⟨52, "DU/2022/835"⟩, ⟨52, "DU/2022/2180"⟩, ⟨52, "DU/2022/2185"⟩, ⟨52, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2167"⟩, ⟨14, "DU/2022/1657"⟩, ⟨40, "DU/2022/1327"⟩, ⟨52, "DU/2022/593"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1984_97

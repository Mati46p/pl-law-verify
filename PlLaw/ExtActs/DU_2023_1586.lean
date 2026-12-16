import PlLaw.Ext

/-! DU/2023/1586: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1586
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/538" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1982/19"⟩, ⟨7, "DU/1994/163"⟩, ⟨9, "DU/2015/1240"⟩, ⟨10, "DU/2018/138"⟩, ⟨13, "DU/2018/538"⟩, ⟨14, "DU/2018/1716"⟩, ⟨17, "DU/2021/2447"⟩, ⟨21, "DU/2009/1240"⟩, ⟨21, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2666"⟩, ⟨8, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1586

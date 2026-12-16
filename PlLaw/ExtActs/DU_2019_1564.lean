import PlLaw.Ext

/-! DU/2019/1564: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1564
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/1986" => .uchylony
  | "DU/2018/2177" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1679"⟩, ⟨4, "DU/2018/2215"⟩, ⟨4, "DU/2019/53"⟩, ⟨4, "DU/2019/730"⟩, ⟨9, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2177"⟩, ⟨4, "DU/2018/1986"⟩, ⟨4, "DU/2004/177"⟩, ⟨9, "DU/2019/869"⟩, ⟨13, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1564

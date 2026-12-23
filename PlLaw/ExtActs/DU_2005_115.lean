import PlLaw.Ext

/-! DU/2005/115: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_115
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/160" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2002/2059" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/1746" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/40" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2004/963" => .obowiazujacy
  | "DU/2004/964" => .obowiazujacy
  | "DU/2005/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/386"⟩, ⟨0, "DU/2004/964"⟩, ⟨51, "DU/2001/44"⟩, ⟨63, "DU/2004/959"⟩, ⟨67, "DU/2003/2221"⟩, ⟨67, "DU/2004/386"⟩, ⟨67, "DU/2004/959"⟩, ⟨67, "DU/2005/64"⟩, ⟨91, "DU/2004/963"⟩, ⟨98, "DU/2004/964"⟩, ⟨98, "DU/2004/1746"⟩, ⟨105, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨50, "DU/2004/2532"⟩, ⟨50, "DU/2000/960"⟩, ⟨62, "DU/2001/634"⟩, ⟨63, "DU/2002/2059"⟩, ⟨63, "DU/2004/40"⟩, ⟨105, "DU/1994/160"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_115

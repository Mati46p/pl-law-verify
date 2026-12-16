import PlLaw.Ext

/-! DU/2006/1539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2002/1362" => .uchylony
  | "DU/2009/11" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2018/646"⟩, ⟨16, "DU/1982/230"⟩, ⟨17, "DU/2009/11"⟩, ⟨41, "DU/1997/926"⟩, ⟨41, "DU/2009/11"⟩, ⟨69, "DU/2018/646"⟩, ⟨108, "DU/2018/1629"⟩, ⟨117, "DU/2018/646"⟩, ⟨123, "DU/2001/44"⟩, ⟨126, "DU/2009/11"⟩, ⟨127, "DU/2009/11"⟩, ⟨178, "DU/2016/1947"⟩, ⟨258, "DU/1997/555"⟩, ⟨259, "DU/2001/1148"⟩, ⟨275, "DU/2025/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨270, "DU/2002/1362"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1539

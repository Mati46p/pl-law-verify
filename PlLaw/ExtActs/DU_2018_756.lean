import PlLaw.Ext

/-! DU/2018/756: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_756
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/1533" => .uchylony
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1844"⟩, ⟨55, "DU/2001/733"⟩, ⟨108, "DU/1964/296"⟩, ⟨109, "DU/1995/433"⟩, ⟨112, "DU/1995/654"⟩, ⟨113, "DU/2001/734"⟩, ⟨116, "DU/2002/1922"⟩, ⟨117, "DU/2011/1385"⟩, ⟨122, "DU/2015/1777"⟩, ⟨123, "DU/2017/1529"⟩, ⟨151, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨203, "DU/2004/1533"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_756

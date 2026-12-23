import PlLaw.Ext

/-! DU/2009/1540: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1540
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨83, "DU/1997/926"⟩, ⟨108, "DU/1997/926"⟩, ⟨133, "DU/2018/723"⟩, ⟨215, "DU/2011/1175"⟩, ⟨237, "DU/1997/926"⟩, ⟨278, "DU/1997/926"⟩, ⟨300, "DU/1997/926"⟩, ⟨307, "DU/2010/1228"⟩, ⟨344, "DU/1997/926"⟩, ⟨349, "DU/1997/926"⟩, ⟨475, "DU/1997/939"⟩, ⟨487, "DU/1997/926"⟩, ⟨488, "DU/2018/646"⟩, ⟨895, "DU/2018/1629"⟩, ⟨897, "DU/1995/702"⟩, ⟨974, "DU/1997/926"⟩, ⟨980, "DU/2004/2135"⟩, ⟨983, "DU/2002/558"⟩, ⟨984, "DU/2002/558"⟩, ⟨984, "DU/2009/1240"⟩, ⟨1001, "DU/1994/83"⟩, ⟨1009, "DU/2004/2135"⟩, ⟨1019, "DU/2003/873"⟩, ⟨1060, "DU/2016/1947"⟩, ⟨1068, "DU/1997/926"⟩, ⟨1069, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1540

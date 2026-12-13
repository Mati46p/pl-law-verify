import PlLaw.Ext

/-! DU/2011/273: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_273
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1997" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/277" => .uchylony
  | "DU/2008/39" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/1578" => .obowiazujacy
  | "DU/2011/214" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨13, "DU/1990/179"⟩, ⟨34, "DU/1990/462"⟩, ⟨66, "DU/2001/1353"⟩, ⟨82, "DU/2010/1228"⟩, ⟨82, "DU/2010/1578"⟩, ⟨82, "DU/2002/676"⟩, ⟨95, "DU/2006/708"⟩, ⟨107, "DU/2006/709"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2008/39"⟩, ⟨9, "DU/1985/138"⟩, ⟨13, "DU/2007/277"⟩, ⟨34, "DU/2005/1997"⟩, ⟨53, "DU/2011/214"⟩, ⟨53, "DU/1991/442"⟩, ⟨82, "DU/2010/154"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_273

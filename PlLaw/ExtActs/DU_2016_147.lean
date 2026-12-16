import PlLaw.Ext

/-! DU/2016/147: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_147
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨18, "DU/1990/462"⟩, ⟨60, "DU/1997/753"⟩, ⟨61, "DU/2001/1070"⟩, ⟨65, "DU/2001/1353"⟩, ⟨78, "DU/2002/676"⟩, ⟨96, "DU/2002/1204"⟩, ⟨101, "DU/2006/709"⟩, ⟨120, "DU/2006/708"⟩, ⟨149, "DU/1990/179"⟩, ⟨149, "DU/2001/1353"⟩, ⟨150, "DU/1990/179"⟩, ⟨150, "DU/2001/1353"⟩, ⟨152, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1991/442"⟩, ⟨97, "DU/2004/1800"⟩, ⟨138, "DU/2009/1323"⟩, ⟨151, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_147

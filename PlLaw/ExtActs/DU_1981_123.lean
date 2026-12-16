import PlLaw.Ext

/-! DU/1981/123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1981_123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1958/397" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/142" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1991/6" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/550" => .obowiazujacy
  | "DU/2008/584" => .obowiazujacy
  | "DU/2009/805" => .obowiazujacy
  | "DU/2013/1384" => .uchylony
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1484" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/123"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1990/99"⟩, ⟨2, "DU/1991/6"⟩, ⟨3, "DU/1996/110"⟩, ⟨4, "DU/1996/561"⟩, ⟨4, "DU/1996/775"⟩, ⟨4, "DU/2001/807"⟩, ⟨5, "DU/1997/272"⟩, ⟨6, "DU/2006/550"⟩, ⟨8, "DU/1990/99"⟩, ⟨9, "DU/1991/6"⟩, ⟨10, "DU/1996/110"⟩, ⟨11, "DU/1996/561"⟩, ⟨11, "DU/1996/775"⟩, ⟨11, "DU/2001/807"⟩, ⟨12, "DU/1997/272"⟩, ⟨13, "DU/2006/550"⟩, ⟨26, "DU/2015/1322"⟩, ⟨26, "DU/1981/122"⟩, ⟨106, "DU/2006/550"⟩, ⟨106, "DU/2008/584"⟩, ⟨106, "DU/2009/805"⟩, ⟨142, "DU/1974/141"⟩, ⟨195, "DU/1974/142"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1484"⟩, ⟨26, "DU/2013/1384"⟩, ⟨195, "DU/1958/397"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1981_123

import PlLaw.Ext

/-! DU/2003/1143: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1143
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/414" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2001/603" => .uchylony
  | "DU/2002/1231" => .uchylony
  | "DU/2002/1515" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/148" => .uchylony
  | "DU/2003/198" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/660" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2003/594"⟩, ⟨21, "DU/2003/874"⟩, ⟨29, "DU/2003/844"⟩, ⟨173, "DU/1982/210"⟩, ⟨196, "DU/2002/1372"⟩, ⟨196, "DU/2003/719"⟩, ⟨196, "DU/1982/230"⟩, ⟨216, "DU/1991/350"⟩, ⟨217, "DU/1991/464"⟩, ⟨220, "DU/2003/844"⟩, ⟨227, "DU/2002/1515"⟩, ⟨232, "DU/2002/1674"⟩, ⟨232, "DU/2003/874"⟩, ⟨233, "DU/2003/874"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2003/148"⟩, ⟨21, "DU/2003/391"⟩, ⟨21, "DU/1998/1014"⟩, ⟨29, "DU/2003/514"⟩, ⟨29, "DU/1995/1"⟩, ⟨173, "DU/1995/288"⟩, ⟨196, "DU/2002/1231"⟩, ⟨207, "DU/1998/414"⟩, ⟨207, "DU/1990/506"⟩, ⟨216, "DU/2000/176"⟩, ⟨217, "DU/2001/603"⟩, ⟨220, "DU/2003/514"⟩, ⟨220, "DU/1995/1"⟩, ⟨221, "DU/2003/198"⟩, ⟨221, "DU/1997/468"⟩, ⟨232, "DU/2003/760"⟩, ⟨233, "DU/2003/391"⟩, ⟨233, "DU/2003/660"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1143

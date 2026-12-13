import PlLaw.Ext

/-! DU/2003/1608: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1608
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1998/94" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/1380" => .obowiazujacy
  | "DU/2003/514" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2003/844"⟩, ⟨3, "DU/2003/1143"⟩, ⟨3, "DU/2003/1176"⟩, ⟨3, "DU/2003/1268"⟩, ⟨3, "DU/2003/1380"⟩, ⟨10, "DU/2003/844"⟩, ⟨14, "DU/2003/844"⟩, ⟨18, "DU/1974/141"⟩, ⟨47, "DU/1974/141"⟩, ⟨54, "DU/1974/141"⟩, ⟨59, "DU/1974/141"⟩, ⟨63, "DU/1974/141"⟩, ⟨77, "DU/1974/141"⟩, ⟨80, "DU/1974/141"⟩, ⟨87, "DU/1974/141"⟩, ⟨101, "DU/1974/141"⟩, ⟨102, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2003/514"⟩, ⟨3, "DU/2003/1302"⟩, ⟨3, "DU/1995/1"⟩, ⟨101, "DU/1998/94"⟩, ⟨102, "DU/2000/176"⟩, ⟨103, "DU/2003/514"⟩, ⟨103, "DU/1995/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1608

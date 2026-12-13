import PlLaw.Ext

/-! DU/2010/1591: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1591
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2006/877" => .obowiazujacy
  | "DU/2007/271" => .uchylony
  | "DU/2007/662" => .obowiazujacy
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1316" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2009/1240"⟩, ⟨10, "DU/2003/1300"⟩, ⟨10, "DU/2006/877"⟩, ⟨10, "DU/2007/662"⟩, ⟨47, "DU/2001/1198"⟩, ⟨70, "DU/1964/93"⟩, ⟨94, "DU/2009/1241"⟩, ⟨94, "DU/2009/1316"⟩, ⟨94, "DU/1994/591"⟩, ⟨121, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2007/271"⟩, ⟨10, "DU/2003/1299"⟩, ⟨36, "DU/2003/1299"⟩, ⟨94, "DU/2009/1223"⟩, ⟨94, "DU/2010/278"⟩, ⟨123, "DU/2007/271"⟩, ⟨123, "DU/2003/1299"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1591

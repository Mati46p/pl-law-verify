import PlLaw.Ext

/-! DU/2003/1190: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1190
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/85" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/960" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1457" => .obowiazujacy
  | "DU/2002/1688" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/716" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1070" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/515" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/779"⟩, ⟨22, "DU/2001/1189"⟩, ⟨22, "DU/2002/676"⟩, ⟨22, "DU/2002/716"⟩, ⟨22, "DU/2003/1176"⟩, ⟨23, "DU/2002/185"⟩, ⟨23, "DU/2002/676"⟩, ⟨23, "DU/2002/731"⟩, ⟨23, "DU/2002/996"⟩, ⟨23, "DU/2002/1271"⟩, ⟨23, "DU/2002/1457"⟩, ⟨23, "DU/2002/1688"⟩, ⟨23, "DU/2003/844"⟩, ⟨23, "DU/2003/1070"⟩, ⟨23, "DU/1990/179"⟩, ⟨26, "DU/2003/1152"⟩, ⟨26, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/984"⟩, ⟨22, "DU/2001/960"⟩, ⟨22, "DU/1974/85"⟩, ⟨23, "DU/2002/58"⟩, ⟨23, "DU/2002/984"⟩, ⟨23, "DU/2003/1188"⟩, ⟨26, "DU/2003/515"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1190

import PlLaw.Ext

/-! DU/2003/1070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1321" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1399" => .uchylony
  | "DU/2002/1457" => .obowiazujacy
  | "DU/2002/1688" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1800"⟩, ⟨0, "DU/2002/253"⟩, ⟨0, "DU/2002/676"⟩, ⟨0, "DU/2002/1360"⟩, ⟨156, "DU/2002/185"⟩, ⟨156, "DU/2002/676"⟩, ⟨156, "DU/2002/731"⟩, ⟨156, "DU/2002/996"⟩, ⟨156, "DU/2002/1271"⟩, ⟨156, "DU/2002/1457"⟩, ⟨156, "DU/2002/1688"⟩, ⟨156, "DU/2003/844"⟩, ⟨156, "DU/1990/179"⟩, ⟨159, "DU/2003/844"⟩, ⟨159, "DU/1990/462"⟩, ⟨160, "DU/2001/1353"⟩, ⟨160, "DU/2001/1800"⟩, ⟨160, "DU/2002/676"⟩, ⟨160, "DU/2002/804"⟩, ⟨161, "DU/2002/676"⟩, ⟨161, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/852"⟩, ⟨0, "DU/2001/1321"⟩, ⟨0, "DU/2003/424"⟩, ⟨156, "DU/2002/58"⟩, ⟨156, "DU/2002/984"⟩, ⟨159, "DU/2002/1399"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1070

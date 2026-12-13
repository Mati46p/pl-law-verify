import PlLaw.Ext

/-! DU/2003/155: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_155
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/556" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/247" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/580" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1801" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨0, "DU/1999/931"⟩, ⟨0, "DU/2000/580"⟩, ⟨0, "DU/2000/717"⟩, ⟨0, "DU/2000/1027"⟩, ⟨0, "DU/2001/1071"⟩, ⟨0, "DU/2001/1149"⟩, ⟨0, "DU/2002/676"⟩, ⟨374, "DU/1997/556"⟩, ⟨374, "DU/1997/1083"⟩, ⟨374, "DU/2000/717"⟩, ⟨374, "DU/2001/1149"⟩, ⟨374, "DU/2002/1801"⟩, ⟨377, "DU/1997/738"⟩, ⟨377, "DU/1997/1083"⟩, ⟨377, "DU/1999/931"⟩, ⟨377, "DU/2001/40"⟩, ⟨378, "DU/2000/136"⟩, ⟨378, "DU/2000/462"⟩, ⟨378, "DU/2001/1189"⟩, ⟨378, "DU/2001/1353"⟩, ⟨378, "DU/2001/1800"⟩, ⟨378, "DU/2002/676"⟩, ⟨378, "DU/2002/804"⟩, ⟨378, "DU/2002/1271"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/852"⟩, ⟨378, "DU/1999/95"⟩, ⟨378, "DU/2001/247"⟩, ⟨378, "DU/2001/298"⟩, ⟨378, "DU/2001/580"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_155

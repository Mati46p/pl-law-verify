import PlLaw.Ext

/-! DU/2001/1117: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1117
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/591"⟩, ⟨0, "DU/1997/183"⟩, ⟨0, "DU/1997/272"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/939"⟩, ⟨0, "DU/1998/382"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/669"⟩, ⟨0, "DU/1999/75"⟩, ⟨0, "DU/1999/931"⟩, ⟨0, "DU/2000/703"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2000/1186"⟩, ⟨3, "DU/2000/703"⟩, ⟨3, "DU/2000/816"⟩, ⟨3, "DU/2000/1104"⟩, ⟨3, "DU/2000/1228"⟩, ⟨3, "DU/2000/1324"⟩, ⟨3, "DU/2001/27"⟩, ⟨3, "DU/2001/64"⟩, ⟨3, "DU/2001/539"⟩, ⟨3, "DU/2001/961"⟩, ⟨3, "DU/2001/968"⟩, ⟨3, "DU/1991/350"⟩, ⟨7, "DU/2000/1037"⟩, ⟨8, "DU/2000/1186"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/754"⟩, ⟨0, "DU/1997/933"⟩, ⟨0, "DU/1997/945"⟩, ⟨0, "DU/1998/1014"⟩, ⟨3, "DU/2000/176"⟩, ⟨3, "DU/2000/270"⟩, ⟨3, "DU/2001/764"⟩, ⟨3, "DU/2001/784"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1117

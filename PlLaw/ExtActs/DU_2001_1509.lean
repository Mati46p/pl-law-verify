import PlLaw.Ext

/-! DU/2001/1509: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1509
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1363" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/803" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/703"⟩, ⟨0, "DU/2000/816"⟩, ⟨0, "DU/2000/1104"⟩, ⟨0, "DU/2000/1228"⟩, ⟨0, "DU/2000/1324"⟩, ⟨0, "DU/2001/27"⟩, ⟨0, "DU/2001/64"⟩, ⟨0, "DU/2001/539"⟩, ⟨0, "DU/2001/961"⟩, ⟨0, "DU/2001/968"⟩, ⟨0, "DU/2001/1117"⟩, ⟨0, "DU/2001/1150"⟩, ⟨0, "DU/2001/1190"⟩, ⟨0, "DU/1991/350"⟩, ⟨40, "DU/1998/930"⟩, ⟨40, "DU/2000/1104"⟩, ⟨40, "DU/2000/1324"⟩, ⟨40, "DU/2001/961"⟩, ⟨71, "DU/1998/930"⟩, ⟨71, "DU/2000/1104"⟩, ⟨71, "DU/2000/1324"⟩, ⟨71, "DU/2001/961"⟩, ⟨87, "DU/2001/961"⟩, ⟨92, "DU/1996/638"⟩, ⟨92, "DU/1998/471"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/176"⟩, ⟨0, "DU/2000/270"⟩, ⟨0, "DU/2001/764"⟩, ⟨0, "DU/2001/784"⟩, ⟨0, "DU/2001/1363"⟩, ⟨40, "DU/2001/784"⟩, ⟨40, "DU/2001/1363"⟩, ⟨71, "DU/2001/784"⟩, ⟨71, "DU/2001/1363"⟩, ⟨93, "DU/2001/784"⟩, ⟨94, "DU/2001/803"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1509

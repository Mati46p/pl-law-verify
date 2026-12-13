import PlLaw.Ext

/-! DU/2001/42: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_42
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/185" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/99" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/505" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1999/1279" => .uchylony
  | "DU/1999/139" => .uchylony
  | "DU/1999/412" => .obowiazujacy
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2000/1268"⟩, ⟨10, "DU/1994/414"⟩, ⟨17, "DU/1999/412"⟩, ⟨17, "DU/2000/136"⟩, ⟨17, "DU/2000/1268"⟩, ⟨18, "DU/1989/178"⟩, ⟨18, "DU/1989/192"⟩, ⟨18, "DU/1990/198"⟩, ⟨18, "DU/1990/505"⟩, ⟨18, "DU/1993/212"⟩, ⟨63, "DU/1960/168"⟩, ⟨284, "DU/1974/141"⟩, ⟨339, "DU/1964/296"⟩, ⟨352, "DU/2000/1268"⟩, ⟨352, "DU/1994/414"⟩, ⟨371, "DU/1999/412"⟩, ⟨371, "DU/2000/136"⟩, ⟨371, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2000/1126"⟩, ⟨10, "DU/2000/1157"⟩, ⟨17, "DU/1999/139"⟩, ⟨17, "DU/1999/1279"⟩, ⟨17, "DU/2000/1157"⟩, ⟨17, "DU/1994/415"⟩, ⟨18, "DU/1989/99"⟩, ⟨18, "DU/1984/185"⟩, ⟨352, "DU/2000/1126"⟩, ⟨352, "DU/2000/1157"⟩, ⟨371, "DU/1999/139"⟩, ⟨371, "DU/1999/1279"⟩, ⟨371, "DU/2000/1157"⟩, ⟨371, "DU/1994/415"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_42

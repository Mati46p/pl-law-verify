import PlLaw.Ext

/-! DU/1995/243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1976/207" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1980/64" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1984/116" => .obowiazujacy
  | "DU/1984/46" => .obowiazujacy
  | "DU/1987/101" => .obowiazujacy
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1987/101"⟩, ⟨5, "DU/1984/46"⟩, ⟨111, "DU/1976/207"⟩, ⟨111, "DU/1984/116"⟩, ⟨158, "DU/1960/168"⟩, ⟨173, "DU/1991/131"⟩, ⟨173, "DU/1995/31"⟩, ⟨175, "DU/1989/192"⟩, ⟨175, "DU/1990/198"⟩, ⟨175, "DU/1991/131"⟩, ⟨175, "DU/1991/335"⟩, ⟨178, "DU/1991/131"⟩, ⟨178, "DU/1995/31"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1980/64"⟩, ⟨173, "DU/1994/96"⟩, ⟨175, "DU/1974/230"⟩, ⟨175, "DU/1980/6"⟩, ⟨175, "DU/1983/201"⟩, ⟨175, "DU/1989/139"⟩, ⟨175, "DU/1990/222"⟩, ⟨175, "DU/1993/183"⟩, ⟨175, "DU/1994/96"⟩, ⟨178, "DU/1994/96"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_243

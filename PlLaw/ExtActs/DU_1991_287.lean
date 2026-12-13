import PlLaw.Ext

/-! DU/1991/287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1938/597" => .uchylony
  | "DU/1939/370" => .uchylony
  | "DU/1945/271" => .uchylony
  | "DU/1945/279" => .obowiazujacy
  | "DU/1947/318" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1958/72" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/151" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1989/155"⟩, ⟨8, "DU/1990/321"⟩, ⟨232, "DU/1950/87"⟩, ⟨232, "DU/1950/111"⟩, ⟨232, "DU/1989/154"⟩, ⟨255, "DU/1945/279"⟩, ⟨258, "DU/1949/404"⟩, ⟨258, "DU/1958/72"⟩, ⟨260, "DU/1990/191"⟩, ⟨260, "DU/1990/253"⟩, ⟨260, "DU/1990/541"⟩, ⟨260, "DU/1991/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1990/297"⟩, ⟨8, "DU/1990/504"⟩, ⟨231, "DU/1939/370"⟩, ⟨232, "DU/1969/95"⟩, ⟨258, "DU/1947/318"⟩, ⟨258, "DU/1969/95"⟩, ⟨266, "DU/1938/597"⟩, ⟨266, "DU/1945/271"⟩, ⟨267, "DU/1939/370"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_287

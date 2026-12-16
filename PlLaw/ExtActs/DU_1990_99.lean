import PlLaw.Ext

/-! DU/1990/99: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_99
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1983/165" => .uchylony
  | "DU/1984/25" => .uchylony
  | "DU/1986/46" => .uchylony
  | "DU/1986/88" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1987/201" => .uchylony
  | "DU/1988/196" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/261" => .uchylony
  | "DU/1989/57" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/107"⟩, ⟨0, "DU/1981/122"⟩, ⟨37, "DU/1981/123"⟩, ⟨37, "DU/1987/181"⟩, ⟨44, "DU/1989/192"⟩, ⟨47, "DU/1989/10"⟩, ⟨47, "DU/1989/437"⟩, ⟨53, "DU/1989/10"⟩, ⟨55, "DU/1981/122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1987/201"⟩, ⟨0, "DU/1989/57"⟩, ⟨37, "DU/1986/88"⟩, ⟨37, "DU/1989/57"⟩, ⟨44, "DU/1988/196"⟩, ⟨44, "DU/1989/261"⟩, ⟨44, "DU/1984/25"⟩, ⟨49, "DU/1989/57"⟩, ⟨53, "DU/1986/46"⟩, ⟨53, "DU/1983/165"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_99

import PlLaw.Ext

/-! DU/2001/747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/299" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨253, "DU/1989/192"⟩, ⟨253, "DU/1990/198"⟩, ⟨253, "DU/1991/131"⟩, ⟨253, "DU/1991/335"⟩, ⟨253, "DU/1995/243"⟩, ⟨253, "DU/1996/496"⟩, ⟨253, "DU/1997/554"⟩, ⟨253, "DU/1998/668"⟩, ⟨253, "DU/2000/136"⟩, ⟨253, "DU/2000/1268"⟩, ⟨253, "DU/2001/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2000/991"⟩, ⟨253, "DU/1974/230"⟩, ⟨253, "DU/1980/6"⟩, ⟨253, "DU/1983/201"⟩, ⟨253, "DU/1989/139"⟩, ⟨253, "DU/1990/222"⟩, ⟨253, "DU/1993/183"⟩, ⟨253, "DU/1994/96"⟩, ⟨253, "DU/1997/299"⟩, ⟨253, "DU/1997/885"⟩, ⟨253, "DU/2000/991"⟩, ⟨253, "DU/2000/1157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_747

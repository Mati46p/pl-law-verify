import PlLaw.Ext

/-! DU/1990/179: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_179
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/224" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1967/81" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/261" => .uchylony
  | "DU/1982/216" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1983/298" => .uchylony
  | "DU/1984/172" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/277" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1988/207" => .uchylony
  | "DU/1988/84" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/105" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/59" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨516, "DU/1985/85"⟩, ⟨516, "DU/1989/190"⟩, ⟨550, "DU/1971/114"⟩, ⟨604, "DU/1989/104"⟩, ⟨604, "DU/1989/154"⟩, ⟨604, "DU/1989/178"⟩, ⟨609, "DU/1989/180"⟩, ⟨609, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨516, "DU/1983/210"⟩, ⟨516, "DU/1985/181"⟩, ⟨516, "DU/1959/70"⟩, ⟨585, "DU/1967/81"⟩, ⟨585, "DU/1971/261"⟩, ⟨585, "DU/1983/298"⟩, ⟨585, "DU/1984/172"⟩, ⟨585, "DU/1959/224"⟩, ⟨596, "DU/1990/19"⟩, ⟨596, "DU/1990/59"⟩, ⟨600, "DU/1985/277"⟩, ⟨600, "DU/1988/84"⟩, ⟨600, "DU/1989/105"⟩, ⟨600, "DU/1982/216"⟩, ⟨604, "DU/1988/207"⟩, ⟨609, "DU/1985/181"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_179

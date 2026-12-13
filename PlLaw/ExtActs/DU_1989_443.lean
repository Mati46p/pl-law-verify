import PlLaw.Ext

/-! DU/1989/443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1972/338" => .uchylony
  | "DU/1972/339" => .uchylony
  | "DU/1975/230" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/191" => .uchylony
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1986/225" => .uchylony
  | "DU/1987/126" => .uchylony
  | "DU/1987/77" => .uchylony
  | "DU/1988/1" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/325" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/147" => .uchylony
  | "DU/1989/176" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/23" => .uchylony
  | "DU/1989/275" => .uchylony
  | "DU/1989/320" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1989/45" => .uchylony
  | "DU/1989/53" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/1989/192"⟩, ⟨37, "DU/1989/192"⟩, ⟨56, "DU/1983/207"⟩, ⟨87, "DU/1984/268"⟩, ⟨87, "DU/1989/192"⟩, ⟨113, "DU/1988/132"⟩, ⟨113, "DU/1989/192"⟩, ⟨174, "DU/1984/268"⟩, ⟨174, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1989/147"⟩, ⟨0, "DU/1972/339"⟩, ⟨23, "DU/1983/191"⟩, ⟨23, "DU/1985/50"⟩, ⟨23, "DU/1989/12"⟩, ⟨23, "DU/1972/338"⟩, ⟨36, "DU/1975/230"⟩, ⟨36, "DU/1989/12"⟩, ⟨37, "DU/1987/77"⟩, ⟨37, "DU/1989/12"⟩, ⟨37, "DU/1989/320"⟩, ⟨37, "DU/1982/55"⟩, ⟨87, "DU/1986/225"⟩, ⟨87, "DU/1988/1"⟩, ⟨87, "DU/1989/45"⟩, ⟨87, "DU/1989/53"⟩, ⟨87, "DU/1989/275"⟩, ⟨113, "DU/1985/50"⟩, ⟨122, "DU/1987/126"⟩, ⟨122, "DU/1989/33"⟩, ⟨129, "DU/1989/12"⟩, ⟨129, "DU/1989/320"⟩, ⟨154, "DU/1989/23"⟩, ⟨174, "DU/1980/111"⟩, ⟨174, "DU/1982/289"⟩, ⟨174, "DU/1985/50"⟩, ⟨174, "DU/1988/325"⟩, ⟨174, "DU/1989/23"⟩, ⟨174, "DU/1989/176"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_443

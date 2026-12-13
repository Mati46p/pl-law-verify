import PlLaw.Ext

/-! DU/1991/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1982/268" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/98" => .uchylony
  | "DU/1986/1" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1986/225" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/1" => .uchylony
  | "DU/1989/133" => .uchylony
  | "DU/1989/137" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/434" => .uchylony
  | "DU/1989/436" => .uchylony
  | "DU/1989/441" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1989/446" => .uchylony
  | "DU/1989/45" => .uchylony
  | "DU/1989/53" => .uchylony
  | "DU/1990/16" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/323" => .uchylony
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1990/90" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨72, "DU/1974/141"⟩, ⟨257, "DU/1964/296"⟩, ⟨306, "DU/1974/141"⟩, ⟨350, "DU/1964/93"⟩, ⟨459, "DU/1964/93"⟩, ⟨466, "DU/1964/93"⟩, ⟨468, "DU/1964/296"⟩, ⟨469, "DU/1984/268"⟩, ⟨469, "DU/1989/190"⟩, ⟨469, "DU/1990/206"⟩, ⟨469, "DU/1990/390"⟩, ⟨470, "DU/1984/268"⟩, ⟨470, "DU/1989/192"⟩, ⟨470, "DU/1989/443"⟩, ⟨470, "DU/1990/198"⟩, ⟨473, "DU/1987/123"⟩, ⟨473, "DU/1989/178"⟩, ⟨473, "DU/1990/95"⟩, ⟨473, "DU/1990/198"⟩, ⟨474, "DU/1990/206"⟩, ⟨476, "DU/1990/57"⟩, ⟨538, "DU/1989/190"⟩, ⟨538, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨469, "DU/1982/267"⟩, ⟨469, "DU/1986/1"⟩, ⟨469, "DU/1990/58"⟩, ⟨469, "DU/1990/506"⟩, ⟨470, "DU/1986/225"⟩, ⟨470, "DU/1988/1"⟩, ⟨470, "DU/1989/45"⟩, ⟨470, "DU/1989/53"⟩, ⟨473, "DU/1985/98"⟩, ⟨473, "DU/1989/436"⟩, ⟨473, "DU/1990/16"⟩, ⟨474, "DU/1989/137"⟩, ⟨474, "DU/1989/441"⟩, ⟨474, "DU/1986/202"⟩, ⟨475, "DU/1989/434"⟩, ⟨476, "DU/1989/446"⟩, ⟨476, "DU/1990/323"⟩, ⟨479, "DU/1990/90"⟩, ⟨538, "DU/1989/133"⟩, ⟨538, "DU/1990/90"⟩, ⟨538, "DU/1982/268"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_24

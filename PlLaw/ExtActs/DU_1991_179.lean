import PlLaw.Ext

/-! DU/1991/179: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_179
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/2" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2006/1043"⟩, ⟨10, "DU/2013/1650"⟩, ⟨11, "DU/2013/1650"⟩, ⟨13, "DU/2013/1650"⟩, ⟨78, "DU/2001/1381"⟩, ⟨94, "DU/2001/1381"⟩, ⟨104, "DU/2011/657"⟩, ⟨110, "DU/2001/1381"⟩, ⟨157, "DU/2021/97"⟩, ⟨165, "DU/2021/97"⟩, ⟨166, "DU/2021/97"⟩, ⟨170, "DU/2021/97"⟩, ⟨218, "DU/1974/141"⟩, ⟨219, "DU/1974/141"⟩, ⟨364, "DU/1997/555"⟩, ⟨422, "DU/1997/555"⟩, ⟨423, "DU/1997/553"⟩, ⟨427, "DU/1964/296"⟩, ⟨449, "DU/2021/97"⟩, ⟨455, "DU/2025/619"⟩, ⟨457, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨452, "DU/1951/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_179

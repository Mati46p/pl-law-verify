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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2006/1043"⟩, ⟨10, "DU/2013/1650"⟩, ⟨11, "DU/2013/1650"⟩, ⟨13, "DU/2013/1650"⟩, ⟨14, "DU/2013/1650"⟩, ⟨17, "DU/2013/1650"⟩, ⟨82, "DU/2001/1381"⟩, ⟨98, "DU/2001/1381"⟩, ⟨108, "DU/2011/657"⟩, ⟨114, "DU/2001/1381"⟩, ⟨159, "DU/2021/97"⟩, ⟨167, "DU/2021/97"⟩, ⟨168, "DU/2021/97"⟩, ⟨172, "DU/2021/97"⟩, ⟨220, "DU/1974/141"⟩, ⟨221, "DU/1974/141"⟩, ⟨365, "DU/1997/555"⟩, ⟨423, "DU/1997/555"⟩, ⟨424, "DU/1997/553"⟩, ⟨428, "DU/1964/296"⟩, ⟨450, "DU/2021/97"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨460, "DU/1951/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_179

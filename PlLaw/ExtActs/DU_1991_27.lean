import PlLaw.Ext

/-! DU/1991/27: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_27
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/178" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2006/1043"⟩, ⟨18, "DU/2013/1650"⟩, ⟨20, "DU/2013/1650"⟩, ⟨22, "DU/2013/1650"⟩, ⟨24, "DU/2013/1650"⟩, ⟨25, "DU/2013/1650"⟩, ⟨85, "DU/2019/53"⟩, ⟨114, "DU/2013/1650"⟩, ⟨203, "DU/2002/1204"⟩, ⟨206, "DU/2002/1204"⟩, ⟨232, "DU/2019/53"⟩, ⟨251, "DU/1960/168"⟩, ⟨287, "DU/1974/141"⟩, ⟨304, "DU/2002/1204"⟩, ⟨359, "DU/1974/141"⟩, ⟨360, "DU/1974/141"⟩, ⟨493, "DU/1997/555"⟩, ⟨551, "DU/1997/555"⟩, ⟨552, "DU/1997/553"⟩, ⟨556, "DU/1964/296"⟩, ⟨577, "DU/2025/619"⟩, ⟨578, "DU/2025/1795"⟩, ⟨581, "DU/2025/523"⟩, ⟨583, "DU/1997/943"⟩, ⟨601, "DU/2004/625"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨570, "DU/1997/369"⟩, ⟨575, "DU/1949/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_27

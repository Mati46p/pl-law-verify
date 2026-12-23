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
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2006/1043"⟩, ⟨18, "DU/2013/1650"⟩, ⟨20, "DU/2013/1650"⟩, ⟨21, "DU/2013/1650"⟩, ⟨23, "DU/2013/1650"⟩, ⟨25, "DU/2013/1650"⟩, ⟨26, "DU/2013/1650"⟩, ⟨88, "DU/2019/53"⟩, ⟨117, "DU/2013/1650"⟩, ⟨207, "DU/2002/1204"⟩, ⟨210, "DU/2002/1204"⟩, ⟨235, "DU/2019/53"⟩, ⟨254, "DU/1960/168"⟩, ⟨291, "DU/1974/141"⟩, ⟨311, "DU/2002/1204"⟩, ⟨370, "DU/1974/141"⟩, ⟨371, "DU/1974/141"⟩, ⟨506, "DU/1997/555"⟩, ⟨564, "DU/1997/555"⟩, ⟨565, "DU/1997/553"⟩, ⟨569, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨583, "DU/1997/369"⟩, ⟨591, "DU/1949/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_27

import PlLaw.Ext

/-! DU/2016/65: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_65
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/394" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2006/1043"⟩, ⟨13, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨18, "DU/2013/1650"⟩, ⟨20, "DU/2013/1650"⟩, ⟨21, "DU/2013/1650"⟩, ⟨51, "DU/1997/943"⟩, ⟨63, "DU/2002/1679"⟩, ⟨67, "DU/2002/1679"⟩, ⟨71, "DU/1960/168"⟩, ⟨85, "DU/2018/647"⟩, ⟨91, "DU/2002/1679"⟩, ⟨220, "DU/2002/1679"⟩, ⟨294, "DU/2018/649"⟩, ⟨342, "DU/2002/1679"⟩, ⟨364, "DU/2002/1679"⟩, ⟨434, "DU/2018/649"⟩, ⟨491, "DU/2018/647"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨561, "DU/2008/394"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_65

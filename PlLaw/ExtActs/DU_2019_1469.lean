import PlLaw.Ext

/-! DU/2019/1469: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1469
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨315, "DU/1994/388"⟩, ⟨316, "DU/2001/1070"⟩, ⟨322, "DU/2005/1398"⟩, ⟨327, "DU/1964/296"⟩, ⟨353, "DU/2001/747"⟩, ⟨387, "DU/1964/296"⟩, ⟨393, "DU/2010/44"⟩, ⟨405, "DU/2015/1311"⟩, ⟨406, "DU/2018/770"⟩, ⟨411, "DU/2018/771"⟩, ⟨418, "DU/1964/296"⟩, ⟨455, "DU/2015/1311"⟩, ⟨464, "DU/1994/388"⟩, ⟨464, "DU/2010/44"⟩, ⟨464, "DU/2018/771"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨460, "DU/1989/175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1469

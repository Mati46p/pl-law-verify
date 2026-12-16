import PlLaw.Ext

/-! DU/2005/551: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_551
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2025/1556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2000/1037"⟩, ⟨11, "DU/2005/1539"⟩, ⟨24, "DU/1994/591"⟩, ⟨37, "DU/2000/1037"⟩, ⟨38, "DU/2000/1037"⟩, ⟨39, "DU/2000/1037"⟩, ⟨41, "DU/2000/1037"⟩, ⟨51, "DU/2005/1538"⟩, ⟨51, "DU/2000/1037"⟩, ⟨53, "DU/2000/1037"⟩, ⟨59, "DU/2005/1538"⟩, ⟨64, "DU/2000/1037"⟩, ⟨67, "DU/2000/1037"⟩, ⟨72, "DU/1964/296"⟩, ⟨74, "DU/2000/1037"⟩, ⟨109, "DU/2000/1037"⟩, ⟨110, "DU/2000/1037"⟩, ⟨121, "DU/2000/1037"⟩, ⟨122, "DU/2000/1037"⟩, ⟨123, "DU/2000/1037"⟩, ⟨124, "DU/2000/1037"⟩, ⟨141, "DU/2000/1037"⟩, ⟨144, "DU/2000/1037"⟩, ⟨154, "DU/2000/1037"⟩, ⟨169, "DU/2000/1037"⟩, ⟨173, "DU/2000/1037"⟩, ⟨176, "DU/2000/1037"⟩, ⟨180, "DU/2000/1037"⟩, ⟨181, "DU/2000/1037"⟩, ⟨197, "DU/1964/296"⟩, ⟨199, "DU/2000/1037"⟩, ⟨207, "DU/1964/296"⟩, ⟨208, "DU/1964/93"⟩, ⟨208, "DU/1964/296"⟩, ⟨216, "DU/1964/296"⟩, ⟨218, "DU/2002/556"⟩, ⟨252, "DU/1991/234"⟩, ⟨256, "DU/2015/1240"⟩, ⟨300, "DU/1991/236"⟩, ⟨311, "DU/2002/556"⟩, ⟨417, "DU/1964/296"⟩, ⟨424, "DU/1991/234"⟩, ⟨441, "DU/2000/1037"⟩, ⟨442, "DU/2005/1538"⟩, ⟨442, "DU/2000/1037"⟩, ⟨446, "DU/2000/1037"⟩, ⟨448, "DU/2000/1037"⟩, ⟨465, "DU/2001/1148"⟩, ⟨468, "DU/2025/1556"⟩, ⟨472, "DU/2019/1798"⟩, ⟨473, "DU/2020/568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_551

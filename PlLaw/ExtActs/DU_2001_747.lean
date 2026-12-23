import PlLaw.Ext

/-! DU/2001/747: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_747
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2006/1225"⟩, ⟨13, "DU/2011/981"⟩, ⟨14, "DU/2005/1399"⟩, ⟨15, "DU/2011/981"⟩, ⟨29, "DU/2018/646"⟩, ⟨36, "DU/2001/18"⟩, ⟨40, "DU/2017/1566"⟩, ⟨40, "DU/2007/1033"⟩, ⟨109, "DU/2017/1566"⟩, ⟨112, "DU/2017/1566"⟩, ⟨113, "DU/2017/1566"⟩, ⟨115, "DU/2017/1566"⟩, ⟨116, "DU/2017/1566"⟩, ⟨117, "DU/2017/1566"⟩, ⟨126, "DU/2017/1566"⟩, ⟨129, "DU/2017/1566"⟩, ⟨131, "DU/2017/1566"⟩, ⟨133, "DU/2017/1566"⟩, ⟨137, "DU/2017/1566"⟩, ⟨138, "DU/2017/1566"⟩, ⟨139, "DU/2017/1566"⟩, ⟨140, "DU/2017/1566"⟩, ⟨148, "DU/2017/1566"⟩, ⟨180, "DU/1985/49"⟩, ⟨215, "DU/1985/49"⟩, ⟨228, "DU/1994/414"⟩, ⟨258, "DU/1985/49"⟩, ⟨263, "DU/1994/414"⟩, ⟨264, "DU/1985/49"⟩, ⟨285, "DU/1985/49"⟩, ⟨287, "DU/1985/49"⟩, ⟨293, "DU/1985/49"⟩, ⟨320, "DU/1985/49"⟩, ⟨400, "DU/1964/93"⟩, ⟨466, "DU/1985/49"⟩, ⟨543, "DU/1985/49"⟩, ⟨544, "DU/1985/49"⟩, ⟨545, "DU/1985/49"⟩, ⟨557, "DU/1985/49"⟩, ⟨593, "DU/2018/649"⟩, ⟨608, "DU/2005/565"⟩, ⟨623, "DU/2018/1629"⟩, ⟨624, "DU/2018/1629"⟩, ⟨660, "DU/2018/646"⟩, ⟨692, "DU/1994/414"⟩, ⟨695, "DU/1994/414"⟩, ⟨719, "DU/2017/1566"⟩, ⟨804, "DU/2017/1566"⟩, ⟨875, "DU/1960/168"⟩, ⟨890, "DU/1964/296"⟩, ⟨919, "DU/1985/49"⟩, ⟨946, "DU/1966/151"⟩, ⟨948, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_747

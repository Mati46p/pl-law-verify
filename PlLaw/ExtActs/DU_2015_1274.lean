import PlLaw.Ext

/-! DU/2015/1274: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1274
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1537" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2021/464"⟩, ⟨67, "DU/2021/464"⟩, ⟨68, "DU/2021/464"⟩, ⟨68, "DU/1974/141"⟩, ⟨96, "DU/2006/1537"⟩, ⟨100, "DU/2006/1537"⟩, ⟨106, "DU/1997/555"⟩, ⟨120, "DU/1991/91"⟩, ⟨126, "DU/2004/2702"⟩, ⟨141, "DU/2000/1118"⟩, ⟨197, "DU/2017/2361"⟩, ⟨227, "DU/1966/151"⟩, ⟨254, "DU/2022/350"⟩, ⟨274, "DU/2022/350"⟩, ⟨343, "DU/2020/2320"⟩, ⟨358, "DU/1964/296"⟩, ⟨383, "DU/2020/2320"⟩, ⟨393, "DU/2020/2320"⟩, ⟨395, "DU/2020/2320"⟩, ⟨396, "DU/2020/2320"⟩, ⟨408, "DU/2020/2320"⟩, ⟨445, "DU/1960/168"⟩, ⟨472, "DU/2010/1700"⟩, ⟨536, "DU/2003/1176"⟩, ⟨541, "DU/1998/1016"⟩, ⟨542, "DU/2000/1118"⟩, ⟨543, "DU/1992/254"⟩, ⟨545, "DU/2006/1043"⟩, ⟨549, "DU/2022/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1274

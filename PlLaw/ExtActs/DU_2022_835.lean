import PlLaw.Ext

/-! DU/2022/835: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_835
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2025/172" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2019/2019"⟩, ⟨4, "DU/2013/1650"⟩, ⟨38, "DU/1960/168"⟩, ⟨73, "DU/2003/535"⟩, ⟨79, "DU/2011/1092"⟩, ⟨80, "DU/2016/1202"⟩, ⟨89, "DU/1997/939"⟩, ⟨103, "DU/1964/296"⟩, ⟨126, "DU/2016/2259"⟩, ⟨129, "DU/1964/296"⟩, ⟨131, "DU/2006/1121"⟩, ⟨148, "DU/1998/887"⟩, ⟨151, "DU/1998/887"⟩, ⟨164, "DU/1997/553"⟩, ⟨166, "DU/2019/2019"⟩, ⟨168, "DU/2018/723"⟩, ⟨169, "DU/1994/591"⟩, ⟨172, "DU/2019/2019"⟩, ⟨177, "DU/2019/2019"⟩, ⟨190, "DU/1964/296"⟩, ⟨219, "DU/2001/25"⟩, ⟨220, "DU/2018/646"⟩, ⟨244, "DU/2004/622"⟩, ⟨252, "DU/2004/622"⟩, ⟨278, "DU/2025/172"⟩, ⟨287, "DU/2016/1947"⟩, ⟨288, "DU/2017/708"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_835

import PlLaw.Ext

/-! DU/2011/715: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_715
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2005/1538"⟩, ⟨23, "DU/2016/1823"⟩, ⟨26, "DU/2014/1585"⟩, ⟨27, "DU/2023/1285"⟩, ⟨35, "DU/1964/93"⟩, ⟨38, "DU/1964/93"⟩, ⟨39, "DU/1964/93"⟩, ⟨41, "DU/1997/939"⟩, ⟨44, "DU/2011/1175"⟩, ⟨45, "DU/1964/93"⟩, ⟨64, "DU/1997/939"⟩, ⟨94, "DU/1997/939"⟩, ⟨98, "DU/1997/939"⟩, ⟨99, "DU/2010/530"⟩, ⟨100, "DU/2002/1679"⟩, ⟨106, "DU/1964/93"⟩, ⟨107, "DU/1997/939"⟩, ⟨109, "DU/2010/1427"⟩, ⟨115, "DU/2002/1679"⟩, ⟨118, "DU/1997/939"⟩, ⟨122, "DU/2010/1427"⟩, ⟨125, "DU/1997/939"⟩, ⟨130, "DU/2020/2320"⟩, ⟨220, "DU/2025/146"⟩, ⟨272, "DU/2015/1348"⟩, ⟨291, "DU/1964/93"⟩, ⟨303, "DU/1964/93"⟩, ⟨309, "DU/1964/93"⟩, ⟨414, "DU/1997/553"⟩, ⟨415, "DU/1997/553"⟩, ⟨450, "DU/1997/939"⟩, ⟨451, "DU/2005/565"⟩, ⟨452, "DU/1997/939"⟩, ⟨454, "DU/1997/939"⟩, ⟨469, "DU/2017/819"⟩, ⟨523, "DU/1960/168"⟩, ⟨527, "DU/2006/1119"⟩, ⟨559, "DU/2005/565"⟩, ⟨564, "DU/1966/151"⟩, ⟨571, "DU/1997/939"⟩, ⟨582, "DU/2011/715"⟩, ⟨647, "DU/2014/827"⟩, ⟨647, "DU/2018/647"⟩, ⟨647, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨59, "DU/2000/271"⟩, ⟨581, "DU/2001/1081"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_715

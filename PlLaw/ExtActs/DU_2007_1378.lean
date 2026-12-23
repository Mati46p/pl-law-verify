import PlLaw.Ext

/-! DU/2007/1378: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1378
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/732" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2013/1650"⟩, ⟨41, "DU/2003/2255"⟩, ⟨41, "DU/2014/567"⟩, ⟨60, "DU/2019/303"⟩, ⟨60, "DU/2023/658"⟩, ⟨61, "DU/1991/24"⟩, ⟨61, "DU/1998/887"⟩, ⟨66, "DU/2018/1668"⟩, ⟨71, "DU/2019/303"⟩, ⟨72, "DU/1991/24"⟩, ⟨76, "DU/2018/1668"⟩, ⟨93, "DU/2019/1818"⟩, ⟨106, "DU/1997/553"⟩, ⟨122, "DU/1964/59"⟩, ⟨126, "DU/2019/55"⟩, ⟨127, "DU/2003/2255"⟩, ⟨127, "DU/2019/55"⟩, ⟨128, "DU/2019/1818"⟩, ⟨138, "DU/2002/1679"⟩, ⟨148, "DU/1984/268"⟩, ⟨164, "DU/2019/1818"⟩, ⟨170, "DU/2019/1818"⟩, ⟨193, "DU/1991/350"⟩, ⟨220, "DU/2011/814"⟩, ⟨255, "DU/2011/1092"⟩, ⟨258, "DU/2003/2255"⟩, ⟨262, "DU/2016/195"⟩, ⟨270, "DU/2010/1427"⟩, ⟨280, "DU/2005/565"⟩, ⟨282, "DU/2005/565"⟩, ⟨282, "DU/1960/168"⟩, ⟨283, "DU/2016/1579"⟩, ⟨286, "DU/1991/350"⟩, ⟨290, "DU/2003/2255"⟩, ⟨299, "DU/1997/776"⟩, ⟨312, "DU/1997/776"⟩, ⟨377, "DU/1960/168"⟩, ⟨402, "DU/1964/296"⟩, ⟨408, "DU/1964/296"⟩, ⟨414, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨393, "DU/2005/732"⟩, ⟨394, "DU/1974/157"⟩, ⟨406, "DU/2005/732"⟩, ⟨408, "DU/1974/157"⟩, ⟨412, "DU/2005/732"⟩, ⟨414, "DU/1974/157"⟩, ⟨472, "DU/2005/732"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1378

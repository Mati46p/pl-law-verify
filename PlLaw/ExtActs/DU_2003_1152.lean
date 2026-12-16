import PlLaw.Ext

/-! DU/2003/1152: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1152
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2019/1631" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2025/1019" => .obowiazujacy
  | "DU/2025/1669" => .obowiazujacy
  | "DU/2025/1843" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1994/414"⟩, ⟨9, "DU/1997/602"⟩, ⟨11, "DU/1999/1063"⟩, ⟨12, "DU/2006/1119"⟩, ⟨24, "DU/2015/1844"⟩, ⟨26, "DU/1997/602"⟩, ⟨45, "DU/2010/1427"⟩, ⟨79, "DU/2009/417"⟩, ⟨86, "DU/2015/1844"⟩, ⟨111, "DU/2012/1529"⟩, ⟨111, "DU/2020/2320"⟩, ⟨124, "DU/1964/93"⟩, ⟨129, "DU/2019/1631"⟩, ⟨129, "DU/1964/93"⟩, ⟨192, "DU/2014/827"⟩, ⟨222, "DU/2014/827"⟩, ⟨280, "DU/2014/827"⟩, ⟨327, "DU/2014/827"⟩, ⟨338, "DU/2014/827"⟩, ⟨368, "DU/2014/827"⟩, ⟨407, "DU/2014/827"⟩, ⟨417, "DU/2014/827"⟩, ⟨482, "DU/2014/827"⟩, ⟨594, "DU/2002/1679"⟩, ⟨684, "DU/2021/1177"⟩, ⟨684, "DU/2017/2361"⟩, ⟨796, "DU/1990/179"⟩, ⟨799, "DU/2016/1947"⟩, ⟨801, "DU/1990/462"⟩, ⟨857, "DU/2023/1234"⟩, ⟨897, "DU/2023/1234"⟩, ⟨899, "DU/2023/1234"⟩, ⟨946, "DU/2019/1631"⟩, ⟨946, "DU/1964/93"⟩, ⟨948, "DU/1964/93"⟩, ⟨954, "DU/1964/93"⟩, ⟨1041, "DU/2017/2361"⟩, ⟨1043, "DU/2021/1177"⟩, ⟨1046, "DU/1994/591"⟩, ⟨1177, "DU/2025/1843"⟩, ⟨1183, "DU/2025/1174"⟩, ⟨1186, "DU/2025/1175"⟩, ⟨1190, "DU/2015/978"⟩, ⟨1204, "DU/2025/1669"⟩, ⟨1205, "DU/2025/1809"⟩, ⟨1208, "DU/2025/1019"⟩, ⟨1211, "DU/1982/124"⟩, ⟨1211, "DU/1996/475"⟩, ⟨1211, "DU/2001/509"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1211, "DU/1991/408"⟩, ⟨1211, "DU/1997/680"⟩, ⟨1211, "DU/2001/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1152

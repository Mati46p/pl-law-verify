import PlLaw.Ext

/-! DU/2003/1152: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1152
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2019/1631" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1994/414"⟩, ⟨9, "DU/1997/602"⟩, ⟨11, "DU/1999/1063"⟩, ⟨12, "DU/2006/1119"⟩, ⟨26, "DU/2015/1844"⟩, ⟨28, "DU/1997/602"⟩, ⟨48, "DU/2010/1427"⟩, ⟨82, "DU/2009/417"⟩, ⟨89, "DU/2015/1844"⟩, ⟨114, "DU/2012/1529"⟩, ⟨114, "DU/2020/2320"⟩, ⟨127, "DU/1964/93"⟩, ⟨132, "DU/2019/1631"⟩, ⟨132, "DU/1964/93"⟩, ⟨201, "DU/2014/827"⟩, ⟨231, "DU/2003/535"⟩, ⟨233, "DU/2014/827"⟩, ⟨292, "DU/2014/827"⟩, ⟨343, "DU/2014/827"⟩, ⟨354, "DU/2014/827"⟩, ⟨384, "DU/2014/827"⟩, ⟨425, "DU/2014/827"⟩, ⟨435, "DU/2014/827"⟩, ⟨500, "DU/2014/827"⟩, ⟨611, "DU/2002/1679"⟩, ⟨701, "DU/2021/1177"⟩, ⟨701, "DU/2017/2361"⟩, ⟨818, "DU/1990/179"⟩, ⟨821, "DU/2016/1947"⟩, ⟨823, "DU/1990/462"⟩, ⟨878, "DU/2023/1234"⟩, ⟨918, "DU/2023/1234"⟩, ⟨920, "DU/2023/1234"⟩, ⟨966, "DU/2019/1631"⟩, ⟨966, "DU/1964/93"⟩, ⟨968, "DU/1964/93"⟩, ⟨974, "DU/1964/93"⟩, ⟨1061, "DU/2017/2361"⟩, ⟨1063, "DU/2021/1177"⟩, ⟨1066, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1152

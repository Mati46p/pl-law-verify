import PlLaw.Ext

/-! DU/2018/685: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_685
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2014/1215" => .uchylony
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1170" => .uchylony
  | "DU/2017/1480" => .uchylony
  | "DU/2017/1768" => .uchylony
  | "DU/2017/1876" => .uchylony
  | "DU/2017/1937" => .uchylony
  | "DU/2017/220" => .uchylony
  | "DU/2017/2343" => .uchylony
  | "DU/2017/2344" => .uchylony
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/200" => .uchylony
  | "DU/2018/246" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/512" => .uchylony
  | "DU/2018/56" => .uchylony
  | "DU/2018/621" => .uchylony
  | "DU/2018/622" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2486"⟩, ⟨0, "DU/2017/2491"⟩, ⟨0, "DU/2018/106"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2018/650"⟩, ⟨0, "DU/2005/1538"⟩, ⟨327, "DU/1991/350"⟩, ⟨330, "DU/1992/86"⟩, ⟨333, "DU/1997/348"⟩, ⟨339, "DU/1997/939"⟩, ⟨359, "DU/2000/1099"⟩, ⟨408, "DU/2017/2491"⟩, ⟨408, "DU/2018/398"⟩, ⟨408, "DU/2003/535"⟩, ⟨411, "DU/2017/2491"⟩, ⟨411, "DU/2018/106"⟩, ⟨411, "DU/2018/138"⟩, ⟨411, "DU/2018/650"⟩, ⟨411, "DU/2004/1546"⟩, ⟨475, "DU/2017/2486"⟩, ⟨475, "DU/2018/650"⟩, ⟨475, "DU/2005/1537"⟩, ⟨502, "DU/2005/1539"⟩, ⟨511, "DU/2018/650"⟩, ⟨511, "DU/2006/1119"⟩, ⟨518, "DU/2015/1844"⟩, ⟨521, "DU/2017/2491"⟩, ⟨521, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1768"⟩, ⟨327, "DU/2018/200"⟩, ⟨330, "DU/2017/2343"⟩, ⟨333, "DU/2017/220"⟩, ⟨339, "DU/2017/1876"⟩, ⟨359, "DU/2018/622"⟩, ⟨408, "DU/2017/2344"⟩, ⟨411, "DU/2018/56"⟩, ⟨475, "DU/2017/1480"⟩, ⟨502, "DU/2018/512"⟩, ⟨511, "DU/2018/621"⟩, ⟨517, "DU/2018/246"⟩, ⟨517, "DU/2014/1215"⟩, ⟨518, "DU/2017/1170"⟩, ⟨521, "DU/2017/1937"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_685

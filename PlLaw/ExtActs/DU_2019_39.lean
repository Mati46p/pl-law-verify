import PlLaw.Ext

/-! DU/2019/39: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_39
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2014/1001" => .uchylony
  | "DU/2014/1373" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2148" => .uchylony
  | "DU/2017/2193" => .uchylony
  | "DU/2017/2225" => .uchylony
  | "DU/2017/2336" => .uchylony
  | "DU/2017/38" => .obowiazujacy
  | "DU/2018/1270" => .uchylony
  | "DU/2018/128" => .uchylony
  | "DU/2018/132" => .uchylony
  | "DU/2018/1376" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1552" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1924" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/276" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/690" => .uchylony
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/858" => .obowiazujacy
  | "DU/2018/912" => .obowiazujacy
  | "DU/2018/926" => .obowiazujacy
  | "DU/2018/967" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2245"⟩, ⟨0, "DU/1998/1118"⟩, ⟨1, "DU/1974/117"⟩, ⟨2, "DU/2004/1252"⟩, ⟨5, "DU/2018/1669"⟩, ⟨17, "DU/2018/650"⟩, ⟨17, "DU/2018/858"⟩, ⟨17, "DU/1991/24"⟩, ⟨18, "DU/2018/138"⟩, ⟨18, "DU/2018/730"⟩, ⟨18, "DU/1994/36"⟩, ⟨19, "DU/2018/138"⟩, ⟨19, "DU/2018/730"⟩, ⟨19, "DU/2018/912"⟩, ⟨19, "DU/1994/214"⟩, ⟨20, "DU/1998/1118"⟩, ⟨21, "DU/2018/1669"⟩, ⟨21, "DU/2002/1673"⟩, ⟨22, "DU/2004/1252"⟩, ⟨23, "DU/2018/926"⟩, ⟨23, "DU/2008/1507"⟩, ⟨24, "DU/2008/1656"⟩, ⟨25, "DU/2009/800"⟩, ⟨26, "DU/2012/637"⟩, ⟨26, "DU/2017/38"⟩, ⟨28, "DU/2018/2245"⟩, ⟨28, "DU/1982/19"⟩, ⟨29, "DU/1991/75"⟩, ⟨30, "DU/1994/537"⟩, ⟨31, "DU/2018/1552"⟩, ⟨31, "DU/1996/395"⟩, ⟨32, "DU/1998/1118"⟩, ⟨33, "DU/2015/693"⟩, ⟨47, "DU/1982/19"⟩, ⟨48, "DU/1991/75"⟩, ⟨49, "DU/1994/214"⟩, ⟨50, "DU/1994/537"⟩, ⟨51, "DU/1996/395"⟩, ⟨52, "DU/1998/1118"⟩, ⟨53, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1270"⟩, ⟨1, "DU/2017/2193"⟩, ⟨2, "DU/2017/2148"⟩, ⟨17, "DU/2017/2336"⟩, ⟨18, "DU/2017/2225"⟩, ⟨19, "DU/2018/132"⟩, ⟨21, "DU/2018/1376"⟩, ⟨24, "DU/2018/1924"⟩, ⟨25, "DU/2018/128"⟩, ⟨28, "DU/2018/967"⟩, ⟨29, "DU/2018/276"⟩, ⟨30, "DU/2014/1373"⟩, ⟨31, "DU/2014/1001"⟩, ⟨33, "DU/2018/690"⟩, ⟨53, "DU/2017/2077"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_39

import PlLaw.Ext

/-! DU/2018/912: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_912
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2016/2176" => .obowiazujacy
  | "DU/2017/1120" => .uchylony
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1383" => .uchylony
  | "DU/2017/1386" => .obowiazujacy
  | "DU/2017/1938" => .uchylony
  | "DU/2017/1952" => .uchylony
  | "DU/2017/2120" => .obowiazujacy
  | "DU/2017/2183" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2017/631" => .uchylony
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/107" => .obowiazujacy
  | "DU/2018/132" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/200" => .uchylony
  | "DU/2018/357" => .obowiazujacy
  | "DU/2018/373" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/481" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1321"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2018/730"⟩, ⟨0, "DU/2010/523"⟩, ⟨69, "DU/1991/350"⟩, ⟨70, "DU/2018/138"⟩, ⟨70, "DU/2018/730"⟩, ⟨70, "DU/1994/214"⟩, ⟨71, "DU/2017/1386"⟩, ⟨71, "DU/2017/2120"⟩, ⟨71, "DU/2018/138"⟩, ⟨71, "DU/2018/357"⟩, ⟨71, "DU/2018/730"⟩, ⟨71, "DU/1998/1118"⟩, ⟨72, "DU/2018/730"⟩, ⟨72, "DU/1999/1255"⟩, ⟨73, "DU/2018/107"⟩, ⟨73, "DU/2018/138"⟩, ⟨73, "DU/2018/650"⟩, ⟨73, "DU/2018/730"⟩, ⟨73, "DU/2003/2255"⟩, ⟨74, "DU/2004/2135"⟩, ⟨77, "DU/2017/2201"⟩, ⟨77, "DU/2018/138"⟩, ⟨77, "DU/2018/398"⟩, ⟨77, "DU/2018/650"⟩, ⟨77, "DU/2018/730"⟩, ⟨96, "DU/2018/106"⟩, ⟨96, "DU/2018/138"⟩, ⟨96, "DU/2018/730"⟩, ⟨96, "DU/2013/628"⟩, ⟨97, "DU/2018/730"⟩, ⟨97, "DU/2014/1822"⟩, ⟨98, "DU/2016/2176"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/631"⟩, ⟨69, "DU/2018/200"⟩, ⟨70, "DU/2018/132"⟩, ⟨71, "DU/2017/1383"⟩, ⟨72, "DU/2018/373"⟩, ⟨73, "DU/2017/1952"⟩, ⟨74, "DU/2017/1938"⟩, ⟨77, "DU/2017/2183"⟩, ⟨77, "DU/2005/1365"⟩, ⟨96, "DU/2017/1120"⟩, ⟨97, "DU/2018/481"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_912

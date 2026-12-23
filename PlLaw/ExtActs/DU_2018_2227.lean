import PlLaw.Ext

/-! DU/2018/2227: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2227
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2013/475" => .uchylony
  | "DU/2017/1261" => .uchylony
  | "DU/2017/2111" => .obowiazujacy
  | "DU/2017/2134" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1114" => .uchylony
  | "DU/2018/1330" => .uchylony
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/143" => .uchylony
  | "DU/2018/1446" => .uchylony
  | "DU/2018/1490" => .obowiazujacy
  | "DU/2018/1541" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1637" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/167" => .uchylony
  | "DU/2018/1697" => .obowiazujacy
  | "DU/2018/1930" => .uchylony
  | "DU/2018/1958" => .uchylony
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/2136" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/762" => .uchylony
  | "DU/2018/792" => .uchylony
  | "DU/2018/810" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2018/1669"⟩, ⟨28, "DU/2001/1198"⟩, ⟨97, "DU/2018/1668"⟩, ⟨97, "DU/2018/2024"⟩, ⟨119, "DU/2018/1668"⟩, ⟨171, "DU/2017/2111"⟩, ⟨171, "DU/2018/138"⟩, ⟨171, "DU/2018/650"⟩, ⟨171, "DU/2018/1490"⟩, ⟨171, "DU/1985/49"⟩, ⟨179, "DU/1996/55"⟩, ⟨180, "DU/1997/943"⟩, ⟨181, "DU/2018/2192"⟩, ⟨181, "DU/2018/2193"⟩, ⟨181, "DU/1999/930"⟩, ⟨182, "DU/2018/1669"⟩, ⟨182, "DU/2001/18"⟩, ⟨183, "DU/2001/25"⟩, ⟨184, "DU/2018/810"⟩, ⟨184, "DU/2018/1669"⟩, ⟨184, "DU/2001/811"⟩, ⟨185, "DU/2001/1381"⟩, ⟨189, "DU/2018/1544"⟩, ⟨189, "DU/2018/1669"⟩, ⟨189, "DU/2018/1697"⟩, ⟨189, "DU/2004/622"⟩, ⟨190, "DU/2018/1669"⟩, ⟨190, "DU/2018/2136"⟩, ⟨190, "DU/2006/1225"⟩, ⟨191, "DU/2018/1039"⟩, ⟨191, "DU/2018/1356"⟩, ⟨191, "DU/2018/1629"⟩, ⟨191, "DU/2018/1697"⟩, ⟨191, "DU/2009/11"⟩, ⟨192, "DU/2018/1637"⟩, ⟨192, "DU/2011/322"⟩, ⟨203, "DU/2018/650"⟩, ⟨203, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/2018/1330"⟩, ⟨171, "DU/2017/1261"⟩, ⟨179, "DU/2018/1446"⟩, ⟨180, "DU/2018/762"⟩, ⟨181, "DU/2018/1958"⟩, ⟨182, "DU/2018/792"⟩, ⟨183, "DU/2018/1930"⟩, ⟨184, "DU/2017/2134"⟩, ⟨185, "DU/2017/2211"⟩, ⟨189, "DU/2018/167"⟩, ⟨190, "DU/2018/1541"⟩, ⟨191, "DU/2018/1114"⟩, ⟨192, "DU/2018/143"⟩, ⟨203, "DU/2013/475"⟩, ⟨203, "DU/2001/473"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2227

import PlLaw.Ext

/-! DU/2005/1485: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1485
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2018/1490" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2004/2135"⟩, ⟨19, "DU/2001/1381"⟩, ⟨24, "DU/2018/1668"⟩, ⟨33, "DU/1997/557"⟩, ⟨53, "DU/2003/1143"⟩, ⟨60, "DU/2018/1490"⟩, ⟨65, "DU/2018/1490"⟩, ⟨81, "DU/2017/59"⟩, ⟨88, "DU/2011/887"⟩, ⟨90, "DU/2003/873"⟩, ⟨92, "DU/2015/1916"⟩, ⟨97, "DU/2015/1916"⟩, ⟨100, "DU/1982/230"⟩, ⟨120, "DU/1982/230"⟩, ⟨180, "DU/1974/141"⟩, ⟨201, "DU/2001/1381"⟩, ⟨223, "DU/2017/1051"⟩, ⟨241, "DU/2016/1947"⟩, ⟨256, "DU/2019/125"⟩, ⟨300, "DU/2011/654"⟩, ⟨308, "DU/2009/417"⟩, ⟨330, "DU/2011/654"⟩, ⟨367, "DU/2009/417"⟩, ⟨452, "DU/2011/657"⟩, ⟨457, "DU/2005/565"⟩, ⟨458, "DU/2002/1204"⟩, ⟨542, "DU/2001/1381"⟩, ⟨549, "DU/2001/1381"⟩, ⟨550, "DU/2001/1381"⟩, ⟨551, "DU/2001/1381"⟩, ⟨552, "DU/2001/1381"⟩, ⟨557, "DU/2001/1381"⟩, ⟨559, "DU/2001/1381"⟩, ⟨563, "DU/2001/1381"⟩, ⟨565, "DU/2001/1381"⟩, ⟨577, "DU/2001/1381"⟩, ⟨579, "DU/2001/1381"⟩, ⟨612, "DU/1998/1117"⟩, ⟨662, "DU/2001/1381"⟩, ⟨673, "DU/2008/730"⟩, ⟨745, "DU/2001/1381"⟩, ⟨746, "DU/2001/1381"⟩, ⟨747, "DU/2001/1381"⟩, ⟨761, "DU/1991/400"⟩, ⟨768, "DU/2011/657"⟩, ⟨775, "DU/2001/1381"⟩, ⟨776, "DU/2001/1381"⟩, ⟨777, "DU/2001/1381"⟩, ⟨785, "DU/2018/646"⟩, ⟨814, "DU/2015/1916"⟩, ⟨825, "DU/1964/296"⟩, ⟨911, "DU/2017/623"⟩, ⟨967, "DU/2010/618"⟩, ⟨999, "DU/2001/1381"⟩, ⟨1005, "DU/2001/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1172, "DU/1997/468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1485

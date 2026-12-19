import PlLaw.Ext

/-! DU/2023/1597: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1597
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/474" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2017/990" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2025/527" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/78"⟩, ⟨1, "DU/1997/348"⟩, ⟨2, "DU/2023/1597"⟩, ⟨5, "DU/2001/353"⟩, ⟨6, "DU/2003/717"⟩, ⟨11, "DU/2006/1199"⟩, ⟨21, "DU/2007/1033"⟩, ⟨29, "DU/2015/478"⟩, ⟨85, "DU/2013/21"⟩, ⟨86, "DU/2015/478"⟩, ⟨88, "DU/2023/1597"⟩, ⟨89, "DU/2023/1597"⟩, ⟨90, "DU/2023/1597"⟩, ⟨90, "DU/2025/527"⟩, ⟨94, "DU/2003/717"⟩, ⟨95, "DU/1994/414"⟩, ⟨96, "DU/1997/348"⟩, ⟨101, "DU/2015/478"⟩, ⟨102, "DU/2013/21"⟩, ⟨103, "DU/2001/627"⟩, ⟨105, "DU/2015/478"⟩, ⟨106, "DU/2015/478"⟩, ⟨107, "DU/1984/268"⟩, ⟨107, "DU/1995/78"⟩, ⟨112, "DU/2000/983"⟩, ⟨113, "DU/2001/44"⟩, ⟨114, "DU/2022/24"⟩, ⟨115, "DU/2015/478"⟩, ⟨115, "DU/2018/2073"⟩, ⟨116, "DU/2018/1668"⟩, ⟨117, "DU/2015/478"⟩, ⟨119, "DU/2001/627"⟩, ⟨136, "DU/2003/592"⟩, ⟨144, "DU/2023/1597"⟩, ⟨149, "DU/2003/717"⟩, ⟨152, "DU/1995/78"⟩, ⟨170, "DU/2015/478"⟩, ⟨174, "DU/2015/478"⟩, ⟨176, "DU/1997/44"⟩, ⟨177, "DU/2003/721"⟩, ⟨178, "DU/2003/789"⟩, ⟨179, "DU/2009/340"⟩, ⟨180, "DU/2009/700"⟩, ⟨181, "DU/2010/675"⟩, ⟨182, "DU/2010/963"⟩, ⟨183, "DU/2011/789"⟩, ⟨184, "DU/2015/1265"⟩, ⟨185, "DU/2017/820"⟩, ⟨186, "DU/2017/990"⟩, ⟨187, "DU/2018/1089"⟩, ⟨188, "DU/2019/630"⟩, ⟨225, "DU/2008/1227"⟩, ⟨229, "DU/2002/1204"⟩, ⟨231, "DU/2003/717"⟩, ⟨232, "DU/2005/1399"⟩, ⟨234, "DU/1995/78"⟩, ⟨238, "DU/2003/789"⟩, ⟨239, "DU/2003/789"⟩, ⟨241, "DU/2003/717"⟩, ⟨242, "DU/2002/1112"⟩, ⟨244, "DU/2001/627"⟩, ⟨245, "DU/1991/131"⟩, ⟨251, "DU/2003/717"⟩, ⟨252, "DU/1989/163"⟩, ⟨252, "DU/2003/717"⟩, ⟨256, "DU/2003/1568"⟩, ⟨256, "DU/2010/474"⟩, ⟨286, "DU/1994/414"⟩, ⟨288, "DU/2023/1597"⟩, ⟨305, "DU/1989/163"⟩, ⟨319, "DU/2025/527"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1597
